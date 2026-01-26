package web;

import dao.ClientDAO;
import dao.PretDAO;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

public class DashboardServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private ClientDAO clientDAO;
    private PretDAO pretDAO;

    @Override
    public void init() {
        clientDAO = new ClientDAO();
        pretDAO = new PretDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 🔐 Sécurité : utilisateur connecté ?
        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        try {
            // 🔹 Stats simples
            int nbClients = clientDAO.countAll();
            int nbPrets = pretDAO.countAll();

            // 🔹 Répartition des risques
            Map<String, Integer> risques = new HashMap<>();
            risques.put("Faible", pretDAO.countByType("Faible"));
            risques.put("Moyen", pretDAO.countByType("Moyen"));
            risques.put("Élevé", pretDAO.countByType("Élevé"));

            // 🔹 Injection vers JSP
            req.setAttribute("nbClients", nbClients);
            req.setAttribute("nbPrets", nbPrets);
            req.setAttribute("risques", risques);

            // 🔹 Forward
            req.getRequestDispatcher("/WEB-INF/dashboard.jsp")
               .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Erreur chargement dashboard");
        }
    }
}
