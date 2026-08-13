package servlet;

import dao.UserDao;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import util.EmailUtils; // Import lớp EmailUtils bạn đã tạo

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/forgot.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String id = req.getParameter("id");
        String email = req.getParameter("email");

        try {
            User user = userDao.findById(id);

            // 1. Kiểm tra tài khoản và email có khớp không
            if (user != null && user.getEmail().equalsIgnoreCase(email)) {

                // 2. Soạn nội dung email khôi phục
                String subject = "[OEWebsite] Thông tin khôi phục mật khẩu";
                String body = "<h3>Xin chào " + user.getId() + ",</h3>"
                        + "<p>Bạn đã yêu cầu lấy lại mật khẩu cho tài khoản OEWebsite.</p>"
                        + "<p>Mật khẩu của bạn là: <b style='color:red; font-size: 18px;'>" + user.getPassword() + "</b></p>"
                        + "<p>Vui lòng bảo mật thông tin này và đăng nhập lại hệ thống nhé.</p>";

                // 3. Gọi EmailUtils để gửi thư
                EmailUtils.sendEmail(email, subject, body);

                // 4. Thông báo cho người dùng kiểm tra email
                req.setAttribute("message", "Mật khẩu đã được gửi về Email của bạn. Hãy kiểm tra hòm thư!");
            } else {
                req.setAttribute("message", "Sai tên đăng nhập hoặc Email không đúng!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Gửi email thất bại! Vui lòng kiểm tra lại cấu hình Email.");
        }

        req.getRequestDispatcher("/views/forgot.jsp").forward(req, resp);
    }
}