package servlet;

import dao.UserDao;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/register", "/signup"})
public class RegisterServlet extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Hiển thị trang đăng ký
        req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String id = req.getParameter("id");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");

        try {
            // 1. Kiểm tra trùng ID tài khoản
            if (userDao.findById(id) != null) {
                req.setAttribute("message", "Tên đăng nhập này đã tồn tại!");
                req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
                return;
            }

            // 2. Tạo đối tượng User mới và lưu xuống Database
            User newUser = new User();
            newUser.setId(id);
            newUser.setPassword(password);
            newUser.setFullname(fullname);
            newUser.setEmail(email);
            newUser.setAdmin(false); // Mặc định là User thường

            userDao.create(newUser);

            // 3. Đăng ký thành công: Truyền thông báo sang trang và forward (Không dùng redirect)
            req.setAttribute("message", "Đăng ký thành công! Bạn có thể đăng nhập ngay.");
            req.getRequestDispatcher("/views/register.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Đăng ký thất bại, vui lòng thử lại!");
            req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
        }
    }
}