<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listado de Transacciones</title>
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
    <c:url var="urlNuevo" value="/TransaccionServlet">
        <c:param name="accion" value="nuevo"/>
    </c:url>

    <!-- Contenedor Principal -->
    <div class="max-w-7xl mx-auto space-y-8">

        <!-- Encabezado y Acciones Principales -->
        <header class="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-gray-200">
            <h1 class="text-4xl font-extrabold text-gray-800 tracking-tight flex items-center mb-4 sm:mb-0">
                <i class="fas fa-exchange-alt text-purple-500 mr-3 text-3xl"></i>
                Listado de Transacciones
            </h1>

            <div class="flex space-x-4">
                <!-- Botón 'Registrar nueva transacción' (Primario) -->
                <a href="${urlNuevo}"
                   class="px-5 py-2 text-base font-semibold text-white bg-purple-600 rounded-xl hover:bg-purple-700 transition duration-150 ease-in-out shadow-lg shadow-purple-500/30 flex items-center">
                    <i class="fas fa-plus mr-2"></i>
                    Registrar nueva transacción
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
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Fecha</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Tipo</th>
                        <th class="px-6 py-3 text-right text-xs font-bold text-gray-600 uppercase tracking-wider">Precio Final</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider">ID Mascota</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider">ID Cliente</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider rounded-tr-2xl">Acciones</th>
                    </tr>
                </thead>
                
                <!-- Cuerpo de la Tabla con JSTL -->
                <tbody class="divide-y divide-gray-100">
                    <c:forEach var="t" items="${listaTransacciones}" varStatus="status">
                        
                        <!-- Aplica la clase 'table-row-odd' a las filas impares para las bandas de color -->
                        <tr class="${status.index % 2 == 0 ? '' : 'table-row-odd'}">
                            
                            <!-- Definición de URLs de acción dentro del bucle -->
                            <c:url var="urlEditar" value="/TransaccionServlet">
                                <c:param name="accion" value="editar"/>
                                <c:param name="id" value="${t.id}"/>
                            </c:url>

                            <c:url var="urlEliminar" value="/TransaccionServlet">
                                <c:param name="accion" value="eliminar"/>
                                <c:param name="id" value="${t.id}"/>
                            </c:url>

                            <!-- Celdas de Datos -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${t.id}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${t.fecha}</td>
                            
                            <!-- Columna Tipo con Badge Condicional (Ejemplo) -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-left">
                                <span class="px-3 inline-flex text-xs leading-5 font-semibold rounded-full 
                                    <c:choose>
                                        <c:when test="${t.tipo eq 'COMPRA'}">
                                            bg-indigo-100 text-indigo-800
                                        </c:when>
                                        <c:when test="${t.tipo eq 'ADOPCION'}">
                                            bg-green-100 text-green-800
                                        </c:when>
                                        <c:otherwise>
                                            bg-gray-100 text-gray-800
                                        </c:otherwise>
                                    </c:choose>">
                                    ${t.tipo}
                                </span>
                            </td>
                            
                            <!-- Precio Final -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-right text-gray-700 font-semibold">
                                <i class="fas fa-tag text-xs mr-1 text-gray-400"></i> ${t.precioFinal}
                            </td>

                            <td class="px-6 py-4 whitespace-nowrap text-sm text-center text-purple-600 font-medium">${t.idMascota}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-center text-purple-600 font-medium">${t.idCliente}</td>

                            <!-- Columna Acciones -->
                            <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium space-x-3">
                                <a href="${urlEditar}" class="text-purple-600 hover:text-purple-800 transition duration-150">
                                    <i class="fas fa-edit mr-1"></i> Editar
                                </a>
                                <a href="${urlEliminar}"
                                    onclick="return confirm('¿Seguro que deseas eliminar la transacción ID ${t.id}?');"
                                    class="text-red-600 hover:text-red-800 transition duration-150">
                                    <i class="fas fa-trash-alt mr-1"></i> Eliminar
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <!-- Si la lista está vacía -->
                    <c:if test="${empty listaTransacciones}">
                        <tr>
                            <td colspan="7" class="px-6 py-6 text-center text-gray-500 italic bg-white">
                                <i class="fas fa-info-circle mr-2"></i> No se encontraron transacciones registradas.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>
        
    </div>
</body>
</html>