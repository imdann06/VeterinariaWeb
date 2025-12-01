package Controller;

import Dao.ClienteDAO;
import Implement.ClienteDAOFile;
import Model.Cliente;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class ClienteServlet extends HttpServlet {

    private ClienteDAO clienteDAO;

    @Override
    public void init() {
        this.clienteDAO = new ClienteDAOFile();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null || accion.isEmpty()) {
            accion = "listar";
        }

        switch (accion) {
            case "nuevo": {
                request.getRequestDispatcher("/jsp/registrarCliente.jsp")
                       .forward(request, response);
                break;
            }

            case "editar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);
                        Cliente c = clienteDAO.consultarCliente(id);
                        if (c != null) {
                            request.setAttribute("cliente", c);
                            request.getRequestDispatcher("/jsp/editarCliente.jsp")
                                   .forward(request, response);
                            return;
                        }
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                // Si algo falla, volvemos a listar
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar");
                break;
            }

            case "eliminar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);
                        clienteDAO.eliminarCliente(id);
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar");
                break;
            }

            case "listar":
            default: {
                List<Cliente> lista = clienteDAO.listarClientes();
                request.setAttribute("listaClientes", lista);
                request.getRequestDispatcher("/jsp/listarClientes.jsp")
                       .forward(request, response);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "";
        }

        switch (accion) {
            case "insertar": {
                Cliente c = new Cliente();
                c.setNombre(request.getParameter("nombre"));
                c.setApellido(request.getParameter("apellido"));
                c.setTelefono(request.getParameter("telefono"));
                c.setEmail(request.getParameter("email"));
                c.setDireccion(request.getParameter("direccion"));

                clienteDAO.almacenarCliente(c);

                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar");
                break;
            }

            case "actualizar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);

                        Cliente c = new Cliente();
                        c.setId(id);
                        c.setNombre(request.getParameter("nombre"));
                        c.setApellido(request.getParameter("apellido"));
                        c.setTelefono(request.getParameter("telefono"));
                        c.setEmail(request.getParameter("email"));
                        c.setDireccion(request.getParameter("direccion"));

                        clienteDAO.actualizarCliente(c);
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar");
                break;
            }

            default:
                response.sendRedirect(request.getContextPath() + "/ClienteServlet?accion=listar");
        }
    }
}
