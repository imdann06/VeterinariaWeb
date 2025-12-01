<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Model.MascotaDTO"%>
<%
    // Recuperamos el objeto mascota enviado desde el Servlet
    MascotaDTO m = (MascotaDTO) request.getAttribute("mascota");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Mascota</title>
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
            @apply w-full p-3 border border-gray-200 rounded-xl focus:ring-sky-500 focus:border-sky-500 transition duration-150 ease-in-out shadow-sm;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #0ea5e9; /* sky-500 */
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.3); /* Sombra sky */
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center p-8">

    <!-- Contenedor Principal / Tarjeta de Edición -->
    <div class="w-full max-w-3xl bg-white shadow-2xl shadow-sky-200/50 rounded-2xl p-10 lg:p-12 space-y-8">

        <!-- Encabezado -->
        <header class="pb-4 border-b border-gray-100 text-center sm:text-left">
            <h1 class="text-3xl font-extrabold text-gray-800 tracking-tight flex items-center justify-center sm:justify-start">
                <i class="fas fa-pen-to-square text-sky-500 mr-3 text-3xl"></i>
                Editar Mascota
            </h1>
            <p class="text-gray-500 mt-2 ml-1">Actualiza la información del expediente clínico.</p>
        </header>

        <!-- Formulario -->
        <!-- Se agrega contextPath para asegurar la ruta correcta -->
        <form action="${pageContext.request.contextPath}/MascotaServlet" method="post" class="space-y-6">
            
            <!-- Inputs Ocultos -->
            <input type="hidden" name="accion" value="actualizar"/>
            <input type="hidden" name="id" value="<%= m.getId() %>"/>

            <!-- Grid de Campos (2 Columnas) -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">

                <!-- Nombre -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-paw mr-2 text-sky-500/80"></i> Nombre
                    </label>
                    <input type="text" name="nombre" value="<%= m.getNombre() %>" required class="form-input"/>
                </div>

                <!-- Especie -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-dna mr-2 text-sky-500/80"></i> Especie
                    </label>
                    <input type="text" name="especie" value="<%= m.getEspecie() %>" required class="form-input"/>
                </div>

                <!-- Raza -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-tag mr-2 text-sky-500/80"></i> Raza
                    </label>
                    <input type="text" name="raza" value="<%= m.getRaza() %>" class="form-input"/>
                </div>

                <!-- Edad -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-birthday-cake mr-2 text-sky-500/80"></i> Edad
                    </label>
                    <input type="number" name="edad" value="<%= m.getEdad() %>" min="0" required class="form-input"/>
                </div>

                <!-- Sexo (Selector con lógica JSP) -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-venus-mars mr-2 text-sky-500/80"></i> Sexo
                    </label>
                    <div class="relative">
                        <select name="sexo" class="form-input appearance-none">
                            <option value="M" <%= (m.getSexo() == 'M') ? "selected" : "" %>>Macho (M)</option>
                            <option value="H" <%= (m.getSexo() == 'H') ? "selected" : "" %>>Hembra (H)</option>
                        </select>
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-4 text-gray-500">
                            <i class="fas fa-chevron-down text-xs"></i>
                        </div>
                    </div>
                </div>

                <!-- Precio -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-dollar-sign mr-2 text-sky-500/80"></i> Precio
                    </label>
                    <input type="number" step="0.01" name="precio" value="<%= m.getPrecio() %>" required class="form-input"/>
                </div>

                <!-- Tipo -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-info-circle mr-2 text-sky-500/80"></i> Tipo
                    </label>
                    <input type="text" name="tipo" value="<%= m.getTipo() %>" required class="form-input"/>
                </div>

                <!-- Estado -->
                <div>
                    <label class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                        <i class="fas fa-heartbeat mr-2 text-sky-500/80"></i> Estado
                    </label>
                    <input type="text" name="estado" value="<%= m.getEstado() %>" required class="form-input"/>
                </div>
            </div>

            <!-- Botones de Acción -->
            <div class="pt-6 flex flex-col sm:flex-row justify-end gap-3 border-t border-gray-100 mt-4">
                
                <!-- Botón Cancelar -->
                <a href="${pageContext.request.contextPath}/MascotaServlet?accion=listar"
                   class="px-6 py-3 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm flex justify-center items-center no-underline">
                    <i class="fas fa-times-circle mr-2"></i>
                    Cancelar
                </a>
                
                <!-- Botón Actualizar -->
                <button type="submit"
                        class="px-6 py-3 text-base font-semibold text-white bg-sky-600 rounded-xl hover:bg-sky-700 transition duration-150 ease-in-out shadow-lg shadow-sky-500/30 flex justify-center items-center">
                    <i class="fas fa-save mr-2"></i>
                    Actualizar Mascota
                </button>
            </div>
        </form>

    </div>
</body>
</html>