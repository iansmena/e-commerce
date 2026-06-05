<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.productos.seguridad.Usuario" %>

<%
    // DATOS DEL FORMULARIO
    String cedula = request.getParameter("cedula");
    String nombre = request.getParameter("nombre");
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");
    String zonaResidencia = request.getParameter("zonaResidencia");
    String fechaNacimiento = request.getParameter("fechaNacimiento");
    
    // 1 para Natural, 2 para Jurídica
    String idEstadoCivilStr = request.getParameter("estadoCivil");
    int idEstadoCivil = (idEstadoCivilStr != null) ? Integer.parseInt(idEstadoCivilStr) : 1;
    
    // El perfil para un cliente 2
    int idPerfil = 2; 

    // Clase Usuario
    Usuario nuevoUsuario = new Usuario(nombre, cedula, correo, clave, idEstadoCivil, idPerfil);
    
    // INSERT INTO
    String mensajeBaseDatos = nuevoUsuario.insertarCliente();

    // LÓGICA DE CÉDULA
    String provinciaNombre = "Provincia No Identificada / Cédula Incorrecta";
    if (cedula != null && cedula.length() == 10) {
        try {
            int digitoProvincia = Integer.parseInt(cedula.substring(0, 2));
            
            switch(digitoProvincia) {
                case 1:  provinciaNombre = "Azuay"; break;
                case 2:  provinciaNombre = "Bolívar"; break;
                case 3:  provinciaNombre = "Cañar"; break;
                case 4:  provinciaNombre = "Carchi"; break;
                case 5:  provinciaNombre = "Cotopaxi"; break;
                case 6:  provinciaNombre = "Chimborazo"; break;
                case 7:  provinciaNombre = "El Oro"; break;
                case 8:  provinciaNombre = "Esmeraldas"; break;
                case 9:  provinciaNombre = "Guayas"; break;
                case 10: provinciaNombre = "Imbabura"; break;
                case 11: provinciaNombre = "Loja"; break;
                case 12: provinciaNombre = "Los Ríos"; break;
                case 13: provinciaNombre = "Manabí"; break;
                case 14: provinciaNombre = "Morona Santiago"; break;
                case 15: provinciaNombre = "Napo"; break;
                case 16: provinciaNombre = "Pastaza"; break;
                case 17: provinciaNombre = "Pichincha"; break;
                case 18: provinciaNombre = "Tungurahua"; break;
                case 19: provinciaNombre = "Zamora Chinchipe"; break;
                case 20: provinciaNombre = "Galápagos"; break;
                case 21: provinciaNombre = "Sucumbíos"; break;
                case 22: provinciaNombre = "Orellana"; break;
                case 23: provinciaNombre = "Santo Domingo de los Tsáchilas"; break;
                case 24: provinciaNombre = "Santa Elena"; break;
                case 30: provinciaNombre = "Ecuatorianos en el Exterior"; break;
                default: provinciaNombre = "Código de Provincia Inválido"; break;
            }
        } catch(NumberFormatException e) {
            provinciaNombre = "Error al procesar el formato de la cédula";
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Confirmación de Registro</title>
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
                <li><a href="cuenta.jsp" class="active">Mi Cuenta</a></li>
            </ul>
        </nav>

        <div class="container-reporte">
            <section class="caja-reporte">
                <h2>Estado del Registro</h2>
                
                <% if(mensajeBaseDatos.contains("correcta")) { %>
                    <div class="alerta-exito">
                        <p><strong>¡Éxito!</strong> <%= mensajeBaseDatos %></p>
                    </div>
                <% } else { %>
                    <div class="alerta-error">
                        <p><strong>Atención:</strong> <%= mensajeBaseDatos %></p>
                    </div>
                <% } %>
                
                <p class="subtitulo-reporte">Resumen de la información procesada:</p>
                
                <table class="tabla-datos">
                    <thead>
                        <tr>
                            <th>Campo Legal</th>
                            <th>Información Registrada</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Cédula de Identidad:</strong></td>
                            <td><%= cedula %> (Provincia: <strong><%= provinciaNombre %></strong>)</td>
                        </tr>
                        <tr>
                            <td><strong>Nombre Completo:</strong></td>
                            <td><%= nombre %></td>
                        </tr>
                        <tr>
                            <td><strong>Correo Electrónico:</strong></td>
                            <td><%= correo %></td>
                        </tr>
                        <tr>
                            <td><strong>Fecha de Nacimiento:</strong></td>
                            <td><%= fechaNacimiento %></td>
                        </tr>
                        <tr>
                            <td><strong>Tipo de Contribuyente:</strong></td>
                            <td>
                                <%-- Traducimos el ID de la base de datos a texto comprensible para el cliente --%>
                                <%= (idEstadoCivil == 1) ? "Persona Natural" : "Persona Jurídica / Empresa" %>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Zona de Residencia:</strong></td>
                            <td><%= zonaResidencia %></td>
                        </tr>
                    </tbody>
                </table>
                
                <div class="contenedor-volver">
                    <a href="index.jsp" class="btn-primario enlace-boton">Ir a Comprar</a>
                </div>
            </section>
        </div>

        <footer> 
            <p>© 2026 Marketplace Legal</p> 
            <p class="fecha-actualizacion">Última actualización: Mayo 2026</p>
        </footer> 
    </main>

</body>
</html>