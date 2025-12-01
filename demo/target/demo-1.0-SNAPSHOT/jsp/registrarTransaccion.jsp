<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Transacción</title>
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
        /* Estilos personalizados para inputs */
        .form-input {
            @apply mt-1 block w-full px-4 py-3 border border-gray-300 rounded-xl shadow-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition duration-150 ease-in-out;
        }
        .form-label {
            @apply block text-sm font-medium text-gray-700 mb-1;
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center p-6">

    <!-- Contenedor Principal / Tarjeta -->
    <div class="w-full max-w-2xl bg-white shadow-2xl shadow-purple-200/50 rounded-2xl p-8 lg:p-10 space-y-8">
        
        <!-- Encabezado -->
        <header class="text-center border-b border-gray-100 pb-6">
            <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-purple-100 mb-4">
                <i class="fas fa-cash-register text-3xl text-purple-600"></i>
            </div>
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight">
                Nueva Transacción
            </h1>
            <p class="text-gray-500 text-sm mt-2">Registra una compra o adopción en el sistema.</p>
        </header>

        <!-- Formulario JSP -->
        <form action="${pageContext.request.contextPath}/TransaccionServlet" method="post" class="space-y-6">
            
            <input type="hidden" name="accion" value="insertar"/>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                
                <!-- Campo: Tipo de Transacción -->
                <div>
                    <label class="form-label flex items-center">
                        <i class="fas fa-filter text-purple-500 mr-2"></i> Tipo
                    </label>
                    <div class="relative">
                        <select name="tipo" required class="form-input appearance-none">
                            <option value="">-- Seleccione Tipo --</option>
                            <option value="COMPRA">COMPRA</option>
                            <option value="ADOPCION">ADOPCIÓN</option>
                        </select>
                        <!-- Icono de flecha para el select -->
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-4 text-gray-500">
                            <i class="fas fa-chevron-down text-xs"></i>
                        </div>
                    </div>
                </div>

                <!-- Campo: Precio Final -->
                <div>
                    <label class="form-label flex items-center">
                        <i class="fas fa-tag text-purple-500 mr-2"></i> Precio Final
                    </label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <span class="text-gray-500 sm:text-sm">$</span>
                        </div>
                        <input type="number" step="0.01" name="precio_final" required 
                               class="form-input pl-7" 
                               placeholder="0.00"/>
                    </div>
                </div>

                <!-- Campo: Mascota (Selector con JSTL) -->
                <div class="md:col-span-2">
                    <label class="form-label flex items-center">
                        <i class="fas fa-paw text-purple-500 mr-2"></i> Mascota Asociada
                    </label>
                    <div class="relative">
                        <select name="id_mascota" required class="form-input appearance-none">
                            <option value="">-- Seleccione Mascota --</option>
                            <!-- Iteración JSTL para llenar las opciones -->
                            <c:forEach var="m" items="${listaMascotas}">
                                <option value="${m.id}">
                                    ID: ${m.id} - ${m.nombre} (${m.especie} - ${m.raza})
                                </option>
                            </c:forEach>
                        </select>
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-4 text-gray-500">
                            <i class="fas fa-chevron-down text-xs"></i>
                        </div>
                    </div>
                    <p class="text-xs text-gray-400 mt-1 ml-1">Selecciona la mascota involucrada en la transacción.</p>
                </div>

                <!-- Campo: ID Cliente -->
                <div class="md:col-span-2">
                    <label class="form-label flex items-center">
                        <i class="fas fa-user text-purple-500 mr-2"></i> ID del Cliente
                    </label>
                    <input type="number" name="id_cliente" required 
                           class="form-input" 
                           placeholder="Ingrese el ID numérico del cliente"/>
                </div>

            </div>

            <!-- Botones de Acción -->
            <div class="pt-6 flex flex-col sm:flex-row justify-end gap-3 border-t border-gray-100 mt-6">
                
                <!-- Botón Cancelar -->
                <button type="button"
                        onclick="window.location.href='${pageContext.request.contextPath}/TransaccionServlet?accion=listar'"
                        class="px-6 py-3 text-base font-semibold text-gray-600 bg-gray-100 rounded-xl hover:bg-gray-200 transition duration-150 ease-in-out shadow-sm flex justify-center items-center">
                    <i class="fas fa-times mr-2"></i>
                    Cancelar
                </button>
                
                <!-- Botón Guardar -->
                <button type="submit"
                        class="px-6 py-3 text-base font-semibold text-white bg-purple-600 rounded-xl hover:bg-purple-700 transition duration-150 ease-in-out shadow-lg shadow-purple-500/30 flex justify-center items-center">
                    <i class="fas fa-check mr-2"></i>
                    Guardar Transacción
                </button>
            </div>

        </form>

    </div>
</body>
</html>