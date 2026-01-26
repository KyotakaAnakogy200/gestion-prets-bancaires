package dao;

import model.Pret;
import model.Client;
import service.PredictionService;

import java.sql.*;
import java.util.*;

public class PretDAO {

    // ===================== TOUS LES PRÊTS =====================
    public List<Pret> findAll() throws Exception {
        List<Pret> list = new ArrayList<>();
        String sql = "SELECT * FROM pret ORDER BY id_pret DESC";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("id_client"));
                list.add(p);
            }
        }
        return list;
    }

    // ===================== PRÊTS PAR VILLE =====================
    public List<Pret> findByVille(String ville) throws Exception {
        List<Pret> list = new ArrayList<>();
        String sql = """
            SELECT p.* FROM pret p
            JOIN client c ON p.id_client = c.id_client
            WHERE c.ville = ?
            ORDER BY p.id_pret DESC
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, ville);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("id_client"));
                list.add(p);
            }
        }
        return list;
    }

    // ===================== PRÊTS PAR CLIENT =====================
    public List<Pret> findByClient(int idClient) throws Exception {
        List<Pret> list = new ArrayList<>();

        String sql = """
            SELECT id_pret, type, taux, duree, mensualite
            FROM pret
            WHERE id_client=?
            ORDER BY id_pret DESC
        """;

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, idClient);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(idClient);
                list.add(p);
            }
        }
        return list;
    }

    // ===================== AJOUT PRÊT =====================
    public void add(Pret p) throws Exception {
        String sql = """
            INSERT INTO pret(type,taux,duree,mensualite,id_client)
            VALUES(?,?,?,?,?)
        """;

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, p.getType());
            ps.setDouble(2, p.getTaux());
            ps.setInt(3, p.getDuree());
            ps.setDouble(4, p.getMensualite());
            ps.setInt(5, p.getIdClient());
            ps.executeUpdate();
        }
    }

    // ===================== SUPPRIMER PRÊT =====================
    public void delete(int idPret) throws Exception {
        String sql = "DELETE FROM pret WHERE id_pret=?";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setInt(1, idPret);
            ps.executeUpdate();
        }
    }

    // ===================== TROUVER PRÊT PAR ID =====================
    public Pret findById(int idPret) throws Exception {
        String sql = "SELECT * FROM pret WHERE id_pret=?";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setInt(1, idPret);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("id_client"));
                return p;
            }
        }
        return null;
    }

    // ===================== MÉTHODES OPTIMISÉES AVEC JOINTURES =====================

    // Tous les prêts avec détails clients (pour admin)
    public List<Map<String, Object>> findAllWithClientDetails() throws Exception {
        List<Map<String, Object>> results = new ArrayList<>();
        String sql = """
            SELECT p.*, c.id_client as client_id, c.ville, c.cp, c.revenu
            FROM pret p
            JOIN client c ON p.id_client = c.id_client
            ORDER BY p.id_pret DESC
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                // Créer l'objet Pret
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("client_id"));
                
                // Créer l'objet Client
                Client client = new Client();
                client.setIdClient(rs.getInt("client_id"));
                client.setVille(rs.getString("ville"));
                client.setCp(rs.getString("cp"));
                client.setRevenu(rs.getDouble("revenu"));
                
                // Ajouter au résultat
                Map<String, Object> detail = new HashMap<>();
                detail.put("pret", p);
                detail.put("client", client);
                results.add(detail);
            }
        }
        return results;
    }

    // Prêts par ville avec détails clients (pour agent)
    public List<Map<String, Object>> findByVilleWithClientDetails(String ville) throws Exception {
        List<Map<String, Object>> results = new ArrayList<>();
        String sql = """
            SELECT p.*, c.id_client as client_id, c.ville, c.cp, c.revenu
            FROM pret p
            JOIN client c ON p.id_client = c.id_client
            WHERE c.ville = ?
            ORDER BY p.id_pret DESC
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, ville);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                // Créer l'objet Pret
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("client_id"));
                
                // Créer l'objet Client
                Client client = new Client();
                client.setIdClient(rs.getInt("client_id"));
                client.setVille(rs.getString("ville"));
                client.setCp(rs.getString("cp"));
                client.setRevenu(rs.getDouble("revenu"));
                
                // Ajouter au résultat
                Map<String, Object> detail = new HashMap<>();
                detail.put("pret", p);
                detail.put("client", client);
                results.add(detail);
            }
        }
        return results;
    }

    // Recherche optimisée avec détails clients
    public List<Map<String, Object>> searchWithClientDetails(String keyword) throws Exception {
        List<Map<String, Object>> results = new ArrayList<>();
        String sql = """
            SELECT p.*, c.id_client as client_id, c.ville, c.cp, c.revenu
            FROM pret p
            JOIN client c ON p.id_client = c.id_client
            WHERE p.type ILIKE ? 
               OR c.ville ILIKE ?
               OR CAST(p.id_pret AS TEXT) LIKE ?
            ORDER BY p.id_pret DESC
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            String likeKeyword = "%" + keyword + "%";
            ps.setString(1, likeKeyword);
            ps.setString(2, likeKeyword);
            ps.setString(3, likeKeyword);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                // Créer l'objet Pret
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("client_id"));
                
                // Créer l'objet Client
                Client client = new Client();
                client.setIdClient(rs.getInt("client_id"));
                client.setVille(rs.getString("ville"));
                client.setCp(rs.getString("cp"));
                client.setRevenu(rs.getDouble("revenu"));
                
                // Ajouter au résultat
                Map<String, Object> detail = new HashMap<>();
                detail.put("pret", p);
                detail.put("client", client);
                results.add(detail);
            }
        }
        return results;
    }

    // ===================== SCORE GLOBAL CLIENT (OPTIMISÉ) =====================
    public double calculScoreClient(int idClient, double revenuClient) {
        String sql = "SELECT mensualite, duree FROM pret WHERE id_client=?";
        int totalScore = 0;
        int nbPrets = 0;

        PredictionService psrv = new PredictionService();

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, idClient);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                double mensualite = rs.getDouble("mensualite");
                int duree = rs.getInt("duree");

                // Prédiction du risque pour chaque prêt
                String risque = psrv.risquePret(
                        revenuClient,
                        mensualite,
                        duree
                );

                totalScore += psrv.scoreRisque(risque);
                nbPrets++;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        if (nbPrets == 0) return 0;
        return (double) totalScore / nbPrets;
    }

    // ===================== NOUVELLE MÉTHODE OPTIMISÉE : CALCUL DES SCORES POUR PLUSIEURS CLIENTS =====================
    public Map<Integer, Double> calculScoresPourClients(List<Client> clients) {
        Map<Integer, Double> scores = new HashMap<>();
        
        if (clients == null || clients.isEmpty()) {
            return scores;
        }
        
        try {
            // Préparer la requête pour récupérer tous les prêts des clients concernés
            StringBuilder sqlBuilder = new StringBuilder(
                "SELECT p.id_client, p.mensualite, p.duree, c.revenu " +
                "FROM pret p " +
                "JOIN client c ON p.id_client = c.id_client " +
                "WHERE p.id_client IN ("
            );
            
            // Construire la liste des placeholders
            for (int i = 0; i < clients.size(); i++) {
                if (i > 0) sqlBuilder.append(",");
                sqlBuilder.append("?");
            }
            sqlBuilder.append(")");
            
            String sql = sqlBuilder.toString();
            
            try (Connection c = DBConnection.getConnection();
                 PreparedStatement ps = c.prepareStatement(sql)) {
                
                // Définir les paramètres
                for (int i = 0; i < clients.size(); i++) {
                    ps.setInt(i + 1, clients.get(i).getIdClient());
                }
                
                // Exécuter la requête
                ResultSet rs = ps.executeQuery();
                
                // Structure temporaire pour stocker les prêts par client
                Map<Integer, List<PretInfo>> pretsParClient = new HashMap<>();
                Map<Integer, Double> revenusParClient = new HashMap<>();
                
                while (rs.next()) {
                    int idClient = rs.getInt("id_client");
                    double mensualite = rs.getDouble("mensualite");
                    int duree = rs.getInt("duree");
                    double revenu = rs.getDouble("revenu");
                    
                    PretInfo pretInfo = new PretInfo(mensualite, duree);
                    pretsParClient.computeIfAbsent(idClient, k -> new ArrayList<>()).add(pretInfo);
                    revenusParClient.put(idClient, revenu);
                }
                
                // Calculer le score pour chaque client qui a des prêts
                PredictionService psrv = new PredictionService();
                
                for (Map.Entry<Integer, List<PretInfo>> entry : pretsParClient.entrySet()) {
                    int idClient = entry.getKey();
                    List<PretInfo> prets = entry.getValue();
                    Double revenu = revenusParClient.get(idClient);
                    
                    if (revenu != null && prets != null && !prets.isEmpty()) {
                        int totalScore = 0;
                        for (PretInfo pret : prets) {
                            String risque = psrv.risquePret(revenu, pret.mensualite, pret.duree);
                            totalScore += psrv.scoreRisque(risque);
                        }
                        scores.put(idClient, (double) totalScore / prets.size());
                    }
                }
                
                // Pour les clients sans prêts, score = 0
                for (Client client : clients) {
                    if (!scores.containsKey(client.getIdClient())) {
                        scores.put(client.getIdClient(), 0.0);
                    }
                }
                
            }
        } catch (Exception e) {
            e.printStackTrace();
            // En cas d'erreur, retourner un score par défaut
            for (Client client : clients) {
                scores.put(client.getIdClient(), 0.0);
            }
        }
        
        return scores;
    }

    // ===================== VERSION ALTERNATIVE PLUS SIMPLE =====================
    public Map<Integer, Double> calculScoresPourClientsSimple(List<Client> clients) {
        Map<Integer, Double> scores = new HashMap<>();
        
        if (clients == null || clients.isEmpty()) {
            return scores;
        }
        
        // Récupérer tous les IDs clients
        List<Integer> clientIds = new ArrayList<>();
        Map<Integer, Double> revenus = new HashMap<>();
        
        for (Client client : clients) {
            clientIds.add(client.getIdClient());
            revenus.put(client.getIdClient(), client.getRevenu());
            scores.put(client.getIdClient(), 0.0); // Valeur par défaut
        }
        
        try {
            // Une seule requête pour tous les prêts
            String sql = "SELECT id_client, mensualite, duree FROM pret WHERE id_client IN (" + 
                         String.join(",", Collections.nCopies(clientIds.size(), "?")) + ")";
            
            try (Connection c = DBConnection.getConnection();
                 PreparedStatement ps = c.prepareStatement(sql)) {
                
                for (int i = 0; i < clientIds.size(); i++) {
                    ps.setInt(i + 1, clientIds.get(i));
                }
                
                ResultSet rs = ps.executeQuery();
                
                // Grouper les prêts par client
                Map<Integer, List<double[]>> pretsParClient = new HashMap<>();
                
                while (rs.next()) {
                    int idClient = rs.getInt("id_client");
                    double mensualite = rs.getDouble("mensualite");
                    int duree = rs.getInt("duree");
                    
                    pretsParClient.computeIfAbsent(idClient, k -> new ArrayList<>())
                                 .add(new double[]{mensualite, duree});
                }
                
                // Calculer les scores
                PredictionService psrv = new PredictionService();
                
                for (Map.Entry<Integer, List<double[]>> entry : pretsParClient.entrySet()) {
                    int idClient = entry.getKey();
                    List<double[]> prets = entry.getValue();
                    Double revenu = revenus.get(idClient);
                    
                    if (revenu != null) {
                        int totalScore = 0;
                        for (double[] pret : prets) {
                            String risque = psrv.risquePret(revenu, pret[0], (int) pret[1]);
                            totalScore += psrv.scoreRisque(risque);
                        }
                        scores.put(idClient, (double) totalScore / prets.size());
                    }
                }
                
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return scores;
    }

    // ===================== STATISTIQUES RAPIDES =====================
    public int countAll() {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM pret");
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countByType(String type) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM pret WHERE type=?")) {

            ps.setString(1, type);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // ===================== PRÊTS PAR RECHERCHE (version simple) =====================
    public List<Pret> search(String keyword) throws Exception {
        List<Pret> list = new ArrayList<>();
        String sql = """
            SELECT p.* FROM pret p
            JOIN client c ON p.id_client = c.id_client
            WHERE p.type ILIKE ? 
               OR c.ville ILIKE ?
               OR CAST(p.id_pret AS TEXT) LIKE ?
            ORDER BY p.id_pret DESC
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            String likeKeyword = "%" + keyword + "%";
            ps.setString(1, likeKeyword);
            ps.setString(2, likeKeyword);
            ps.setString(3, likeKeyword);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Pret p = new Pret();
                p.setIdPret(rs.getInt("id_pret"));
                p.setType(rs.getString("type"));
                p.setTaux(rs.getDouble("taux"));
                p.setDuree(rs.getInt("duree"));
                p.setMensualite(rs.getDouble("mensualite"));
                p.setIdClient(rs.getInt("id_client"));
                list.add(p);
            }
        }
        return list;
    }
    
    // ===================== MÉTHODE POUR DASHBOARD (optimisée) =====================
    public Map<String, Integer> getRisqueStats() {
        Map<String, Integer> stats = new HashMap<>();
        stats.put("Faible", 0);
        stats.put("Moyen", 0);
        stats.put("Élevé", 0);
        
        try {
            // Cette requête calcule le risque en SQL
            String sql = """
                SELECT 
                    CASE 
                        WHEN (p.mensualite / c.revenu * 100) < 30 AND p.duree < 120 THEN 'Faible'
                        WHEN (p.mensualite / c.revenu * 100) < 45 AND p.duree <= 240 THEN 'Moyen'
                        ELSE 'Élevé'
                    END as risque,
                    COUNT(*) as count
                FROM pret p
                JOIN client c ON p.id_client = c.id_client
                GROUP BY 
                    CASE 
                        WHEN (p.mensualite / c.revenu * 100) < 30 AND p.duree < 120 THEN 'Faible'
                        WHEN (p.mensualite / c.revenu * 100) < 45 AND p.duree <= 240 THEN 'Moyen'
                        ELSE 'Élevé'
                    END
            """;
            
            try (Connection c = DBConnection.getConnection();
                 PreparedStatement ps = c.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {
                
                while (rs.next()) {
                    String risque = rs.getString("risque");
                    int count = rs.getInt("count");
                    stats.put(risque, count);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback simple
            try {
                int total = countAll();
                stats.put("Faible", (int)(total * 0.6));
                stats.put("Moyen", (int)(total * 0.3));
                stats.put("Élevé", (int)(total * 0.1));
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
        
        return stats;
    }
    
    // ===================== CLASSE INTERNE POUR STOCKER LES INFOS DES PRÊTS =====================
    private static class PretInfo {
        double mensualite;
        int duree;
        
        PretInfo(double mensualite, int duree) {
            this.mensualite = mensualite;
            this.duree = duree;
        }
    }
}