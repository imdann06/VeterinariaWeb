package Controller;

import Dao.ClienteDAO;
import Dao.TransaccionDAO;
import Implement.ClienteDAOFile;
import Implement.TransaccionDAOFile;
import Model.Cliente;
import Model.MascotaDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ConsultaClienteServlet extends HttpServlet {

    private ClienteDAO clienteDAO;
    private TransaccionDAO transaccionDAO;

    @Override
    public void init() {
        this.clienteDAO = new ClienteDAOFile();
        this.transaccionDAO = new TransaccionDAOFile();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        // Sin acción: solo mostrar el formulario
        if (accion == null || accion.isEmpty()) {
            request.getRequestDispatcher("/jsp/consultarCliente.jsp")
                   .forward(request, response);
            return;
        }

        if ("buscar".equals(accion)) {
            String criterio = request.getParameter("criterio"); // "id" o "nombre"
            String valor = request.getParameter("valor");

            if (criterio == null || valor == null || valor.trim().isEmpty()) {
                request.setAttribute("error", "Debe ingresar un valor de búsqueda.");
                request.getRequestDispatcher("/jsp/consultarCliente.jsp")
                       .forward(request, response);
                return;
            }

            if ("id".equals(criterio)) {
                try {
                    int id = Integer.parseInt(valor);
                    Cliente c = clienteDAO.consultarCliente(id);

                    if (c != null) {
                        List<MascotaDTO> mascotas = transaccionDAO.listarMascotasDeCliente(id);
                        request.setAttribute("clienteUnico", c);
                        request.setAttribute("mascotasClienteUnico", mascotas);
                    } else {
                        request.setAttribute("mensaje", "No se encontró un cliente con ese ID.");
                    }

                } catch (NumberFormatException e) {
                    request.setAttribute("error", "El ID debe ser un número entero.");
                }

            } else if ("nombre".equals(criterio)) {
                List<Cliente> clientes = clienteDAO.buscarClientesPorNombre(valor);
                request.setAttribute("listaClientes", clientes);

                Map<Integer, List<MascotaDTO>> mascotasPorCliente = new HashMap<>();
                if (clientes != null) {
                    for (Cliente cli : clientes) {
                        List<MascotaDTO> masc = transaccionDAO.listarMascotasDeCliente(cli.getId());
                        mascotasPorCliente.put(cli.getId(), masc);
                    }
                }
                request.setAttribute("mascotasPorCliente", mascotasPorCliente);

                if (clientes == null || clientes.isEmpty()) {
                    request.setAttribute("mensaje", "No se encontraron clientes con ese nombre.");
                }
            }

            request.getRequestDispatcher("/jsp/consultarCliente.jsp")
                   .forward(request, response);
        }
    }
}
