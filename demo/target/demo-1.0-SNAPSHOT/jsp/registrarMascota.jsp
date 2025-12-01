<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Mascota</title>
    <!-- Carga de Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Carga de Font Awesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        /* Configuración de la fuente Inter (recomendada para un look moderno) */
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap');
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8fafc; /* Fondo gris muy suave */
        }
        /* Estilo base para todos los inputs y selects */
        .form-input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #e5e7eb;
            border-radius: 0.75rem;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
            transition: all 150ms ease-in-out;
        }
        .form-input:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center p-8">

    <!-- Contenedor Principal (Desktop Layout) -->
    <!-- Atención: He mantenido el Expression Language (${pageContext.request.contextPath}) en action y onclick,
         pero solo funcionará cuando se ejecute dentro de un contenedor de servlets (como JSP). -->
    <div class="w-full max-w-3xl bg-white shadow-2xl shadow-gray-200/50 rounded-2xl p-10 lg:p-12 space-y-8">

        <!-- Encabezado -->
        <header class="pb-4 border-b border-gray-100">
            <h1 class="text-4xl font-extrabold text-gray-800 tracking-tight flex items-center">
                <i class="fas fa-paw text-sky-500 mr-3 text-3xl"></i>
                Registrar Mascota
            </h1>
            <p class="text-gray-500 mt-1">Ingresa los datos para crear un nuevo registro de mascota.</p>
        </header>

        <!-- Formulario Adaptado al Backend JSP/Servlet -->
        <form action="${pageContext.request.contextPath}/MascotaServlet" method="post" class="space-y-8">

            <!-- MUY IMPORTANTE: esto le dice al servlet que haga INSERTAR -->
            <input type="hidden" name="accion" value="insertar"/>

            <!-- Sección de Información de la Mascota -->
            <div class="space-y-6">
                
                <!-- Campos en 2 Columnas para Desktop -->
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">

                    <!-- Nombre (name="nombre") -->
                    <div>
                        <label for="nombre" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-paw mr-2 text-sky-500/80"></i> Nombre
                        </label>
                        <input type="text" id="nombre" name="nombre" placeholder="Ej: Max" required class="form-input">
                    </div>

                    <!-- Especie (name="especie") - Cambiado a input de texto -->
                    <div>
                        <label for="especie" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-tag mr-2 text-sky-500/80"></i> Especie
                        </label>
                        <input type="text" id="especie" name="especie" placeholder="Ej: Perro" required class="form-input">
                    </div>
                    
                    <!-- Raza (name="raza") -->
                    <div>
                        <label for="raza" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-dna mr-2 text-sky-500/80"></i> Raza
                        </label>
                        <input type="text" id="raza" name="raza" placeholder="Ej: Labrador Retriever" class="form-input">
                    </div>

                    <!-- Edad (name="edad") -->
                    <div>
                        <label for="edad" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-birthday-cake mr-2 text-sky-500/80"></i> Edad (Años)
                        </label>
                        <input type="number" id="edad" name="edad" placeholder="0" min="0" required class="form-input">
                    </div>

                    <!-- Sexo (name="sexo") -->
                    <div>
                        <label for="sexo" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-venus-mars mr-2 text-sky-500/80"></i> Sexo
                        </label>
                        <select id="sexo" name="sexo" required class="form-input">
                            <option value="">Seleccionar</option>
                            <option value="M">Macho (M)</option>
                            <option value="H">Hembra (H)</option>
                        </select>
                    </div>

                    <!-- Precio (name="precio") -->
                    <div>
                        <label for="precio" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-dollar-sign mr-2 text-sky-500/80"></i> Precio
                        </label>
                        <input type="number" id="precio" name="precio" step="0.01" placeholder="0.00" required class="form-input">
                    </div>
                </div>
            </div>
            
            <!-- Sección de Datos Adicionales (Tipo y Estado) -->
            <div class="space-y-6">
                <h2 class="text-xl font-semibold text-gray-700 border-b pb-2">Datos Adicionales</h2>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <!-- Tipo (name="tipo") -->
                    <div>
                        <label for="tipo" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-th-large mr-2 text-sky-500/80"></i> Tipo
                        </label>
                        <input type="text" id="tipo" name="tipo" placeholder="Ej: Mamífero" required class="form-input">
                    </div>

                    <!-- Estado (name="estado") -->
                    <div>
                        <label for="estado" class="block text-sm font-medium text-gray-600 mb-2 flex items-center">
                            <i class="fas fa-heartbeat mr-2 text-sky-500/80"></i> Estado
                        </label>
                        <input type="text" id="estado" name="estado" placeholder="Ej: Activo" required class="form-input">
                    </div>
                </div>
            </div>

            <!-- Controles / Botones -->
            <div class="flex flex-col sm:flex-row justify-end pt-4 space-y-4 sm:space-y-0 sm:space-x-4 border-t border-gray-100">
                
                <!-- Botón Secundario (Cancelar) - Implementa la redirección onclick del JSP -->
                <button type="button" 
                        onclick="window.location.href='${pageContext.request.contextPath}/MascotaServlet?accion=listar'"
                        class="px-6 py-3 text-base font-semibold text-gray-600 bg-gray-200 rounded-xl hover:bg-gray-300 transition duration-150 ease-in-out shadow-sm">
                    <i class="fas fa-times-circle mr-2"></i>
                    Cancelar
                </button>
                
                <!-- Botón Primario (Guardar) - type="submit" para enviar al Servlet -->
                <button type="submit" class="px-6 py-3 text-base font-semibold text-white bg-sky-600 rounded-xl hover:bg-sky-700 transition duration-150 ease-in-out shadow-lg shadow-sky-500/30">
                    <i class="fas fa-save mr-2"></i>
                    Guardar
                </button>
            </div>
        </form>

    </div>
</body>
</html>
