package com.productos.seguridad;

import java.sql.PreparedStatement;

import com.productos.datos.Conexion;

public class Usuario {
    private String nombre;
    private String cedula;
    private String correo;
    private String clave;
    private int estadoCivil;
    private int perfil;
    
    // Getters y Setters
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }
    
    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }
    
    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }
    
    public int getEstadoCivil() { return estadoCivil; }
    public void setEstadoCivil(int estadoCivil) { this.estadoCivil = estadoCivil; }
    
    public int getPerfil() { return perfil; }
    public void setPerfil(int perfil) { this.perfil = perfil; }
    
    // Constructor
    public Usuario(String nombre, String cedula, String correo, String clave, int estadoCivil, int perfil) {
        this.nombre = nombre;
        this.cedula = cedula;
        this.correo = correo;
        this.clave = clave;
        this.estadoCivil = estadoCivil;
        this.perfil = perfil;
    }

    /**
     * Método para insertar el cliente directamente en la base de datos.
     */
    public String insertarCliente() {
        String result = "";
        Conexion con = new Conexion();
        PreparedStatement pr = null;
        
        // SQL limpio apuntando a las columnas de tb_usuario
        String sql = "INSERT INTO public.tb_usuario (id_per, id_est, nombre_us, cedula_us, correo_us, clave_us) VALUES (?, ?, ?, ?, ?, ?)";
        
        try {
            if (con.getConexion() == null) {
                return "Error: No se pudo conectar a PostgreSQL. Verifica tu contraseña.";
            }
            
            pr = con.getConexion().prepareStatement(sql);
            
            // Pasamos los parámetros en orden estricto del 1 al 6
            pr.setInt(1, this.getPerfil());      // Perfil (ej: 2 para Cliente)
            pr.setInt(2, this.getEstadoCivil()); // ID del Estado Civil (1, 2 o 3)
            pr.setString(3, this.getNombre());
            pr.setString(4, this.getCedula());
            pr.setString(5, this.getCorreo());
            pr.setString(6, this.getClave());
            
            if (pr.executeUpdate() == 1) {
                result = "Inserción correcta.";
            } else {
                result = "Error en la inserción.";
            }
        } catch (Exception ex) {
            result = "Error SQL: " + ex.getMessage();
        } finally {
            try {
                if (pr != null) pr.close();
                if (con.getConexion() != null) con.getConexion().close();
            } catch(Exception ex) {
                System.out.println("Error al cerrar recursos: " + ex.getMessage());
            }
        }
        return result;
    }
}