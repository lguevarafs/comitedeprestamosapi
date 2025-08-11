package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class PersonaRegistroDTO {
    private String nombre;
    private String apellido;
    private String tipodoc;
    private Long tipodocs;
    private String numerodoc;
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

    public String getTipodoc() {
        return tipodoc;
    }

    public void setTipodoc(String tipodoc) {
        this.tipodoc = tipodoc;
    }

    public String getNumerodoc() {
        return numerodoc;
    }

    public void setNumerodoc(String numerodoc) {
        this.numerodoc = numerodoc;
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

    public Long getTipodocs() {
        return tipodocs;
    }

    public void setTipodocs(Long tipodocs) {
        this.tipodocs = tipodocs;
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

    public PersonaRegistroDTO(String nombre, String apellido, String tipodoc, Long tipodocs, String numerodoc, String email, String password, String rol, Long rols) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipodoc = tipodoc;
        this.tipodocs = tipodocs;
        this.numerodoc = numerodoc;
        this.email = email;
        this.password = password;
        this.rol = rol;
        this.rols = rols;
    }

    
    
    public PersonaRegistroDTO(String nombre, String apellido, String tipodoc, Long tipodocs, String numerodoc, String email, String password) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipodoc = tipodoc;
        this.tipodocs = tipodocs;
        this.numerodoc = numerodoc;
        this.email = email;
        this.password = password;
    }
    
    
    

    public PersonaRegistroDTO(String nombre, String apellido, String tipodoc, String numerodoc, String email, String password) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.tipodoc = tipodoc;
        this.numerodoc = numerodoc;
        this.email = email;
        this.password = password;
    }

    public PersonaRegistroDTO() {
        this.nombre = null;
        this.apellido = null;
        this.tipodoc = null;
        this.tipodocs = null;
        this.numerodoc = null;
        this.email = null;
        this.password = null;
        this.rol = null;
        this.rols = null;
    }
    
    
    
}
