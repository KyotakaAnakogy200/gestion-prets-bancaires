package dao;

import model.Utilisateur;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // 🔐 Authentification
    public Utilisateur authenticate(String login, String password) throws Exception {
        Connection c = DBConnection.getConnection();
        PreparedStatement ps = c.prepareStatement(
            "SELECT * FROM utilisateur WHERE login=? AND password=?");
        ps.setString(1, login);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            Utilisateur u = new Utilisateur();
            u.setIdUser(rs.getInt("id_user"));
            u.setLogin(rs.getString("login"));
            u.setRole(rs.getString("role"));
            u.setVille(rs.getString("ville"));
            return u;
        }
        return null;
    }

    // 📄 Liste des agents
    public List<Utilisateur> findAgents() {
        List<Utilisateur> list = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur WHERE role='AGENT' ORDER BY id_user";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUser(rs.getInt("id_user"));
                u.setLogin(rs.getString("login"));
                u.setRole(rs.getString("role"));
                u.setVille(rs.getString("ville"));
                list.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ➕ Ajouter agent
    public void addAgent(Utilisateur u) {
        String sql =
            "INSERT INTO utilisateur(login,password,role,ville) VALUES(?,?,?,?)";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, u.getLogin());
            ps.setString(2, u.getPassword());
            ps.setString(3, "AGENT");
            ps.setString(4, u.getVille());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✏️ Modifier agent
    public void updateAgent(Utilisateur u) {
        String sql =
            "UPDATE utilisateur SET login=?, ville=? WHERE id_user=?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, u.getLogin());
            ps.setString(2, u.getVille());
            ps.setInt(3, u.getIdUser());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🗑️ Supprimer agent
    public void deleteAgent(int id) {
        String sql = "DELETE FROM utilisateur WHERE id_user=?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🔍 Trouver par ID
    public Utilisateur findById(int id) {
        String sql = "SELECT * FROM utilisateur WHERE id_user=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUser(rs.getInt("id_user"));
                u.setLogin(rs.getString("login"));
                u.setRole(rs.getString("role"));
                u.setVille(rs.getString("ville"));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
