package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    // Parametres lus dans l'environnement : aucun mot de passe dans le code source.
    private static final String URL = env("DB_URL", "jdbc:postgresql://localhost:5432/banque_prets");
    private static final String USER = env("DB_USER", "postgres");
    private static final String PASSWORD = env("DB_PASSWORD", "");

    private static String env(String nom, String defaut) {
        String valeur = System.getenv(nom);
        return valeur == null || valeur.isEmpty() ? defaut : valeur;
    }

    static {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver PostgreSQL introuvable", e);
        }
    }

    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
