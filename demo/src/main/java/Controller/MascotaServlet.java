package Controller;

import Dao.MascotaDAO;
import Implement.MascotaDAOFile;
import Model.MascotaDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class MascotaServlet extends HttpServlet {

    private MascotaDAO mascotaDAO;

    @Override
    public void init() throws ServletException {
        mascotaDAO = new MascotaDAOFile();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null || accion.isEmpty()) {
            accion = "listar";
        }

        System.out.println("===> DOGET accion = " + accion);

        switch (accion) {
            case "nuevo":
                // FORMULARIO DE REGISTRO
                request.getRequestDispatcher("/jsp/registrarMascota.jsp")
                       .forward(request, response);
                break;

            case "editar": {
                int id = Integer.parseInt(request.getParameter("id"));
                MascotaDTO mascota = mascotaDAO.consultarMascotas(id);
                request.setAttribute("mascota", mascota);
                request.getRequestDispatcher("/jsp/editarMascota.jsp")
                       .forward(request, response);
                break;
            }

            case "eliminar": {
                int id = Integer.parseInt(request.getParameter("id"));
                mascotaDAO.eliminarMascotas(id);
                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar");
                break;
            }

            case "listar":
            default:
                // LISTADO
                List<MascotaDTO> lista = mascotaDAO.listarMascotas();
                request.setAttribute("listaMascotas", lista);
                request.getRequestDispatcher("/jsp/listarMascotas.jsp")
                       .forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "";
        }

        System.out.println("===> DOPOST accion = " + accion);

        switch (accion) {
            case "insertar": {
                MascotaDTO m = new MascotaDTO();
                m.setNombre(request.getParameter("nombre"));
                m.setEspecie(request.getParameter("especie"));
                m.setRaza(request.getParameter("raza"));
                m.setEdad(Integer.parseInt(request.getParameter("edad")));

                String sexoParam = request.getParameter("sexo");
                m.setSexo(sexoParam != null && !sexoParam.isEmpty() ? sexoParam.charAt(0) : ' ');

                m.setPrecio(Double.parseDouble(request.getParameter("precio")));
                m.setTipo(request.getParameter("tipo"));
                m.setEstado(request.getParameter("estado"));

                mascotaDAO.almacenarMascotas(m);

                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar");
                break;
            }

            case "actualizar": {
                MascotaDTO m = new MascotaDTO();
                m.setId(Integer.parseInt(request.getParameter("id")));
                m.setNombre(request.getParameter("nombre"));
                m.setEspecie(request.getParameter("especie"));
                m.setRaza(request.getParameter("raza"));
                m.setEdad(Integer.parseInt(request.getParameter("edad")));

                String sexoParam = request.getParameter("sexo");
                m.setSexo(sexoParam != null && !sexoParam.isEmpty() ? sexoParam.charAt(0) : ' ');

                m.setPrecio(Double.parseDouble(request.getParameter("precio")));
                m.setTipo(request.getParameter("tipo"));
                m.setEstado(request.getParameter("estado"));

                mascotaDAO.actualizarMascotas(m);

                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar");
                break;
            }

            default:
                response.sendRedirect(request.getContextPath() + "/MascotaServlet?accion=listar");
        }
    }
}
