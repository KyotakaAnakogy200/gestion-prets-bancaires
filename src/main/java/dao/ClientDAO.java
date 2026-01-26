package dao;

import model.Client;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClientDAO {

    // ===================== LISTE CLIENTS =====================
	public List<Client> findAll() {
	    List<Client> clients = new ArrayList<>();
	    String sql = "SELECT * FROM client ORDER BY id_client ASC";

	    try (Connection c = DBConnection.getConnection();
	         PreparedStatement ps = c.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Client cl = new Client();
	            cl.setIdClient(rs.getInt("id_client"));
	            cl.setVille(rs.getString("ville"));
	            cl.setCp(rs.getString("cp"));
	            cl.setRevenu(rs.getDouble("revenu"));
	            clients.add(cl);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return clients;
	}


    // ===================== COMPTER CLIENTS =====================
    public int countAll() {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps =
                     c.prepareStatement("SELECT COUNT(*) FROM client");
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // ===================== RECHERCHE =====================
    public List<Client> search(String key) {
        List<Client> list = new ArrayList<>();
        String sql = """
            SELECT id_client, ville, cp, revenu
            FROM client
            WHERE CAST(id_client AS TEXT) LIKE ?
               OR ville ILIKE ?
        """;

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, "%" + key + "%");
            ps.setString(2, "%" + key + "%");

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Client cl = new Client();
                cl.setIdClient(rs.getInt("id_client"));
                cl.setVille(rs.getString("ville"));
                cl.setCp(rs.getString("cp"));
                cl.setRevenu(rs.getDouble("revenu"));
                list.add(cl);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ===================== CRUD =====================
    public Client findById(int id) {
        Client c = null;
        String sql = "SELECT id_client, ville, cp, revenu FROM client WHERE id_client=?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                c = new Client();
                c.setIdClient(rs.getInt("id_client"));
                c.setVille(rs.getString("ville"));
                c.setCp(rs.getString("cp"));
                c.setRevenu(rs.getDouble("revenu"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return c;
    }

    public void save(Client client) {
        String sql = "INSERT INTO client (ville, cp, revenu) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, client.getVille());
            ps.setString(2, client.getCp());
            ps.setDouble(3, client.getRevenu());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void update(Client client) {
        String sql = "UPDATE client SET ville=?, cp=?, revenu=? WHERE id_client=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, client.getVille());
            ps.setString(2, client.getCp());
            ps.setDouble(3, client.getRevenu());
            ps.setInt(4, client.getIdClient());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delete(int idClient) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps =
                     conn.prepareStatement("DELETE FROM client WHERE id_client=?")) {

            ps.setInt(1, idClient);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
 // Dans ClientDAO.java
    public List<Client> searchByVille(String key, String ville) {
        List<Client> list = new ArrayList<>();
        String sql = """
            SELECT * FROM client 
            WHERE ville = ? AND (
                CAST(id_client AS TEXT) LIKE ? 
                OR ville ILIKE ?
                OR cp LIKE ?
            )
        """;
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, ville);
            String likeKey = "%" + key + "%";
            ps.setString(2, likeKey);
            ps.setString(3, likeKey);
            ps.setString(4, likeKey);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Client cl = new Client();
                cl.setIdClient(rs.getInt("id_client"));
                cl.setVille(rs.getString("ville"));
                cl.setCp(rs.getString("cp"));
                cl.setRevenu(rs.getDouble("revenu"));
                list.add(cl);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Client> findByVille(String ville) {
        List<Client> list = new ArrayList<>();
        String sql = "SELECT * FROM client WHERE ville = ? ORDER BY id_client ASC";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, ville);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Client cl = new Client();
                cl.setIdClient(rs.getInt("id_client"));
                cl.setVille(rs.getString("ville"));
                cl.setCp(rs.getString("cp"));
                cl.setRevenu(rs.getDouble("revenu"));
                list.add(cl);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
