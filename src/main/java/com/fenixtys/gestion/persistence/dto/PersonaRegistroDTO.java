package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class PersonaRegistroDTO {
    private String nombre;
    private String apellido;
    private String tipoDocumento;
    private Long idtTpoDocumento;
    private String numeroDocumento;
    private String email;
    private String password;
    private String rol;
    private Long rols;

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getTpoDocumento() {
        return tipoDocumento;
    }

    public void setTpoDocumento(String tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
    }

    public String getNumeroDocumento() {
        return numeroDocumento;
    }

    public void setNumeroDocumento(String numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Long getTpoDocumentos() {
        return idtTpoDocumento;
    }

    public void setTpoDocumentos(Long idtTpoDocumento) {
        this.idtTpoDocumento = idtTpoDocumento;
    }

    public String getRol() {
        return rol;
    }

    public void setRol(String rol) {
        this.rol = rol;
    }

    public Long getRols() {
        return rols;
    }

    public void setRols(Long rols) {
        this.rols = rols;
    }

    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, Long idtTpoDocumento, String numeroDocumento, String email, String password, String rol, Long rols) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipoDocumento = tipoDocumento;
        this.idtTpoDocumento = idtTpoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
        this.rol = rol;
        this.rols = rols;
    }

    
    
    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, Long idtTpoDocumento, String numeroDocumento, String email, String password) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipoDocumento = tipoDocumento;
        this.idtTpoDocumento = idtTpoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
    }
    
    
    

    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, String numeroDocumento, String email, String password) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipoDocumento = tipoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
    }

    public PersonaRegistroDTO() {
        this.nombre = null;
        this.apellido = null;
        this.tipoDocumento = null;
        this.idtTpoDocumento = null;
        this.numeroDocumento = null;
        this.email = null;
        this.password = null;
        this.rol = null;
        this.rols = null;
    }
    
    
    @Override
    public String toString() {
        return "PersonaRegistroDTO{" +
                "nombre='" + nombre + '\'' +
                ", apellido='" + apellido + '\'' +
                ", tipoDocumento='" + tipoDocumento + '\'' +
                ", idtTpoDocumento=" + idtTpoDocumento +
                ", numeroDocumento='" + numeroDocumento + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", rol='" + rol + '\'' +
                ", rols=" + rols +
                '}';
    }
    
    
}
