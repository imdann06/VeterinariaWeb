<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Consulta de Clientes y Mascotas</title>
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
    </style>
</head>
<body class="min-h-screen p-6 sm:p-8">

    <!-- Contenedor Principal -->
    <div class="max-w-4xl mx-auto space-y-8">

        <!-- Encabezado y Botón Salir -->
        <header class="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-gray-200">
            <h1 class="text-4xl font-extrabold text-gray-800 tracking-tight flex items-center mb-4 sm:mb-0">
                <i class="fas fa-search text-amber-500 mr-3 text-3xl"></i>
                Consulta de Clientes y sus Mascotas
            </h1>

            <!-- Botón salir al menú principal -->
            <button type="button"
                    onclick="window.location.href='${pageContext.request.contextPath}/'"
                    class="px-5 py-2 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex items-center">
                <i class="fas fa-sign-out-alt mr-2"></i>
                Salir
            </button>
        </header>
        
        <!-- Tarjeta de Búsqueda -->
        <div class="bg-white p-6 rounded-2xl shadow-xl shadow-amber-200/50 space-y-4">
            <h2 class="text-xl font-semibold text-gray-800 border-b pb-3 mb-4 flex items-center">
                <i class="fas fa-filter text-amber-500 mr-2"></i>
                Parámetros de Búsqueda
            </h2>

            <!-- Mensajes (Estilizados) -->
            <c:if test="${not empty error}">
                <div class="p-3 bg-red-100 border border-red-400 text-red-700 rounded-lg" role="alert">
                    <i class="fas fa-exclamation-circle mr-2"></i> ${error}
                </div>
            </c:if>

            <c:if test="${not empty mensaje}">
                <div class="p-3 bg-blue-100 border border-blue-400 text-blue-700 rounded-lg" role="alert">
                    <i class="fas fa-info-circle mr-2"></i> ${mensaje}
                </div>
            </c:if>

            <!-- Formulario de búsqueda -->
            <form action="${pageContext.request.contextPath}/ConsultaClienteServlet" method="get" class="space-y-4">
                <input type="hidden" name="accion" value="buscar"/>

                <div class="flex flex-col sm:flex-row sm:items-center space-y-3 sm:space-y-0 sm:space-x-6">
                    
                    <!-- Criterio -->
                    <div class="flex items-center space-x-4">
                        <label class="font-medium text-gray-700">Buscar por:</label>
                        <label class="inline-flex items-center">
                            <input type="radio" name="criterio" value="id" checked
                                   class="form-radio text-amber-600 border-gray-300 focus:ring-amber-500 h-4 w-4"/>
                            <span class="ml-2 text-gray-700">ID</span>
                        </label>
                        <label class="inline-flex items-center">
                            <input type="radio" name="criterio" value="nombre"
                                   class="form-radio text-amber-600 border-gray-300 focus:ring-amber-500 h-4 w-4"/>
                            <span class="ml-2 text-gray-700">Nombre</span>
                        </label>
                    </div>
                    
                    <!-- Valor -->
                    <div class="flex-grow">
                        <label for="valor" class="sr-only">Valor de Búsqueda</label>
                        <input type="text" id="valor" name="valor" required
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-amber-500 focus:border-amber-500"
                               placeholder="Ingrese ID o Nombre..."/>
                    </div>
                    
                    <!-- Botón Consultar -->
                    <button type="submit"
                            class="sm:w-auto px-6 py-2 text-base font-semibold text-white bg-amber-600 rounded-xl hover:bg-amber-700 transition duration-150 ease-in-out shadow-lg shadow-amber-500/30 flex items-center justify-center">
                        <i class="fas fa-search mr-2"></i>
                        Consultar
                    </button>
                </div>
            </form>
        </div>

        <!-- Resultados -->
        <hr class="border-gray-300 my-6"/>

        <div class="space-y-6">

            <!-- Resultado para búsqueda por ID (Cliente Único) -->
            <c:if test="${not empty clienteUnico}">
                <div class="bg-white p-6 rounded-2xl shadow-xl border-t-4 border-amber-500">
                    <h2 class="text-2xl font-bold text-gray-800 mb-4 flex items-center">
                        <i class="fas fa-user-check text-amber-500 mr-2"></i>
                        Cliente Encontrado (ID: ${clienteUnico.id})
                    </h2>

                    <!-- Detalles del Cliente -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-x-6 gap-y-2 text-gray-700 text-sm mb-6 pb-4 border-b border-gray-100">
                        <p><strong><i class="fas fa-id-badge w-4 mr-1 text-gray-500"></i> ID:</strong> <span class="font-semibold">${clienteUnico.id}</span></p>
                        <p><strong><i class="fas fa-user-alt w-4 mr-1 text-gray-500"></i> Nombre:</strong> ${clienteUnico.nombre} ${clienteUnico.apellido}</p>
                        <p><strong><i class="fas fa-phone w-4 mr-1 text-gray-500"></i> Teléfono:</strong> ${clienteUnico.telefono}</p>
                        <p><strong><i class="fas fa-envelope w-4 mr-1 text-gray-500"></i> Email:</strong> ${clienteUnico.email}</p>
                        <p class="md:col-span-2"><strong><i class="fas fa-map-marker-alt w-4 mr-1 text-gray-500"></i> Dirección:</strong> ${clienteUnico.direccion}</p>
                    </div>

                    <!-- Mascotas del Cliente Único -->
                    <h3 class="text-xl font-semibold text-gray-800 mb-3 flex items-center">
                        <i class="fas fa-paw text-amber-500 mr-2"></i>
                        Mascotas Asociadas
                    </h3>
                    
                    <c:choose>
                        <c:when test="${not empty mascotasClienteUnico}">
                            <ul class="space-y-2 text-gray-700">
                                <c:forEach var="m" items="${mascotasClienteUnico}">
                                    <li class="bg-amber-50 p-3 rounded-lg border border-amber-200 flex items-center text-sm">
                                        <i class="fas fa-dog mr-3 text-amber-600"></i>
                                        <span class="font-mono text-xs text-gray-500 mr-2">[ID ${m.id}]</span>
                                        <span class="font-semibold">${m.nombre}</span> - 
                                        ${m.especie} (${m.raza}) - 
                                        <span class="font-medium text-purple-700 ml-1">${m.tipo}</span>
                                        <span class="ml-auto px-2 py-1 text-xs font-medium rounded-full 
                                            <c:choose>
                                                <c:when test="${m.estado eq 'Disponible'}">bg-green-100 text-green-800</c:when>
                                                <c:otherwise>bg-red-100 text-red-800</c:otherwise>
                                            </c:choose>">
                                            ${m.estado}
                                        </span>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:when>
                        <c:otherwise>
                            <p class="text-gray-500 italic p-3 border border-dashed border-gray-300 rounded-lg">
                                <i class="fas fa-exclamation-triangle mr-2"></i> Este cliente no tiene mascotas asociadas registradas.
                            </p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

            <!-- Resultado para búsqueda por NOMBRE (Varios Clientes) -->
            <c:if test="${not empty listaClientes}">
                <h2 class="text-2xl font-bold text-gray-800 mb-4 flex items-center">
                    <i class="fas fa-list-alt text-amber-500 mr-2"></i>
                    Resultados de la Búsqueda por Nombre
                </h2>

                <div class="space-y-6">
                    <c:forEach var="cli" items="${listaClientes}" varStatus="loop">
                        
                        <!-- Tarjeta de Cliente -->
                        <div class="bg-white p-6 rounded-2xl shadow-lg border-l-4 border-amber-400">
                            <h3 class="text-xl font-semibold text-gray-800 mb-3 border-b pb-2">
                                Cliente #${loop.index + 1}: ${cli.nombre} ${cli.apellido}
                                <span class="font-mono text-sm text-gray-500 ml-2">(ID: ${cli.id})</span>
                            </h3>

                            <!-- Detalles del Cliente -->
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-x-6 gap-y-1 text-gray-600 text-sm mb-4">
                                <p><strong><i class="fas fa-phone w-4 mr-1 text-gray-500"></i> Teléfono:</strong> ${cli.telefono}</p>
                                <p><strong><i class="fas fa-envelope w-4 mr-1 text-gray-500"></i> Email:</strong> ${cli.email}</p>
                                <p class="md:col-span-2"><strong><i class="fas fa-map-marker-alt w-4 mr-1 text-gray-500"></i> Dirección:</strong> ${cli.direccion}</p>
                            </div>

                            <!-- Mascotas del Cliente (dentro del loop) -->
                            <h4 class="text-lg font-medium text-gray-800 mt-4 mb-2 flex items-center">
                                <i class="fas fa-cat text-amber-500 mr-2"></i>
                                Mascotas de este cliente
                            </h4>
                            
                            <c:set var="listaMascotasCliente" value="${mascotasPorCliente[cli.id]}"/>

                            <c:choose>
                                <c:when test="${not empty listaMascotasCliente}">
                                    <ul class="space-y-2 text-gray-700">
                                        <c:forEach var="m" items="${listaMascotasCliente}">
                                            <li class="bg-amber-50 p-3 rounded-lg border border-amber-200 flex items-center text-sm">
                                                <i class="fas fa-dog mr-3 text-amber-600"></i>
                                                <span class="font-mono text-xs text-gray-500 mr-2">[ID ${m.id}]</span>
                                                <span class="font-semibold">${m.nombre}</span> - 
                                                ${m.especie} (${m.raza}) - 
                                                <span class="font-medium text-purple-700 ml-1">${m.tipo}</span>
                                                <span class="ml-auto px-2 py-1 text-xs font-medium rounded-full 
                                                    <c:choose>
                                                        <c:when test="${m.estado eq 'Disponible'}">bg-green-100 text-green-800</c:when>
                                                        <c:otherwise>bg-red-100 text-red-800</c:otherwise>
                                                    </c:choose>">
                                                    ${m.estado}
                                                </span>
                                            </li>
                                        </c:forEach>
                                    </ul>
                                </c:when>
                                <c:otherwise>
                                    <p class="text-gray-500 italic text-sm p-3 border border-dashed border-gray-300 rounded-lg">
                                        <i class="fas fa-exclamation-triangle mr-2"></i> Este cliente no tiene mascotas asociadas.
                                    </p>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:forEach>
                </div>
            </c:if>

        </div>

    </div>
</body>
</html>