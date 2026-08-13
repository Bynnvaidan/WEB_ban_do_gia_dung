package servlet;

import dao.UserDao;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/account/profile")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // 1. Lấy thông tin từ form
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");
        String oldPassword = req.getParameter("oldPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        User currentUser = (User) req.getSession().getAttribute("currentUser");

        if (currentUser != null) {
            // Cập nhật thông tin cơ bản
            currentUser.setFullname(fullname);
            currentUser.setEmail(email);

            // 2. Logic kiểm tra đổi mật khẩu
            if (newPassword != null && !newPassword.trim().isEmpty()) {
                // Kiểm tra mật khẩu cũ
                if (!currentUser.getPassword().equals(oldPassword)) {
                    req.setAttribute("message", "Lỗi: Mật khẩu hiện tại không đúng!");
                }
                // Kiểm tra xác nhận mật khẩu mới
                else if (!newPassword.equals(confirmPassword)) {
                    req.setAttribute("message", "Lỗi: Mật khẩu mới không khớp!");
                }
                else {
                    // Mọi thứ đều đúng -> Đổi mật khẩu
                    currentUser.setPassword(newPassword);
                    req.setAttribute("message", "Cập nhật thành công!");
                }
            } else {
                req.setAttribute("message", "Cập nhật thông tin thành công!");
            }

            // 3. Lưu vào Database
            UserDao dao = new UserDao();
            dao.update(currentUser);

            // 4. Cập nhật lại Session
            req.getSession().setAttribute("currentUser", currentUser);
        }

        req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
    }
}