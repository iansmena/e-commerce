<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Iniciar Sesión</title>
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
                <li><a href="contactos.jsp">Contactos</a></li>
                <li><a href="login.jsp" class="active">Mi Cuenta</a></li>
            </ul>
        </nav>

        <div class="container-formulario">
            <section class="caja-formulario">
                <h2>Iniciar Sesión</h2>
                
                <form action="nuevoCliente.jsp" method="POST">
                    
                    <div class="grupo-campo">
                        <label for="txtCorreo">Correo Electrónico:</label>
                        <input type="email" id="txtCorreo" name="correoUsuario" placeholder="usuario@ejemplo.com" required>
                    </div>
                    
                    <div class="grupo-campo">
                        <label for="txtClave">Contraseña:</label>
                        <input type="password" id="txtClave" name="claveUsuario" required>
                    </div>
                    
                    <div class="grupo-botones">
                        <button type="submit" class="btn-primario">Login</button>
                        <button type="reset" class="btn-secundario">Limpiar</button>
                    </div>
                    
                </form>
                
                <div class="enlace-registro">
                    <p>¿Aún no tienes cuenta?</p>
                    <a href="registro.jsp">Registrar Nuevo Usuario</a>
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

</body>
</html>