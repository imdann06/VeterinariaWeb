<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listado de Clientes</title>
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
        /* Estilo para las filas impares (bandas de color) */
        .table-row-odd {
            background-color: #fcfcfc;
        }
    </style>
</head>
<body class="min-h-screen p-8">

    <!-- Definición de URLs (Mantenemos la lógica JSTL del original) -->
    <c:url var="urlNuevo" value="/ClienteServlet">
        <c:param name="accion" value="nuevo"/>
    </c:url>

    <!-- Contenedor Principal -->
    <div class="max-w-7xl mx-auto space-y-8">

        <!-- Encabezado y Acciones Principales -->
        <header class="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-gray-200">
            <h1 class="text-4xl font-extrabold text-gray-800 tracking-tight flex items-center mb-4 sm:mb-0">
                <i class="fas fa-users text-teal-500 mr-3 text-3xl"></i>
                Listado de Clientes
            </h1>

            <div class="flex space-x-4">
                <!-- Botón 'Registrar nuevo cliente' (Primario) -->
                <a href="${urlNuevo}"
                   class="px-5 py-2 text-base font-semibold text-white bg-teal-600 rounded-xl hover:bg-teal-700 transition duration-150 ease-in-out shadow-lg shadow-teal-500/30 flex items-center">
                    <i class="fas fa-user-plus mr-2"></i>
                    Registrar nuevo cliente
                </a>
                
                <!-- Botón 'Salir/Volver' (Secundario) - Se usa la acción original onclick -->
                <button type="button" 
                        onclick="window.location.href='${pageContext.request.contextPath}/'"
                        class="px-5 py-2 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex items-center">
                    <i class="fas fa-sign-out-alt mr-2"></i>
                    Salir
                </button>
            </div>
        </header>

        <!-- Tarjeta de Contenido / Tabla -->
        <div class="bg-white shadow-xl shadow-gray-200/50 rounded-2xl overflow-x-auto">
            
            <table class="min-w-full divide-y divide-gray-200">
                <!-- Encabezados -->
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider rounded-tl-2xl">ID</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Nombre</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Apellido</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Teléfono</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Email</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Dirección</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider rounded-tr-2xl">Acciones</th>
                    </tr>
                </thead>
                
                <!-- Cuerpo de la Tabla con JSTL -->
                <tbody class="divide-y divide-gray-100">
                    <c:forEach var="c" items="${listaClientes}" varStatus="status">
                        
                        <!-- Aplica la clase 'table-row-odd' a las filas impares para las bandas de color -->
                        <tr class="${status.index % 2 == 0 ? '' : 'table-row-odd'}">
                            
                            <!-- Definición de URLs de acción dentro del bucle -->
                            <c:url var="urlEditar" value="/ClienteServlet">
                                <c:param name="accion" value="editar"/>
                                <c:param name="id" value="${c.id}"/>
                            </c:url>

                            <c:url var="urlEliminar" value="/ClienteServlet">
                                <c:param name="accion" value="eliminar"/>
                                <c:param name="id" value="${c.id}"/>
                            </c:url>

                            <!-- Celdas de Datos -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${c.id}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${c.nombre}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${c.apellido}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${c.telefono}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${c.email}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${c.direccion}</td>

                            <!-- Columna Acciones -->
                            <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium space-x-3">
                                <a href="${urlEditar}" class="text-teal-600 hover:text-teal-800 transition duration-150">
                                    <i class="fas fa-edit mr-1"></i> Editar
                                </a>
                                <a href="${urlEliminar}"
                                    onclick="return confirm('¿Seguro que deseas eliminar a ${c.nombre} ${c.apellido}?');"
                                    class="text-red-600 hover:text-red-800 transition duration-150">
                                    <i class="fas fa-trash-alt mr-1"></i> Eliminar
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <!-- Si la lista está vacía -->
                    <c:if test="${empty listaClientes}">
                        <tr>
                            <td colspan="7" class="px-6 py-6 text-center text-gray-500 italic bg-white">
                                <i class="fas fa-info-circle mr-2"></i> No se encontraron clientes registrados.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>
        
    </div>
</body>
</html>