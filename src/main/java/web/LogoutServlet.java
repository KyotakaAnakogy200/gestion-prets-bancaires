package web;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 🔐 Invalider la session
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 🔁 Retour vers la page de login
        resp.sendRedirect("LoginServlet");
    }
}
