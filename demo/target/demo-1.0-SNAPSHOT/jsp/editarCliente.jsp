<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Model.Cliente"%>
<%
    // Recuperamos el objeto cliente enviado desde el Servlet
    Cliente c = (Cliente) request.getAttribute("cliente");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Cliente</title>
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
        input:focus {
            border-color: #14b8a6; /* teal-500 */
            box-shadow: 0 0 0 3px rgba(20, 184, 166, 0.4); /* Sombra teal */
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center p-4">

    <!-- Contenedor Principal / Tarjeta de Edición -->
    <div class="w-full max-w-lg bg-white shadow-2xl shadow-teal-200/50 rounded-2xl p-8 space-y-6">
        
        <!-- Encabezado del Formulario -->
        <header class="text-center border-b pb-4 border-gray-100">
            <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-teal-50 mb-3">
                <i class="fas fa-user-edit text-3xl text-teal-600"></i>
            </div>
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight">
                Editar Cliente
            </h1>
            <p class="text-gray-500 text-sm mt-1">Modifica los datos del cliente seleccionado.</p>
        </header>

        <!-- Formulario -->
        <form action="${pageContext.request.contextPath}/ClienteServlet" method="post" class="space-y-5">
            
            <!-- Inputs Ocultos Requeridos -->
            <input type="hidden" name="accion" value="actualizar"/>
            <input type="hidden" name="id" value="<%= c.getId() %>"/>

            <!-- Grid para Nombre y Apellido -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <!-- Campo Nombre -->
                <div class="space-y-1">
                    <label for="nombre" class="block text-sm font-medium text-gray-700">Nombre <span class="text-red-500">*</span></label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                            <i class="fas fa-user"></i>
                        </div>
                        <input type="text" id="nombre" name="nombre" value="<%= c.getNombre() %>" required 
                               class="pl-10 mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none transition duration-150"/>
                    </div>
                </div>

                <!-- Campo Apellido -->
                <div class="space-y-1">
                    <label for="apellido" class="block text-sm font-medium text-gray-700">Apellido <span class="text-red-500">*</span></label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                            <i class="fas fa-user"></i>
                        </div>
                        <input type="text" id="apellido" name="apellido" value="<%= c.getApellido() %>" required
                               class="pl-10 mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none transition duration-150"/>
                    </div>
                </div>
            </div>

            <!-- Campo Teléfono -->
            <div class="space-y-1">
                <label for="telefono" class="block text-sm font-medium text-gray-700">Teléfono</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                        <i class="fas fa-phone"></i>
                    </div>
                    <input type="text" id="telefono" name="telefono" value="<%= c.getTelefono() %>"
                           class="pl-10 mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none transition duration-150"/>
                </div>
            </div>

            <!-- Campo Email -->
            <div class="space-y-1">
                <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <input type="email" id="email" name="email" value="<%= c.getEmail() %>"
                           class="pl-10 mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none transition duration-150"/>
                </div>
            </div>

            <!-- Campo Dirección -->
            <div class="space-y-1">
                <label for="direccion" class="block text-sm font-medium text-gray-700">Dirección</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <input type="text" id="direccion" name="direccion" value="<%= c.getDireccion() %>"
                           class="pl-10 mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none transition duration-150"/>
                </div>
            </div>
            
            <!-- Botones de Acción -->
            <div class="pt-6 flex justify-end space-x-3 border-t border-gray-100 mt-4">
                <!-- Botón Cancelar -->
                <a href="${pageContext.request.contextPath}/ClienteServlet?accion=listar"
                   class="px-5 py-2 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex items-center no-underline">
                    <i class="fas fa-times-circle mr-2"></i>
                    Cancelar
                </a>
                
                <!-- Botón Actualizar -->
                <button type="submit"
                        class="px-5 py-2 text-base font-semibold text-white bg-teal-600 rounded-xl hover:bg-teal-700 transition duration-150 ease-in-out shadow-lg shadow-teal-500/30 flex items-center">
                    <i class="fas fa-sync-alt mr-2"></i>
                    Actualizar
                </button>
            </div>
        </form>

    </div>
</body>
</html>