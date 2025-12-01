<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Cliente</title>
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

    <!-- Contenedor Principal / Tarjeta de Formulario -->
    <div class="w-full max-w-lg bg-white shadow-2xl shadow-teal-200/50 rounded-2xl p-8 space-y-6">
        
        <!-- Encabezado del Formulario -->
        <header class="text-center border-b pb-4 border-gray-100">
            <i class="fas fa-user-plus text-5xl text-teal-600 mb-3"></i>
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight">
                Registrar Cliente
            </h1>
            <p class="text-gray-500 text-sm mt-1">Completa los datos del nuevo propietario.</p>
        </header>

        <!-- Formulario -->
        <form action="${pageContext.request.contextPath}/ClienteServlet" method="post" class="space-y-4">
            
            <input type="hidden" name="accion" value="insertar"/>

            <!-- Campo Nombre -->
            <div class="space-y-1">
                <label for="nombre" class="block text-sm font-medium text-gray-700">Nombre <span class="text-red-500">*</span></label>
                <input type="text" id="nombre" name="nombre" required 
                       class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-teal-500 focus:border-teal-500"
                       placeholder="Ej. Juan Andrés"/>
            </div>

            <!-- Campo Apellido -->
            <div class="space-y-1">
                <label for="apellido" class="block text-sm font-medium text-gray-700">Apellido <span class="text-red-500">*</span></label>
                <input type="text" id="apellido" name="apellido" required
                       class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-teal-500 focus:border-teal-500"
                       placeholder="Ej. Pérez Gómez"/>
            </div>

            <!-- Campo Teléfono -->
            <div class="space-y-1">
                <label for="telefono" class="block text-sm font-medium text-gray-700">Teléfono</label>
                <input type="text" id="telefono" name="telefono"
                       class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-teal-500 focus:border-teal-500"
                       placeholder="Ej. +57 300 123 4567"/>
            </div>

            <!-- Campo Email -->
            <div class="space-y-1">
                <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
                <input type="email" id="email" name="email"
                       class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-teal-500 focus:border-teal-500"
                       placeholder="Ej. correo@ejemplo.com"/>
            </div>

            <!-- Campo Dirección -->
            <div class="space-y-1">
                <label for="direccion" class="block text-sm font-medium text-gray-700">Dirección</label>
                <input type="text" id="direccion" name="direccion"
                       class="mt-1 block w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-teal-500 focus:border-teal-500"
                       placeholder="Ej. Calle 10 # 5-20, Medellín"/>
            </div>
            
            <div class="pt-4 flex justify-end space-x-3">
                <!-- Botón Cancelar (Secundario) -->
                <button type="button"
                        onclick="window.location.href='${pageContext.request.contextPath}/ClienteServlet?accion=listar'"
                        class="px-5 py-2 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex items-center">
                    <i class="fas fa-times-circle mr-2"></i>
                    Cancelar
                </button>
                
                <!-- Botón Guardar (Primario) -->
                <button type="submit"
                        class="px-5 py-2 text-base font-semibold text-white bg-teal-600 rounded-xl hover:bg-teal-700 transition duration-150 ease-in-out shadow-lg shadow-teal-500/30 flex items-center">
                    <i class="fas fa-save mr-2"></i>
                    Guardar
                </button>
            </div>
        </form>

    </div>
</body>
</html>