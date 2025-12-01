package Controller;

import Dao.TransaccionDAO;
import Dao.MascotaDAO;
import Implement.TransaccionDAOFile;
import Implement.MascotaDAOFile;
import Model.Transaccion;
import Model.MascotaDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Date;
import java.util.List;

public class TransaccionServlet extends HttpServlet {

    private TransaccionDAO transaccionDAO;
    private MascotaDAO mascotaDAO;

    @Override
    public void init() {
        this.transaccionDAO = new TransaccionDAOFile();
        this.mascotaDAO = new MascotaDAOFile();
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
                cargarMascotas(request);
                request.getRequestDispatcher("/jsp/registrarTransaccion.jsp")
                       .forward(request, response);
                break;
            }

            case "editar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);
                        Transaccion t = transaccionDAO.consultarTransaccion(id);
                        if (t != null) {
                            request.setAttribute("transaccion", t);
                            cargarMascotas(request);
                            request.getRequestDispatcher("/jsp/editarTransaccion.jsp")
                                   .forward(request, response);
                            return;
                        }
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                response.sendRedirect(request.getContextPath() + "/TransaccionServlet?accion=listar");
                break;
            }

            case "eliminar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);
                        transaccionDAO.eliminarTransaccion(id);
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                response.sendRedirect(request.getContextPath() + "/TransaccionServlet?accion=listar");
                break;
            }

            case "listar":
            default: {
                List<Transaccion> lista = transaccionDAO.listarTransacciones();
                request.setAttribute("listaTransacciones", lista);
                request.getRequestDispatcher("/jsp/listarTransacciones.jsp")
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
                Transaccion t = new Transaccion();
                t.setFecha(new Date()); // fecha actual
                t.setTipo(request.getParameter("tipo"));
                t.setPrecioFinal(Double.parseDouble(request.getParameter("precio_final")));
                t.setIdMascota(Integer.parseInt(request.getParameter("id_mascota")));
                t.setIdCliente(Integer.parseInt(request.getParameter("id_cliente")));

                transaccionDAO.almacenarTransaccion(t);

                response.sendRedirect(request.getContextPath() + "/TransaccionServlet?accion=listar");
                break;
            }

            case "actualizar": {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);

                        Transaccion t = new Transaccion();
                        t.setId(id);
                        t.setFecha(new Date()); // podríamos leerla del form si quisieras
                        t.setTipo(request.getParameter("tipo"));
                        t.setPrecioFinal(Double.parseDouble(request.getParameter("precio_final")));
                        t.setIdMascota(Integer.parseInt(request.getParameter("id_mascota")));
                        t.setIdCliente(Integer.parseInt(request.getParameter("id_cliente")));

                        transaccionDAO.actualizarTransaccion(t);
                    } catch (NumberFormatException e) {
                        e.printStackTrace();
                    }
                }
                response.sendRedirect(request.getContextPath() + "/TransaccionServlet?accion=listar");
                break;
            }

            default:
                response.sendRedirect(request.getContextPath() + "/TransaccionServlet?accion=listar");
        }
    }

    private void cargarMascotas(HttpServletRequest request) {
        List<MascotaDTO> mascotas = mascotaDAO.listarMascotas();
        request.setAttribute("listaMascotas", mascotas);
    }
}
