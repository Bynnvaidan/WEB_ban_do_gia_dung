package servlet;

import dao.VideoDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/home", "/index"})
public class HomeServlet extends HttpServlet {
    private VideoDao videoDao = new VideoDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 1. Ép trình duyệt không cache trang này
        resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        resp.setHeader("Pragma", "no-cache"); // HTTP 1.0
        resp.setDateHeader("Expires", 0); // Proxies

        // 2. Lấy dữ liệu mới nhất từ Database
        req.setAttribute("videos", videoDao.findActiveVideos());

        // 3. Chuyển hướng đến trang JSP
        req.getRequestDispatcher("/views/home.jsp").forward(req, resp);
    }
}