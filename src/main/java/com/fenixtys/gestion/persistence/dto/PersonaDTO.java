/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.dto;

import java.time.LocalDateTime;

/**
 *
 * @author luisc
 */
public class PersonaDTO {
    private Long id;
    private String nombres;
    private String apellidos;
    private String foto;
    private Long idtTpoDocumento;
    private String tipoDocumento;
    private Long numeroDocumento;
    private String email;
    private LocalDateTime fechaCreacion;
    private LocalDateTime fechaModificacion;
    private Boolean activo;

    public PersonaDTO(Long id, String nombres, String apellidos, String foto, Long idtTpoDocumento, String tipoDocumento, Long numeroDocumento, String email, LocalDateTime fechaCreacion, LocalDateTime fechaModificacion, Boolean activo) {
        this.id = id;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.foto = foto;
        this.idtTpoDocumento = idtTpoDocumento;
        this.tipoDocumento = tipoDocumento;
        this.numeroDocumento = numeroDocumento;
        this.email = email;
        this.fechaCreacion = fechaCreacion;
        this.fechaModificacion = fechaModificacion;
        this.activo = activo;
    }
    
    
    public PersonaDTO() {
        this.id = null;
        this.nombres = null;
        this.apellidos = null;
        this.foto = null;
        this.idtTpoDocumento = null;
        this.tipoDocumento = null;
        this.numeroDocumento = null;
        this.email = null;
        this.fechaCreacion = null;
        this.fechaModificacion = null;
        this.activo = null;    }
    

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

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }

    public Long getIdtTpoDocumento() {
        return idtTpoDocumento;
    }

    public void setIdtTpoDocumento(Long idtTpoDocumento) {
        this.idtTpoDocumento = idtTpoDocumento;
    }

    public String getTipoDocumento() {
        return tipoDocumento;
    }

    public void setTipoDocumento(String tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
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

    public LocalDateTime getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDateTime fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public LocalDateTime getFechaModificacion() {
        return fechaModificacion;
    }

    public void setFechaModificacion(LocalDateTime fechaModificacion) {
        this.fechaModificacion = fechaModificacion;
    }

    public Boolean getActivo() {
        return activo;
    }

    public void setActivo(Boolean activo) {
        this.activo = activo;
    }

    
    
}
