package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class PersonaRegistroDTO {
    private String nombres;
    private String apellidos;
    private Long idtTpoDocumento;
    private Long numeroDocumento;
    private String email;
    private String password;
    private Long rol;

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombre) {
        this.nombres = nombre;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellido(String apellido) {
        this.apellidos = apellido;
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

    public Long getTpoDocumento() {
        return idtTpoDocumento;
    }

    public void setTpoDocumento(Long idtTpoDocumento) {
        this.idtTpoDocumento = idtTpoDocumento;
    }

    public Long getIdtTpoDocumento() {
        return idtTpoDocumento;
    }

    public void setIdtTpoDocumento(Long idtTpoDocumento) {
        this.idtTpoDocumento = idtTpoDocumento;
    }

    public Long getRol() {
        return rol;
    }

    public void setRol(Long rol) {
        this.rol = rol;
    }

    public Long getNumeroDocumento() {
        return numeroDocumento;
    }

    public void setNumeroDocumento(Long numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }
  

    
    
    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, Long idtTpoDocumento, Long numeroDocumento, String email, String password, String rol, Long rols) {
        this.nombres = nombre;
        this.apellidos = apellido;
        this.idtTpoDocumento = idtTpoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
        this.rol = rols;
    }

    
    
    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, Long idtTpoDocumento, Long numeroDocumento, String email, String password) {
        this.nombres = nombre;
        this.apellidos= apellido;        
        this.idtTpoDocumento = idtTpoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
    }
    
    
    

    public PersonaRegistroDTO(String nombre, String apellido, String tipoDocumento, Long numeroDocumento, String email, String password) {
        this.nombres = nombre;
        this.apellidos = apellido;        
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.password = password;
    }

    public PersonaRegistroDTO() {
        this.nombres = null;
        this.apellidos = null;        
        this.idtTpoDocumento = null;
        this.numeroDocumento = null;
        this.email = null;
        this.password = null;
        this.rol = null;
        this.rol = null;
    }
    
    
    @Override
    public String toString() {
        return "PersonaRegistroDTO{" +
                "nombres='" + nombres + '\'' +
                ", apellidos='" + apellidos + '\'' +                
                ", idtTpoDocumento=" + idtTpoDocumento +
                ", numeroDocumento='" + numeroDocumento + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", rol=" + rol +
                '}';
    }
    
    
}
