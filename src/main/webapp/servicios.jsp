<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Servicios</title>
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
                <li><a class="active" href="servicios.jsp">Servicios</a></li>
                <li><a href="contactos.jsp">Contactos</a></li>
                <li><a href="login.jsp">Mi Cuenta</a></li>
            </ul>
        </nav>
        
        <div class="container-formulario" style="max-width: 1000px; margin: 0 auto;">
            <section class="caja-formulario">
                <h2 class="texto-centrado">Nuestros Servicios Legales</h2>
                <p class="texto-centrado">Asistencia profesional personalizada complementaria a nuestro catálogo de documentos digitales.</p>
                
                <div class="contenedor-servicios">
                    
                    <div class="tarjeta-servicio">
                        <div class="icono-servicio">⚖️</div>
                        <h3>Revisión de Contratos</h3>
                        <p>¿Compraste una plantilla pero tienes dudas particulares? Nuestros abogados asociados revisan tu documento editado para garantizar que cumpla con la normativa local vigente.</p>
                        <span class="precio-servicio">$40.00 / por revisión</span>
                    </div>

                    <div class="tarjeta-servicio">
                        <div class="icono-servicio">💼</div>
                        <h3>Asesoría Comercial S.A.S.</h3>
                        <p>Acompañamiento especializado paso a paso para emprendedores durante la constitución, registro e inscripción definitiva de Sociedades de Acciones Simplificadas.</p>
                        <span class="precio-servicio">$120.00 / gestión</span>
                    </div>

                    <div class="tarjeta-servicio">
                        <div class="icono-servicio">📝</div>
                        <h3>Redacción a la Medida</h3>
                        <p>Si tu caso requiere cláusulas muy específicas y ninguna plantilla estándar se adapta, diseñamos un contrato único e idóneo desde cero basado en tus necesidades exactas.</p>
                        <span class="precio-servicio">$85.00 / documento</span>
                    </div>

                    <div class="tarjeta-servicio">
                        <div class="icono-servicio">🤝</div>
                        <h3>Mediación Familiar</h3>
                        <p>Orientación jurídica y asistencia profesional estructurada para la resolución voluntaria de actas de pensión alimenticia y regímenes de visitas familiares.</p>
                        <span class="precio-servicio">Cotización Previa</span>
                    </div>

                </div>

                <div class="contenedor-volver" style="margin-top: 30px;">
                    <a href="contactos.jsp" class="btn-primario" style="text-decoration: none; display: inline-block; text-align: center;">Solicitar Información</a>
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