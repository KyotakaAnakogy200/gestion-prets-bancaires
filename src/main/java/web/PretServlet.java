package web;

import dao.PretDAO;
import dao.ClientDAO;
import model.Pret;
import model.Client;
import model.Utilisateur;
import service.PredictionService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class PretServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private PretDAO pretDAO;
    private ClientDAO clientDAO;
    private PredictionService predictionService;

    @Override
    public void init() {
        pretDAO = new PretDAO();
        clientDAO = new ClientDAO();
        predictionService = new PredictionService();
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Sécurité
        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        String action = req.getParameter("action");
        String search = req.getParameter("search");
        
        // Récupérer l'ID client
        String idClientParam = req.getParameter("idClient");
        if (idClientParam == null) {
            idClientParam = req.getParameter("idClient"); // Essayer avec C majuscule
        }

        try {
            if (idClientParam != null && !idClientParam.trim().isEmpty()) {
                // Affichage des prêts d'un client spécifique
                int idClient = Integer.parseInt(idClientParam);

                if ("showForm".equals(action)) {
                    req.setAttribute("idClient", idClient);
                    req.getRequestDispatcher("/WEB-INF/pret-add.jsp").forward(req, resp);
                } else {
                    // 🔹 Prêts du client
                    req.setAttribute("prets", pretDAO.findByClient(idClient));
                    req.setAttribute("idClient", idClient);

                    // 🔹 Revenu client
                    Client c = clientDAO.findById(idClient);
                    req.setAttribute("revenu", c.getRevenu());

                    req.getRequestDispatcher("/WEB-INF/prets.jsp").forward(req, resp);
                }
            } else {
                // LISTE DE TOUS LES PRÊTS (optimisée)
                listAllPretsOptimized(req, resp, user, search);
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("ClientServlet");
        }
    }

    private void listAllPretsOptimized(HttpServletRequest req, HttpServletResponse resp, 
                                       Utilisateur user, String searchKeyword)
            throws ServletException, IOException {
        
        try {
            List<Map<String, Object>> pretsDetails;
            
            if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
                // Recherche avec optimisation
                pretsDetails = pretDAO.searchWithClientDetails(searchKeyword);
            } else if ("ADMIN".equals(user.getRole())) {
                // Admin voit tous les prêts avec optimisation
                pretsDetails = pretDAO.findAllWithClientDetails();
            } else {
                // Agent ne voit que les prêts de sa ville avec optimisation
                pretsDetails = pretDAO.findByVilleWithClientDetails(user.getVille());
            }

            // Calculer les risques (maintenant fait en une passe)
            if (pretsDetails != null) {
                for (Map<String, Object> detail : pretsDetails) {
                    Pret pret = (Pret) detail.get("pret");
                    Client client = (Client) detail.get("client");
                    
                    if (client != null && pret != null) {
                        String risque = predictionService.risquePret(
                            client.getRevenu(), 
                            pret.getMensualite(), 
                            pret.getDuree()
                        );
                        detail.put("risque", risque);
                    }
                }
            } else {
                pretsDetails = new ArrayList<>();
            }

            req.setAttribute("pretsDetails", pretsDetails);
            req.setAttribute("isAdmin", "ADMIN".equals(user.getRole()));
            req.setAttribute("search", searchKeyword);
            req.getRequestDispatcher("/WEB-INF/all-prets.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            // Fallback vers l'ancienne méthode si nécessaire
            req.setAttribute("error", "Erreur lors du chargement des prêts: " + e.getMessage());
            req.setAttribute("pretsDetails", new ArrayList<>());
            req.setAttribute("isAdmin", "ADMIN".equals(user.getRole()));
            req.getRequestDispatcher("/WEB-INF/all-prets.jsp").forward(req, resp);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            Pret p = new Pret();
            p.setType(req.getParameter("type"));
            p.setTaux(Double.parseDouble(req.getParameter("taux")));
            p.setDuree(Integer.parseInt(req.getParameter("duree")));
            p.setMensualite(Double.parseDouble(req.getParameter("mensualite")));
            
            String idClientParam = req.getParameter("idClient");
            if (idClientParam == null) {
                idClientParam = req.getParameter("idClient");
            }
            p.setIdClient(Integer.parseInt(idClientParam));

            pretDAO.add(p);
            resp.sendRedirect("PretServlet?idClient=" + p.getIdClient());

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    
}