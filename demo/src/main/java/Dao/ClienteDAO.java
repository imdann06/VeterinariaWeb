package Dao;

import Model.Cliente;
import java.util.List;

public interface ClienteDAO {

    boolean almacenarCliente(Cliente cliente);

    Cliente consultarCliente(int id);

    List<Cliente> listarClientes();

    boolean eliminarCliente(int id);

    boolean actualizarCliente(Cliente cliente);

    List<Cliente> buscarClientesPorNombre(String nombre);
}
