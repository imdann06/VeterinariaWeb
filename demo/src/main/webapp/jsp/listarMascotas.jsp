<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listado de Mascotas</title>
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
    <c:url var="urlNuevo" value="/MascotaServlet">
        <c:param name="accion" value="nuevo"/>
    </c:url>

    <!-- Contenedor Principal -->
    <div class="max-w-7xl mx-auto space-y-8">

        <!-- Encabezado y Acciones Principales -->
        <header class="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-gray-200">
            <h1 class="text-4xl font-extrabold text-gray-800 tracking-tight flex items-center mb-4 sm:mb-0">
                <i class="fas fa-list-alt text-sky-500 mr-3 text-3xl"></i>
                Listado de Mascotas
            </h1>

            <div class="flex space-x-4">
                <!-- Botón 'Registrar nueva mascota' (Primario) -->
                <a href="${urlNuevo}"
                   class="px-5 py-2 text-base font-semibold text-white bg-sky-600 rounded-xl hover:bg-sky-700 transition duration-150 ease-in-out shadow-lg shadow-sky-500/30 flex items-center">
                    <i class="fas fa-plus mr-2"></i>
                    Registrar nueva mascota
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
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Especie</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Raza</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider">Edad</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider">Sexo</th>
                        <th class="px-6 py-3 text-right text-xs font-bold text-gray-600 uppercase tracking-wider">Precio</th>
                        <th class="px-6 py-3 text-left text-xs font-bold text-gray-600 uppercase tracking-wider">Tipo</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider">Estado</th>
                        <th class="px-6 py-3 text-center text-xs font-bold text-gray-600 uppercase tracking-wider rounded-tr-2xl">Acciones</th>
                    </tr>
                </thead>
                
                <!-- Cuerpo de la Tabla con JSTL -->
                <tbody class="divide-y divide-gray-100">
                    <c:forEach var="m" items="${listaMascotas}" varStatus="status">
                        
                        <!-- Aplica la clase 'table-row-odd' a las filas impares para las bandas de color -->
                        <tr class="${status.index % 2 == 0 ? '' : 'table-row-odd'}">
                            
                            <!-- Definición de URLs de acción dentro del bucle -->
                            <c:url var="urlEditar" value="/MascotaServlet">
                                <c:param name="accion" value="editar"/>
                                <c:param name="id" value="${m.id}"/>
                            </c:url>

                            <c:url var="urlEliminar" value="/MascotaServlet">
                                <c:param name="accion" value="eliminar"/>
                                <c:param name="id" value="${m.id}"/>
                            </c:url>

                            <!-- Celdas de Datos -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${m.id}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${m.nombre}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${m.especie}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${m.raza}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-center text-gray-700">${m.edad}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-center text-gray-700">${m.sexo}</td>
                            <!-- Formateo básico de precio (ejemplo, se recomienda JSTL fmt para real) -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-right text-gray-700">
                                <i class="fas fa-dollar-sign text-xs mr-1 text-gray-400"></i> ${m.precio}
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${m.tipo}</td>
                            
                            <!-- Columna Estado con Badge (Etiqueta de color) -->
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-center">
                                <span class="px-3 inline-flex text-xs leading-5 font-semibold rounded-full 
                                    <c:choose>
                                        <c:when test="${m.estado eq 'Disponible' || m.estado eq 'Activo'}">
                                            bg-green-100 text-green-800
                                        </c:when>
                                        <c:otherwise>
                                            bg-red-100 text-red-800
                                        </c:otherwise>
                                    </c:choose>">
                                    ${m.estado}
                                </span>
                            </td>

                            <!-- Columna Acciones -->
                            <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium space-x-3">
                                <a href="${urlEditar}" class="text-sky-600 hover:text-sky-800 transition duration-150">
                                    <i class="fas fa-edit mr-1"></i> Editar
                                </a>
                                <a href="${urlEliminar}"
                                    onclick="return confirm('¿Seguro que deseas eliminar a ${m.nombre}?');"
                                    class="text-red-600 hover:text-red-800 transition duration-150">
                                    <i class="fas fa-trash-alt mr-1"></i> Eliminar
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <!-- Si la lista está vacía -->
                    <c:if test="${empty listaMascotas}">
                        <tr>
                            <td colspan="10" class="px-6 py-6 text-center text-gray-500 italic bg-white">
                                <i class="fas fa-info-circle mr-2"></i> No se encontraron mascotas registradas.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>
        
    </div>
</body>
</html>