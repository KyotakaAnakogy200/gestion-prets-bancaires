package web;

import dao.UserDAO;
import model.Utilisateur;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class UserServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private UserDAO dao;

    @Override
    public void init() {
        dao = new UserDAO();
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Utilisateur u = (Utilisateur) req.getSession().getAttribute("user");

        // 🔐 Sécurité ADMIN
        if (u == null || !"ADMIN".equals(u.getRole())) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("agent", dao.findById(id));
            req.setAttribute("agents", dao.findAgents());
            req.getRequestDispatcher("/WEB-INF/users.jsp").forward(req, resp);
            return;
        }

        if ("delete".equals(action)) {
            dao.deleteAgent(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect("UserServlet");
            return;
        }

        // LISTE
        req.setAttribute("agents", dao.findAgents());
        req.getRequestDispatcher("/WEB-INF/users.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Utilisateur u = (Utilisateur) req.getSession().getAttribute("user");
        if (u == null || !"ADMIN".equals(u.getRole())) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Utilisateur a = new Utilisateur();
            a.setLogin(req.getParameter("login"));
            a.setPassword(req.getParameter("password"));
            a.setVille(req.getParameter("ville"));
            dao.addAgent(a);
        }

        if ("update".equals(action)) {
            Utilisateur a = new Utilisateur();
            a.setIdUser(Integer.parseInt(req.getParameter("id")));
            a.setLogin(req.getParameter("login"));
            a.setVille(req.getParameter("ville"));
            dao.updateAgent(a);
        }

        resp.sendRedirect("UserServlet");
    }
}
