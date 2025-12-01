package pruebas;

import java.sql.Connection;
import java.sql.SQLException;
import db.DatabaseConnection;

public class TestConexion {
    public static void main(String[] args) {
        System.out.println("Probando conexión a la base de datos...");

        try (Connection con = DatabaseConnection.getConnection()) {
            if (con != null && !con.isClosed()) {
                System.out.println("✅ Conexión OK a la base 'veterinaria'");
            } else {
                System.out.println("⚠ La conexión está cerrada o es nula");
            }
        } catch (SQLException e) {
            System.out.println("❌ Error de SQL al conectar:");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("❌ Error general al conectar:");
            e.printStackTrace();
        }
    }
}
