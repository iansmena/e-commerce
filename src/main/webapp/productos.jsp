<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LexMarket - Productos</title>
    <link rel="icon" type="image/png" href="imagenes/lexmarket.png">
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.2.0/model-viewer.min.js"></script>
    <main>
    
        <header>
            <img src="imagenes/lexmarket.png" alt="Logo LexMarket" width="80">
            <h1>LexMarket</h1>
        </header>
        
        <nav class="barra-navegacion">
            <ul>
                <li><a href="index.jsp">Inicio</a></li>
                <li><a class="active" href="productos.jsp">Productos</a></li>
                <li><a href="servicios.jsp">Servicios</a></li>
                <li><a href="contactos.jsp">Contactos</a></li>
                <li><a href="login.jsp">Mi Cuenta</a></li>
            </ul>
        </nav>
        
        <div class="container">
            <section class="seccion-catalogo">
                <h2>Catálogo de Documentos Legales</h2>
                
                <div class="cuadricula-productos">

                    <!-- Producto 1 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc1.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Contrato de Arrendamiento de Local Comercial</h4>
                            <p class="categoria-etiqueta cat-comercial">Comerciales</p>
                            <p class="precio-texto">$45.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 2 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc1.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Contrato de Confidencialidad de Información (NDA)</h4>
                            <p class="categoria-etiqueta cat-comercial">Comerciales</p>
                            <p class="precio-texto">$25.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 3 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc1.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Minuta de Constitución de Compañía S.A.S.</h4>
                            <p class="categoria-etiqueta cat-comercial">Comerciales</p>
                            <p class="precio-texto">$120.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 4 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc2.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Contrato de Prestación de Servicios Profesionales</h4>
                            <p class="categoria-etiqueta cat-laboral">Laborales</p>
                            <p class="precio-texto">$35.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 5 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc2.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Contrato de Trabajo por Obra o Servicio Determinado</h4>
                            <p class="categoria-etiqueta cat-laboral">Laborales</p>
                            <p class="precio-texto">$40.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 6 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc3.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Contrato de Compraventa de Vehículo Usado</h4>
                            <p class="categoria-etiqueta cat-civil">Civiles</p>
                            <p class="precio-texto">$30.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 7 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc3.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Poder General Escrito para Trámites Legales</h4>
                            <p class="categoria-etiqueta cat-civil">Civiles</p>
                            <p class="precio-texto">$50.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 8 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc3.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Plantilla de Declaración Juramentada de Ingresos</h4>
                            <p class="categoria-etiqueta cat-civil">Civiles</p>
                            <p class="precio-texto">$15.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 9 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc4.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Acta de Acuerdo Voluntario de Pensión Alimenticia</h4>
                            <p class="categoria-etiqueta cat-familiar">Familiares</p>
                            <p class="precio-texto">$60.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                    <!-- Producto 10 -->
                    <div class="tarjeta-producto">
                        <div class="visor-3d-contenedor">
                            <model-viewer 
                                alt="Documento 3D de LexMarket"
                                src="3d/doc4.glb"
                                shadow-intensity="1"
                                camera-controls 
                                auto-rotate
                                touch-action="pan-y">
                            </model-viewer>
                        </div>
                        <div class="info-producto">
                            <h4>Convenio de Regulación de Régimen de Visitas Familiares</h4>
                            <p class="categoria-etiqueta cat-familiar">Familiares</p>
                            <p class="precio-texto">$55.00</p>
                            <button class="btn-agregar">Añadir al Carrito</button>
                        </div>
                    </div>

                </div>
            </section>

            <aside class="barra-carrito">
                <h3>Carrito de Compras</h3>
                
                <div class="contenedor-items-carrito">
                    <p class="carrito-vacio-texto">Tu carrito está vacío.</p>
                    <p class="subtexto-carrito">Selecciona tus contratos digitales para proteger tus acuerdos legales.</p>
                </div>
                
                <div class="resumen-carrito">
                    <div class="fila-resumen">
                        <span>Total (0 items):</span>
                        <strong class="total-precio">$0.00</strong>
                    </div>
                    <button class="btn-pagar" disabled>Procesar Pago</button>
                </div>
            </aside>
            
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