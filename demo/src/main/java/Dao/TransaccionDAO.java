package Dao;

import Model.MascotaDTO;
import Model.Transaccion;
import java.util.List;

public interface TransaccionDAO {

    boolean almacenarTransaccion(Transaccion transaccion);

    Transaccion consultarTransaccion(int id);

    List<Transaccion> listarTransacciones();

    boolean eliminarTransaccion(int id);

    boolean actualizarTransaccion(Transaccion transaccion);
    
    List<MascotaDTO> listarMascotasDeCliente(int idCliente);

}
