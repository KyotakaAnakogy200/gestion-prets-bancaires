package web;

import dao.ClientDAO;
import dao.PretDAO;
import model.Client;
import model.Utilisateur;
import service.PredictionService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class ClientServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ClientDAO clientDAO;
    private PretDAO pretDAO;
    @Override
    public void init() {
        clientDAO = new ClientDAO();
        pretDAO = new PretDAO();
        new PredictionService();
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Sécurité
        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        Utilisateur user = (Utilisateur) req.getSession().getAttribute("user");
        req.setAttribute("isAdmin", "ADMIN".equals(user.getRole()));

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "showAdd":
                req.getRequestDispatcher("/WEB-INF/client-add.jsp").forward(req, resp);
                break;
            case "showEdit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteClient(req, resp);
                break;
            case "details":
                showClientDetails(req, resp);
                break;
            case "list":
            default:
                listClientsOptimized(req, resp, user);
                break;
        }
    }

    // ===================== POST =====================
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("LoginServlet");
            return;
        }

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            addClient(req, resp);
        } else if ("update".equals(action)) {
            updateClient(req, resp);
        } else {
            resp.sendRedirect("ClientServlet");
        }
    }

    // ===================== LISTE CLIENTS OPTIMISÉE =====================
    private void listClientsOptimized(HttpServletRequest req, HttpServletResponse resp, Utilisateur user)
            throws ServletException, IOException {

        String keyword = req.getParameter("search");
        List<Client> clients;

        // Filtrer selon le rôle
        if ("ADMIN".equals(user.getRole())) {
            if (keyword != null && !keyword.isEmpty()) {
                clients = clientDAO.search(keyword);
            } else {
                clients = clientDAO.findAll();
            }
        } else {
            if (keyword != null && !keyword.isEmpty()) {
                clients = clientDAO.searchByVille(keyword, user.getVille());
            } else {
                clients = clientDAO.findByVille(user.getVille());
            }
        }

        // OPTIMISATION: Calculer tous les scores en une seule requête
        Map<Integer, Double> scoresMap = pretDAO.calculScoresPourClientsSimple(clients);

        // Construire la liste finale
        List<Map<String, Object>> clientsWithRisque = new ArrayList<>();
        for (Client client : clients) {
            Map<String, Object> clientInfo = new HashMap<>();
            clientInfo.put("client", client);
            
            // Récupérer le score depuis la map
            Double score = scoresMap.get(client.getIdClient());
            if (score == null) score = 0.0;
            
            clientInfo.put("score", score);
            
            // Déterminer le risque
            String risque = determinerRisque(score);
            clientInfo.put("risque", risque);
            clientInfo.put("badgeClass", getBadgeClass(risque));
            
            clientsWithRisque.add(clientInfo);
        }

        req.setAttribute("clientsWithRisque", clientsWithRisque);
        req.getRequestDispatcher("/WEB-INF/clients.jsp").forward(req, resp);
    }
    
    private String determinerRisque(double score) {
        if (score <= 1.5) {
            return "Sain";
        } else if (score <= 2.3) {
            return "À surveiller";
        } else {
            return "À risque";
        }
    }
    
    private String getBadgeClass(String risque) {
        switch (risque) {
            case "Sain": return "bg-success";
            case "À surveiller": return "bg-warning";
            case "À risque": return "bg-danger";
            default: return "bg-secondary";
        }
    }

    // ===================== DÉTAIL CLIENT (optimisé) =====================
    private void showClientDetails(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int idClient = Integer.parseInt(req.getParameter("id"));
            Client client = clientDAO.findById(idClient);

            if (client == null) {
                resp.sendRedirect("ClientServlet");
                return;
            }

            // Pour un seul client, on peut utiliser l'ancienne méthode
            double score = pretDAO.calculScoreClient(client.getIdClient(), client.getRevenu());
            
            String risque = determinerRisque(score);
            String badgeClass = getBadgeClass(risque);

            req.setAttribute("client", client);
            req.setAttribute("score", score);
            req.setAttribute("risque", risque);
            req.setAttribute("badgeClass", badgeClass);
            req.setAttribute("prets", pretDAO.findByClient(client.getIdClient()));

            req.getRequestDispatcher("/WEB-INF/client-details.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("ClientServlet");
        }
    }

    // ===================== AJOUT =====================
    private void addClient(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String ville = req.getParameter("ville");
        String cp = req.getParameter("cp");
        String revenuStr = req.getParameter("revenu");

        if (ville == null || cp == null || revenuStr == null ||
            ville.isEmpty() || cp.isEmpty() || revenuStr.isEmpty()) {

            req.setAttribute("error", "Tous les champs sont obligatoires");
            req.getRequestDispatcher("/WEB-INF/client-add.jsp").forward(req, resp);
            return;
        }

        try {
            double revenu = Double.parseDouble(revenuStr);

            Client client = new Client();
            client.setVille(ville.trim());
            client.setCp(cp.trim());
            client.setRevenu(revenu);

            clientDAO.save(client);
            resp.sendRedirect("ClientServlet");

        } catch (NumberFormatException e) {
            req.setAttribute("error", "Revenu invalide");
            req.setAttribute("ville", ville);
            req.setAttribute("cp", cp);
            req.getRequestDispatcher("/WEB-INF/client-add.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de l'ajout: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/client-add.jsp").forward(req, resp);
        }
    }

    // ===================== MODIFICATION =====================
    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Client client = clientDAO.findById(id);

            if (client != null) {
                req.setAttribute("client", client);
                req.getRequestDispatcher("/WEB-INF/modifierClient.jsp").forward(req, resp);
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("ClientServlet");
    }

    private void updateClient(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            String ville = req.getParameter("ville");
            String cp = req.getParameter("cp");
            String revenuStr = req.getParameter("revenu");
            
            if (ville == null || cp == null || revenuStr == null ||
                ville.isEmpty() || cp.isEmpty() || revenuStr.isEmpty()) {
                
                resp.sendRedirect("ClientServlet?action=showEdit&id=" + id + "&error=Tous les champs sont obligatoires");
                return;
            }
            
            double revenu = Double.parseDouble(revenuStr);

            Client client = clientDAO.findById(id);
            if (client != null) {
                client.setVille(ville.trim());
                client.setCp(cp.trim());
                client.setRevenu(revenu);
                clientDAO.update(client);
            }
        } catch (NumberFormatException e) {
            String id = req.getParameter("id");
            resp.sendRedirect("ClientServlet?action=showEdit&id=" + id + "&error=Revenu invalide");
            return;
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("ClientServlet");
    }

    // ===================== SUPPRESSION =====================
    private void deleteClient(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            clientDAO.delete(id);
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("ClientServlet");
    }
}