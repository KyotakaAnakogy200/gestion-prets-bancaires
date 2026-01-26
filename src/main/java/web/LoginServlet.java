package web;

import dao.UserDAO;
import model.Utilisateur;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            UserDAO dao = new UserDAO();
            Utilisateur u = dao.authenticate(
                req.getParameter("login"),
                req.getParameter("password")
            );

            if (u != null) {
                req.getSession().setAttribute("user", u);

                // ✅ REDIRECTION PROFESSIONNELLE
                resp.sendRedirect("DashboardServlet");

            } else {
                req.setAttribute("error", "Identifiants incorrects");
                req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
