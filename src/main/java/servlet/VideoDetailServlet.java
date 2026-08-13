package servlet;

import dao.VideoDao;
import dao.InteractionDao;
import entity.User;
import entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import util.EmailUtils;

@WebServlet("/video/*")
public class VideoDetailServlet extends HttpServlet {
    private VideoDao videoDao = new VideoDao();
    private InteractionDao interactionDao = new InteractionDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        String videoId = pathInfo.substring(1);
        Video video = videoDao.findById(videoId);

        if (video != null) {
            // 1. Kiểm tra xem có phải chuyển hướng từ hành động doPost (Like/Share) sang hay không
            String fromAction = (String) req.getSession().getAttribute("fromAction");

            if (fromAction == null) {
                // Chỉ tăng lượt xem +1 khi họ thực sự click xem từ bên ngoài vào
                video.setViews(video.getViews() + 1);
                videoDao.update(video);
            } else {
                // Nếu chuyển hướng từ nút Thích/Share qua thì xóa đánh dấu trong Session, giữ nguyên lượt xem
                req.getSession().removeAttribute("fromAction");
            }

            // 2. Lấy số lượt thích thực tế của video này từ Database truyền sang JSP
            long likeCount = interactionDao.countLikeByVideoId(videoId);
            req.setAttribute("likeCount", likeCount);

            // 3. Kiểm tra xem User hiện tại đã thích video này chưa để đổi màu nút bấm (Tránh lỗi null)
            User currentUser = (User) req.getSession().getAttribute("currentUser");
            boolean isLiked = false;
            if (currentUser != null) {
                isLiked = (interactionDao.findFavorite(currentUser.getId(), video.getId()) != null);
            }

            // 🔥 4. THÊM MỚI LOGIC: TỰ ĐỘNG TÍNH TOÁN VIDEO TIẾP THEO TRONG DATABASE
            String nextVideoId = "";
            List<Video> allVideos = videoDao.findAll(); // Lấy toàn bộ danh sách video đang Active
            if (allVideos != null && !allVideos.isEmpty()) {
                for (int i = 0; i < allVideos.size(); i++) {
                    if (allVideos.get(i).getId().equals(videoId)) {
                        // Nếu tìm thấy video hiện tại, video tiếp theo sẽ là phần tử (i + 1)
                        if (i + 1 < allVideos.size()) {
                            nextVideoId = allVideos.get(i + 1).getId();
                        } else {
                            // Nếu đây đã là video cuối cùng trong danh sách, quay lại video đầu tiên
                            nextVideoId = allVideos.get(0).getId();
                        }
                        break;
                    }
                }
            }
            // Truyền mã video tiếp theo sang giao diện JSP (Ví dụ: "V002")
            req.setAttribute("nextVideoId", nextVideoId);

            // 5. Đẩy dữ liệu lên vùng yêu cầu và hiển thị giao diện detail.jsp
            req.setAttribute("video", video);
            req.setAttribute("isLiked", isLiked);
            req.getRequestDispatcher("/views/detail.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String videoId = req.getParameter("videoId");

        // Lấy thông tin người dùng từ Session xem đã đăng nhập chưa
        User currentUser = (User) req.getSession().getAttribute("currentUser");

        if (currentUser == null) {
            // Nếu chưa đăng nhập thì bắt quay xe về trang login
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if ("like".equals(action)) {
            try {
                // 1. Gọi hàm toggleLike từ InteractionDao để xử lý logic Thích / Bỏ Thích thực tế trong DB
                interactionDao.toggleLike(currentUser.getId(), videoId);

                // 2. Đánh dấu lại: Đây là hành động Thích, KHÔNG TĂNG LƯỢT XEM khi reload trang ở hàm doGet
                req.getSession().setAttribute("fromAction", "like");

                req.setAttribute("message", "Thao tác thành công!");
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("message", "Có lỗi xảy ra khi thực hiện!");
            }

            // Chuyển hướng trình duyệt quay lại trang chi tiết phim, tránh bị màn hình trắng!
            resp.sendRedirect(req.getContextPath() + "/video/" + videoId);
            return;
        }

        if ("share".equals(action)) {
            String emailTo = req.getParameter("email"); // Lấy email người nhận từ input của form gửi mail

            try {
                // 1. Lấy thông tin video để đưa vào nội dung email
                Video video = videoDao.findById(videoId);

                if (video != null) {
                    String subject = "[OEWebsite] Chia sẻ video hấp dẫn: " + video.getTitle();

                    // --- CHUYỂN LINK YOUTUBE THÀNH LINK ẢNH ĐỂ KHÔNG BỊ VỠ HÌNH TRONG EMAIL ---
                    String posterUrl = video.getPoster();
                    if (posterUrl != null && posterUrl.contains("v=")) {
                        String vId = posterUrl.substring(posterUrl.indexOf("v=") + 2);
                        if (vId.contains("&")) {
                            vId = vId.substring(0, vId.indexOf("&"));
                        }
                        posterUrl = "https://img.youtube.com/vi/" + vId + "/maxresdefault.jpg";
                    }
                    // ----------------------------------------------------------------------

                    // Thiết kế nội dung Mail gửi đi bằng định dạng HTML
                    String body = "<h3>Xin chào!</h3>"
                            + "<p>Một người bạn từ hệ thống <b>OEWebsite</b> vừa chia sẻ cho bạn video này:</p>"
                            + "<h4><b>" + video.getTitle() + "</b></h4>"
                            + "<p><b>Mô tả:</b> " + video.getDescription() + "</p>"
                            + "<p><img src='" + posterUrl + "' width='320' style='border-radius:8px;'/></p>"
                            + "<br><p>Chúc bạn có những giây phút xem phim thật vui vẻ!</p>";

                    // 2. Gọi lớp EmailUtils đời mới (Jakarta) để thực hiện bắn mail đi
                    EmailUtils.sendEmail(emailTo, subject, body);

                    // 3. Thông báo gửi thành công lưu vào Session để hiển thị lên JSP
                    req.getSession().setAttribute("message", "Đã gửi mail chia sẻ thành công tới " + emailTo);
                }
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("message", "Gửi mail thất bại! Lỗi: " + e.getMessage());
            }

            // 4. Đánh dấu lại: Đây là hành động Share, KHÔNG TĂNG LƯỢT XEM khi chuyển hướng về doGet
            req.getSession().setAttribute("fromAction", "share");

            // Chuyển hướng trình duyệt quay lại trang chi tiết phim
            resp.sendRedirect(req.getContextPath() + "/video/" + videoId);
            return;
        }
    }
}