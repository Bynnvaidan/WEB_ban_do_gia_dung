package servlet;

import dao.VideoDao;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/reports")
public class ReportManagementServlet extends HttpServlet {
    private VideoDao videoDao = new VideoDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // --- CHẶN TRUY CẬP TRÁI PHÉP ---
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        // ---------------------------------

        // Ép trình duyệt không cache dữ liệu báo cáo cũ
        resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        resp.setHeader("Pragma", "no-cache");
        resp.setDateHeader("Expires", 0);

        // Đẩy dữ liệu thống kê báo cáo sang JSP hiển thị
        req.setAttribute("favReports", videoDao.getFavoriteReports());
        req.getRequestDispatcher("/views/admin-report.jsp").forward(req, resp);
    }
}