package Dao;

import Model.MascotaDTO;
import java.util.List;

public interface MascotaDAO {

    public boolean almacenarMascotas(MascotaDTO mascota);

    public MascotaDTO consultarMascotas(int id);         
    public List<MascotaDTO> listarMascotas();

    public boolean eliminarMascotas(int id);

    public boolean actualizarMascotas(MascotaDTO mascota);
}
