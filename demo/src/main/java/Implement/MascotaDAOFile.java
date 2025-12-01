package Implement;

import Dao.MascotaDAO;
import db.DatabaseConnection;
import Model.MascotaDTO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MascotaDAOFile implements MascotaDAO {

    @Override
    public boolean almacenarMascotas(MascotaDTO mascota) {
        String sql = "INSERT INTO mascota (nombre, especie, raza, edad, sexo, precio, tipo, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, mascota.getNombre());
            ps.setString(2, mascota.getEspecie());
            ps.setString(3, mascota.getRaza());
            ps.setInt(4, mascota.getEdad());
            ps.setString(5, String.valueOf(mascota.getSexo())); // char → String
            ps.setDouble(6, mascota.getPrecio());
            ps.setString(7, mascota.getTipo());
            ps.setString(8, mascota.getEstado());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public MascotaDTO consultarMascotas(int id) {
        String sql = "SELECT * FROM mascota WHERE id = ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearMascota(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<MascotaDTO> listarMascotas() {
        List<MascotaDTO> lista = new ArrayList<>();
        String sql = "SELECT * FROM mascota";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearMascota(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public boolean eliminarMascotas(int id) {
        String sql = "DELETE FROM mascota WHERE id = ?";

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
    public boolean actualizarMascotas(MascotaDTO mascota) {
        String sql = "UPDATE mascota SET nombre=?, especie=?, raza=?, edad=?, sexo=?, " +
                     "precio=?, tipo=?, estado=? WHERE id=?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, mascota.getNombre());
            ps.setString(2, mascota.getEspecie());
            ps.setString(3, mascota.getRaza());
            ps.setInt(4, mascota.getEdad());
            ps.setString(5, String.valueOf(mascota.getSexo()));
            ps.setDouble(6, mascota.getPrecio());
            ps.setString(7, mascota.getTipo());
            ps.setString(8, mascota.getEstado());
            ps.setInt(9, mascota.getId());   // aquí tu DTO debería tener int id

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ---- método privado para mapear ResultSet → MascotaDTO ----
    private MascotaDTO mapearMascota(ResultSet rs) throws SQLException {
        MascotaDTO m = new MascotaDTO();

        m.setId(rs.getInt("id"));
        m.setNombre(rs.getString("nombre"));
        m.setEspecie(rs.getString("especie"));
        m.setRaza(rs.getString("raza"));
        m.setEdad(rs.getInt("edad"));

        String sexo = rs.getString("sexo");
        m.setSexo(sexo != null && !sexo.isEmpty() ? sexo.charAt(0) : ' ');

        m.setPrecio(rs.getDouble("precio"));
        m.setTipo(rs.getString("tipo"));
        m.setEstado(rs.getString("estado"));

        return m;
    }
}
