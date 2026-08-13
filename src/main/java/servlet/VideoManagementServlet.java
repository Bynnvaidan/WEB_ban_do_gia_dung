package servlet;

import dao.VideoDao;
import entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/admin/video", "/admin/video/create", "/admin/video/update", "/admin/video/delete", "/admin/video/edit/*"})
public class VideoManagementServlet extends HttpServlet {
    private VideoDao videoDao = new VideoDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Đồng bộ hóa tiếng Việt cho cả phương thức GET
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String url = req.getRequestURI();
        if (url.contains("/edit/")) {
            String id = url.substring(url.lastIndexOf("/") + 1);
            Video v = videoDao.findById(id);
            req.setAttribute("formVideo", v); // Đẩy dữ liệu video cần sửa lên Form
        }
        findAll(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 🔥 CỨU TINH TIẾNG VIỆT: Bắt buộc phải đặt ở đầu hàm doPost
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String url = req.getRequestURI();
        String id = req.getParameter("id");

        // Tạo đối tượng Video và gán các thuộc tính cơ bản từ Form gửi lên
        Video video = new Video();
        video.setId(id);
        video.setTitle(req.getParameter("title"));
        video.setPoster(req.getParameter("poster"));
        video.setDescription(req.getParameter("description"));
        video.setActive(req.getParameter("active") != null);

        // Xử lý an toàn cho thuộc tính views (Lượt xem) để tránh lỗi ép kiểu trống NumberFormatException
        String viewsParam = req.getParameter("views");
        if (viewsParam != null && !viewsParam.trim().isEmpty()) {
            try {
                video.setViews(Integer.parseInt(viewsParam.trim()));
            } catch (NumberFormatException e) {
                video.setViews(0);
            }
        } else {
            video.setViews(0); // Thêm mới mặc định lượt xem bằng 0
        }

        try {
            if (url.contains("/create")) {
                // 🛑 BẢO VỆ TRÙNG KHÓA CHÍNH: Kiểm tra ID đã tồn tại trong DB chưa
                Video existingVideo = videoDao.findById(id);
                if (existingVideo != null) {
                    req.getSession().setAttribute("message", "Thêm thất bại: Mã video '" + id + "' đã tồn tại!");
                    req.setAttribute("formVideo", video); // Giữ lại dữ liệu vừa nhập trên form
                    findAll(req, resp);
                    return;
                }

                videoDao.create(video);
                req.getSession().setAttribute("message", "Thêm mới video thành công!");

            } else if (url.contains("/update")) {
                videoDao.update(video);
                req.getSession().setAttribute("message", "Cập nhật video thành công!");

            } else if (url.contains("/delete")) {
                videoDao.delete(id);
                req.getSession().setAttribute("message", "Xóa video thành công!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("message", "Thao tác thất bại! Lỗi hệ thống: " + e.getMessage());
        }

        // Chuyển hướng tránh trùng lặp dữ liệu khi nhấn F5 (Refresh)
        resp.sendRedirect(req.getContextPath() + "/admin/video");
    }

    private void findAll(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("videoList", videoDao.findAll());
        req.getRequestDispatcher("/views/admin-video.jsp").forward(req, resp);
    }
}