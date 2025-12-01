<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page import="Model.Transaccion"%>
<%
    // Recuperamos el objeto Transaccion enviado desde el Servlet
    Transaccion t = (Transaccion) request.getAttribute("transaccion");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Transacción</title>
    <!-- Carga de Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Carga de Font Awesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        /* Configuración de la fuente Inter */
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap');
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8fafc; /* Fondo gris muy suave */
        }
        /* Estilo para inputs enfocados */
        .form-input {
            @apply w-full p-3 border border-gray-200 rounded-xl focus:ring-pink-500 focus:border-pink-500 transition duration-150 ease-in-out shadow-sm;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #ec4899; /* pink-500 */
            box-shadow: 0 0 0 3px rgba(236, 72, 153, 0.3); /* Sombra pink */
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center p-8">

    <!-- Contenedor Principal / Tarjeta de Edición -->
    <div class="w-full max-w-lg bg-white shadow-2xl shadow-pink-200/50 rounded-2xl p-8 space-y-8">

        <!-- Encabezado -->
        <header class="pb-4 border-b border-gray-100 text-center">
            <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-pink-50 mb-3">
                <i class="fas fa-file-invoice-dollar text-3xl text-pink-600"></i>
            </div>
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight">
                Editar Transacción
            </h1>
            <p class="text-gray-500 text-sm mt-1">ID Transacción: <span class="font-bold text-pink-600"><%= t.getId() %></span></p>
        </header>

        <!-- Formulario -->
        <form action="${pageContext.request.contextPath}/TransaccionServlet" method="post" class="space-y-6">

            <!-- Inputs Ocultos -->
            <input type="hidden" name="accion" value="actualizar"/>
            <input type="hidden" name="id" value="<%= t.getId() %>"/>

            <!-- Grid de Campos (1 Columna) -->
            <div class="space-y-4">

                <!-- Tipo (Selector con lógica JSP) -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-handshake mr-2 text-pink-500/80"></i> Tipo de Transacción
                    </label>
                    <div class="relative">
                        <select name="tipo" required class="form-input appearance-none">
                            <option value="COMPRA" <%= "COMPRA".equals(t.getTipo()) ? "selected" : "" %>>COMPRA</option>
                            <option value="ADOPCION" <%= "ADOPCION".equals(t.getTipo()) ? "selected" : "" %>>ADOPCIÓN</option>
                        </select>
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-4 text-gray-500">
                            <i class="fas fa-chevron-down text-xs"></i>
                        </div>
                    </div>
                </div>

                <!-- Precio Final -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-money-bill-wave mr-2 text-pink-500/80"></i> Precio Final
                    </label>
                    <input type="number" step="0.01" name="precio_final"
                           value="<%= t.getPrecioFinal() %>" required
                           class="form-input"/>
                </div>

                <!-- Mascota (Selector con lógica JSTL) -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-dog mr-2 text-pink-500/80"></i> Mascota
                    </label>
                    <div class="relative">
                        <select name="id_mascota" required class="form-input appearance-none">
                            <c:forEach var="m" items="${listaMascotas}">
                                <option value="${m.id}"
                                    <c:if test="${m.id == t.idMascota}">selected</c:if>>
                                    ${m.id} - ${m.nombre}
                                </option>
                            </c:forEach>
                        </select>
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-4 text-gray-500">
                            <i class="fas fa-chevron-down text-xs"></i>
                        </div>
                    </div>
                </div>

                <!-- ID Cliente -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-user mr-2 text-pink-500/80"></i> ID Cliente
                    </label>
                    <input type="number" name="id_cliente"
                           value="<%= t.getIdCliente() %>" required
                           class="form-input"/>
                </div>

            </div>

            <!-- Botones de Acción -->
            <div class="pt-6 flex flex-col sm:flex-row justify-end gap-3 border-t border-gray-100 mt-4">

                <!-- Botón Cancelar -->
                <a href="${pageContext.request.contextPath}/TransaccionServlet?accion=listar"
                   class="px-6 py-3 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex justify-center items-center no-underline">
                    <i class="fas fa-times-circle mr-2"></i>
                    Cancelar
                </a>

                <!-- Botón Actualizar -->
                <button type="submit"
                        class="px-6 py-3 text-base font-semibold text-white bg-pink-600 rounded-xl hover:bg-pink-700 transition duration-150 ease-in-out shadow-lg shadow-pink-500/30 flex justify-center items-center">
                    <i class="fas fa-save mr-2"></i>
                    Actualizar Transacción
                </button>
            </div>
        </form>

    </div>
</body>
</html>