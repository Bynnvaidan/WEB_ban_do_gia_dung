package servlet;

import dao.InteractionDao;
import entity.Favorite;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/favorite-list")
public class FavoriteServlet extends HttpServlet {
    private InteractionDao interactionDao = new InteractionDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");

        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Lấy danh sách từ DB
        List<Favorite> favList = interactionDao.findFavoritesByUser(currentUser.getId());

        // Gửi danh sách sang JSP với tên biến 'favList'
        req.setAttribute("favList", favList);

        req.getRequestDispatcher("/views/favorite-list.jsp").forward(req, resp);
    }
}