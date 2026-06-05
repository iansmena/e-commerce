<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Registro de Usuario</title>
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
            <section class="caja-formulario caja-registro">
                <h2>Registro de Nuevo Usuario</h2>
                
                <form id="formRegistro" action="nuevoCliente.jsp" method="POST">
                    
                    <div class="grupo-campo">
                        <label for="txtCedula">Cédula de Identidad *</label>
                        <input type="text" id="txtCedula" name="cedula" maxlength="10" pattern="[0-9]{10}" placeholder="Ej: 1712345678" required>
                    </div>

                    <div class="grupo-campo">
                        <label for="txtNombre">Nombre Completo *</label>
                        <input type="text" id="txtNombre" name="nombre" placeholder="Juan Pérez" required>
                    </div>

                    <div class="grupo-campo">
                        <label for="txtEmail">Correo Electrónico *</label>
                        <input type="email" id="txtEmail" name="correo" placeholder="juan.perez@email.com" required>
                    </div>

                    <div class="grupo-campo">
                        <label for="txtClave">Contraseña *</label>
                        <input type="password" id="txtClave" name="clave" placeholder="Cree una contraseña segura" required>
                    </div>

                    <div class="grupo-campo">
                        <label for="txtFechaNacimiento">Fecha de Nacimiento *</label>
                        <input type="date" id="txtFechaNacimiento" name="fechaNacimiento" required>
                    </div>

                    <div class="grupo-campo">
                        <label for="cmbTipo">Tipo de Contribuyente *</label>
                        <select id="cmbTipo" name="estadoCivil" required>
                            <option value="">-- Seleccione una opción --</option>
                            <option value="1">Persona Natural</option>
                            <option value="2">Persona Jurídica / Empresa</option>
                        </select>
                    </div>

                    <div class="grupo-radio-completo">
                        <label class="titulo-radio">Zona de Residencia *</label>
                        <div class="opciones-radio">
                            <div class="item-radio">
                                <input type="radio" id="radNorte" name="zonaResidencia" value="Norte" required>
                                <label for="radNorte">Norte</label>
                            </div>
                            <div class="item-radio">
                                <input type="radio" id="radCentro" name="zonaResidencia" value="Centro">
                                <label for="radCentro">Centro</label>
                            </div>
                            <div class="item-radio">
                                <input type="radio" id="radSur" name="zonaResidencia" value="Sur">
                                <label for="radSur">Sur</label>
                            </div>
                        </div>
                    </div>

                    <div class="grupo-campo">
                        <label for="fileFoto">Foto de Perfil (Para credencial legal)</label>
                        <input type="file" id="fileFoto" name="fotoPerfil" accept="image/*">
                    </div>

                    <div class="grupo-checkbox">
                        <input type="checkbox" id="chkTerminos" name="terminos" required>
                        <label for="chkTerminos">Acepto las políticas de privacidad y uso de firmas digitales.</label>
                    </div>
                    
                    <div class="grupo-botones">
                        <button type="submit" class="btn-primario">Registrarse</button>
                        <button type="reset" class="btn-secundario">Limpiar Campos</button>
                    </div>
                </form>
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
    
    <script>
	    document.getElementById('formRegistro').addEventListener('submit', function(event) {
	        // --- 1. VALIDACIÓN DE LA CÉDULA ---
	        const cedula = document.getElementById('txtCedula').value.trim();
	        const dosPrimerosDigitos = parseInt(cedula.substring(0, 2), 10);
	        const esProvinciaValida = (dosPrimerosDigitos >= 1 && dosPrimerosDigitos <= 24) || dosPrimerosDigitos === 30;
	        
	        if (!esProvinciaValida) {
	            event.preventDefault(); 
	            alert('Error: Los dos primeros dígitos de la cédula (' + cedula.substring(0, 2) + ') no pertenecen a ninguna provincia válida de Ecuador.');
	            document.getElementById('txtCedula').focus();
	            return; // Detiene la ejecución para no evaluar la fecha si la cédula ya está mal
	        }
	
	        // --- 2. VALIDACIÓN DE MAYORÍA DE EDAD (18 AÑOS) ---
	        const fechaNacimientoInput = document.getElementById('txtFechaNacimiento').value;
	        
	        if (fechaNacimientoInput) {
	            // Convertimos la fecha ingresada a un objeto Date de JavaScript
	            const fechaNacimiento = new Date(fechaNacimientoInput);
	            const hoy = new Date();
	            
	            // Calculamos la edad preliminar restando los años
	            let edad = hoy.getFullYear() - fechaNacimiento.getFullYear();
	            
	            // Ajustamos la edad exacta dependiendo del mes y el día actual
	            const diferenciaMeses = hoy.getMonth() - fechaNacimiento.getMonth();
	            const diferenciaDias = hoy.getDate() - fechaNacimiento.getDate();
	            
	            // Si el mes actual es menor al de nacimiento, o si es el mismo mes pero el día actual es menor,
	            // significa que el usuario aún no ha cumplido años este año.
	            if (diferenciaMeses < 0 || (diferenciaMeses === 0 && diferenciaDias < 0)) {
	                edad--;
	            }
	            
	            // Evaluamos si es menor de 18 años
	            if (edad < 18) {
	                event.preventDefault(); // Bloquea el envío del formulario
	                alert('Error: Debes ser mayor de 18 años para registrarte en LexMarket. Tu edad actual es: ' + edad + ' años.');
	                document.getElementById('txtFechaNacimiento').focus();
	                return;
	            }
	        }
	    });
	</script>
</body>
</html>






