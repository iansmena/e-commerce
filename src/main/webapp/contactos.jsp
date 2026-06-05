<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Contactos</title>
    <link rel="icon" type="image/png" href="imagenes/lexmarket.png">
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>

    <main>
    
        <header>
            <img src="imagenes/lexmarket.png" alt="Logo LexMarket" width="80">
            <h1>LexMarket</h1>
        </header>
        
        <nav class="barra-navegacion">
            <ul>
                <li><a href="index.jsp">Inicio</a></li>
                <li><a href="productos.jsp">Productos</a></li>
                <li><a href="servicios.jsp">Servicios</a></li>
                <li><a class="active" href="contactos.jsp">Contactos</a></li>
                <li><a href="login.jsp">Mi Cuenta</a></li>
            </ul>
        </nav>
        
        <div class="container-formulario" style="max-width: 1000px; margin: 0 auto;">
            <section class="caja-formulario">
                <h2>Ponte en Contacto con Nosotros</h2>
                <p class="texto-centrado">¿Tienes dudas sobre nuestras plantillas legales o necesitas asistencia personalizada? Escríbenos.</p>
                
                <div class="bloque-contacto-intermedio">
                    <!-- Información de Canales de Atención -->
                    <div class="info-canales">
                        <h3>Atención al Cliente</h3>
                        <p><strong>📍 Dirección:</strong> Av. Amazonas y Patria, Edificio LexMarket, Piso 4. Quito, Ecuador</p>
                        <p><strong>📧 Correo:</strong> soporte@lexmarket.com</p>
                        <p><strong>⏰ Horario:</strong> Lunes a Viernes de 08:30 a 17:30</p>
                    </div>

                    <!-- Formulario Interactivo -->
                    <form id="formContacto" onsubmit="procesarContacto(event)">
                        <div class="grupo-campo">
                            <label for="nombreContacto">Nombre Completo:</label>
                            <input type="text" id="nombreContacto" required placeholder="Ej. Juan Pérez">
                        </div>
                        
                        <div class="grupo-campo">
                            <label for="correoContacto">Correo Electrónico:</label>
                            <input type="email" id="correoContacto" required placeholder="juan.perez@example.com">
                        </div>

                        <div class="grupo-campo">
                            <label for="asuntoContacto">Asunto:</label>
                            <select id="asuntoContacto" required>
                                <option value="" disabled selected>Selecciona una opción</option>
                                <option value="soporte">Soporte con un documento descargado</option>
                                <option value="cotizacion">Cotización de Servicio Personalizado</option>
                                <option value="duda">Dudas sobre Facturación o Pagos</option>
                            </select>
                        </div>
                        
                        <div class="grupo-campo">
                            <label for="mensajeContacto">Mensaje / Requerimiento:</label>
                            <textarea id="mensajeContacto" rows="5" required placeholder="Escribe detalladamente tu consulta legal aquí..."></textarea>
                        </div>
                        
                        <button type="submit" class="btn-primario">Enviar Mensaje</button>
                    </form>
                </div>
            </section>
        </div>

        <footer> 
            <p>© 2026 Marketplace Legal</p> 
            <div class="redes-sociales">
                <a href="https://www.facebook.com/IANSMM.2002" target="_blank"><img src="iconos/facebook2.png" alt="Facebook" width="20"></a> 
                <a href="https://www.instagram.com/ians.exe/" target="_blank"><img src="iconos/instagram2.png" alt="Instagram" width="20"></a> 
                <a href="https://www.tiktok.com/@ians.exe?lang=es-419" target="_blank"><img src="iconos/tiktok2.png" alt="TikTok" width="20"></a> 
            </div>
            <p class="fecha-actualizacion">Última actualización: Mayo 2026</p>
        </footer> 
        
    </main>

    <!-- Script de validación e interacción dinámica interactiva sin BBDD -->
    <script>
        function procesarContacto(event) {
            event.preventDefault(); // Evita que la página se recargue rompiendo el flujo
            
            const nombre = document.getElementById('nombreContacto').value;
            const correo = document.getElementById('correoContacto').value;
            
            alert("¡Estimado(a) " + nombre + "!\n\nSu mensaje ha sido enviado con éxito a nuestro equipo legal. Nos comunicaremos a su correo (" + correo + ") en un plazo máximo de 24 horas hábiles.");
            
            // Resetea el formulario una vez procesado
            document.getElementById('formContacto').reset();
        }
    </script>

</body>
</html>