<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menú Principal - Veterinaria</title>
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
<body class="min-h-screen flex items-center justify-center p-8">

    <!-- Definición de URLs (Mantenemos la lógica JSTL del original) -->
    <c:url var="urlMascotas" value="/MascotaServlet">
        <c:param name="accion" value="listar"/>
    </c:url>

    <c:url var="urlClientes" value="/ClienteServlet">
        <c:param name="accion" value="listar"/>
    </c:url>

    <c:url var="urlTransacciones" value="/TransaccionServlet">
        <c:param name="accion" value="listar"/>
    </c:url>

    <c:url var="urlConsulta" value="/ConsultaClienteServlet">
        <!-- sin acción: el servlet mostrará solo el formulario -->
    </c:url>
    
    <!-- Contenedor Principal del Menú -->
    <div class="w-full max-w-lg bg-white shadow-2xl shadow-sky-200/50 rounded-2xl p-8 lg:p-10 space-y-8">
        
        <!-- Encabezado del Menú -->
        <header class="text-center border-b pb-4 border-gray-100">
            <i class="fas fa-heartbeat text-5xl text-red-500 mb-3"></i>
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight">
                Veterinaria - Menú Principal
            </h1>
            <p class="text-gray-500 text-sm mt-1">Selecciona una opción para comenzar.</p>
        </header>

        <!-- Lista de Opciones (Transformada en una cuadrícula de botones/tarjetas) -->
        <div class="grid grid-cols-1 gap-4">
            
            <!-- Opción 1: Ver Mascotas -->
            <a href="${urlMascotas}"
               class="flex items-center p-4 bg-sky-50 hover:bg-sky-100 border border-sky-200 rounded-xl transition duration-150 ease-in-out shadow-sm hover:shadow-md">
                <i class="fas fa-paw text-2xl text-sky-600 mr-4"></i>
                <div>
                    <span class="font-semibold text-gray-800 text-lg">1. Ver mascotas</span>
                    <p class="text-sm text-gray-500">Gestión de todos los pacientes animales.</p>
                </div>
            </a>

            <!-- Opción 2: Ver Clientes -->
            <a href="${urlClientes}"
               class="flex items-center p-4 bg-teal-50 hover:bg-teal-100 border border-teal-200 rounded-xl transition duration-150 ease-in-out shadow-sm hover:shadow-md">
                <i class="fas fa-user-friends text-2xl text-teal-600 mr-4"></i>
                <div>
                    <span class="font-semibold text-gray-800 text-lg">2. Ver clientes</span>
                    <p class="text-sm text-gray-500">Administración de la información de los dueños.</p>
                </div>
            </a>

            <!-- Opción 3: Ver Transferencias (o Servicios) -->
            <a href="${urlTransacciones}"
               class="flex items-center p-4 bg-purple-50 hover:bg-purple-100 border border-purple-200 rounded-xl transition duration-150 ease-in-out shadow-sm hover:shadow-md">
                <i class="fas fa-exchange-alt text-2xl text-purple-600 mr-4"></i>
                <div>
                    <span class="font-semibold text-gray-800 text-lg">3. Ver transferencias</span>
                    <p class="text-sm text-gray-500">Revisar el registro de transacciones o servicios.</p>
                </div>
            </a>

            <!-- Opción 4: Consulta Clientes y sus Mascotas -->
            <a href="${urlConsulta}"
               class="flex items-center p-4 bg-yellow-50 hover:bg-yellow-100 border border-yellow-200 rounded-xl transition duration-150 ease-in-out shadow-sm hover:shadow-md">
                <i class="fas fa-search text-2xl text-yellow-600 mr-4"></i>
                <div>
                    <span class="font-semibold text-gray-800 text-lg">4. Consulta clientes y sus mascotas</span>
                    <p class="text-sm text-gray-500">Buscar clientes y ver sus mascotas asociadas.</p>
                </div>
            </a>

        </div>

    </div>

</body>
</html>