package db; // OJO: en minúsculas y en todas tus clases usar "import db.DatabaseConnection;"

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {

    private static final String URL = "jdbc:mariadb://localhost:3306/veterinaria";
    private static final String USER = "root";
    private static final String PASSWORD = "1234"; // tu pass real

    static {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
            System.out.println("✅ Driver MariaDB cargado correctamente");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ No se encontró el driver MariaDB");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
