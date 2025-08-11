/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.dto;

import com.fenixtys.gestion.persistence.entity.PersonaEntity;

/**
 *
 * @author luisc
 */
public class SeguridadPersonaDTO {
    
    private Long id;
    private String nombres;
    private String apellidos;
    private Long numeroDocumento;
    private String email;
    private PersonaEntity persona;
    private String password;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public Long getNumeroDocumento() {
        return numeroDocumento;
    }

    public void setNumeroDocumento(Long numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public PersonaEntity getPersona() {
        return persona;
    }

    public void setPersona(PersonaEntity persona) {        
        this.persona = persona;
        this.id = this.persona.getId();
        this.email = this.persona.getEmail();
        this.nombres = this.persona.getNombres();
        this.apellidos = this.persona.getApellidos();                
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public SeguridadPersonaDTO(Long id, String nombres, String apellidos, Long numeroDocumento, String email, PersonaEntity persona, String password) {
        this.id = id;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.persona = persona;
        this.password = password;
    }
    
    public SeguridadPersonaDTO() {
        this.id = null;
        this.nombres = null;
        this.apellidos = null;
        this.numeroDocumento = null;
        this.email = null;
        this.persona = null;
        this.password = null;
    }

    
}
