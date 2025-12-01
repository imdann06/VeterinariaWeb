package Implement;

import Dao.TransaccionDAO;
import Model.MascotaDTO;
import Model.Transaccion;
import db.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class TransaccionDAOFile implements TransaccionDAO {

   @Override
public boolean almacenarTransaccion(Transaccion transaccion) {
    String sql = "INSERT INTO transaccion (fecha, tipo, precio_final, id_mascota, id_cliente) " +
                 "VALUES (?, ?, ?, ?, ?)";

    try (Connection con = DatabaseConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setTimestamp(1, new Timestamp(transaccion.getFecha().getTime()));
        ps.setString(2, transaccion.getTipo());
        ps.setDouble(3, transaccion.getPrecioFinal());
        ps.setInt(4, transaccion.getIdMascota());
        ps.setInt(5, transaccion.getIdCliente());

        int filas = ps.executeUpdate();
        System.out.println("TransaccionDAOFile.almacenarTransaccion -> filas afectadas = " + filas);
        return filas > 0;

    } catch (SQLException e) {
        System.out.println("Error al insertar transacción:");
        e.printStackTrace();       // 👉 MUY IMPORTANTE para ver el error en la consola de Tomcat
        return false;
    }
}

    @Override
    public Transaccion consultarTransaccion(int id) {
        String sql = "SELECT * FROM transaccion WHERE id = ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearTransaccion(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Transaccion> listarTransacciones() {
        List<Transaccion> lista = new ArrayList<>();
        String sql = "SELECT * FROM transaccion";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearTransaccion(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    @Override
    public boolean eliminarTransaccion(int id) {
        String sql = "DELETE FROM transaccion WHERE id = ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizarTransaccion(Transaccion transaccion) {
        String sql = "UPDATE transaccion SET fecha = ?, tipo = ?, precio_final = ?, " +
                     "id_mascota = ?, id_cliente = ? WHERE id = ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setTimestamp(1, new Timestamp(transaccion.getFecha().getTime()));
            ps.setString(2, transaccion.getTipo());
            ps.setDouble(3, transaccion.getPrecioFinal());
            ps.setInt(4, transaccion.getIdMascota());
            ps.setInt(5, transaccion.getIdCliente());
            ps.setInt(6, transaccion.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Transaccion mapearTransaccion(ResultSet rs) throws SQLException {
        Transaccion t = new Transaccion();

        t.setId(rs.getInt("id"));

        Timestamp ts = rs.getTimestamp("fecha");
        if (ts != null) {
            t.setFecha(new Date(ts.getTime()));
        }

        t.setTipo(rs.getString("tipo"));
        t.setPrecioFinal(rs.getDouble("precio_final"));
        t.setIdMascota(rs.getInt("id_mascota"));
        t.setIdCliente(rs.getInt("id_cliente"));

        return t;
    }
    @Override
public List<MascotaDTO> listarMascotasDeCliente(int idCliente) {
    List<MascotaDTO> lista = new ArrayList<>();

    
    String sql = "SELECT m.* " +
                 "FROM transaccion t " +
                 "INNER JOIN mascota m ON t.id_mascota = m.id " +
                 "WHERE t.id_cliente = ?";

    try (Connection con = DatabaseConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, idCliente);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                MascotaDTO m = new MascotaDTO();
                m.setId(rs.getInt("id"));
                m.setNombre(rs.getString("nombre"));
                m.setEspecie(rs.getString("especie"));
                m.setRaza(rs.getString("raza"));
                m.setEdad(rs.getInt("edad"));
                m.setSexo(rs.getString("sexo").charAt(0));
                m.setPrecio(rs.getDouble("precio"));
                m.setTipo(rs.getString("tipo"));
                m.setEstado(rs.getString("estado"));
                lista.add(m);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return lista;
}
}
