/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class UploadDTO {
    private String FileNAme;
    private String Texto;    
    private String IdProyecto;
    private String mensaje;
    private Boolean estado;

    public String getFileNAme() {
        return FileNAme;
    }

    public void setFileNAme(String FileNAme) {
        this.FileNAme = FileNAme;
    }

    public String getTexto() {
        return Texto;
    }

    public void setTexto(String Texto) {
        this.Texto = Texto;
    }

    public String getIdProyecto() {
        return IdProyecto;
    }

    public void setIdProyecto(String IdProyecto) {
        this.IdProyecto = IdProyecto;
    }

    public String getMensaje() {
        return mensaje;
    }

    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }

    public Boolean getEstado() {
        return estado;
    }

    public void setEstado(Boolean estado) {
        this.estado = estado;
    }

    public UploadDTO(String FileNAme, String Texto, String IdProyecto, String mensaje, Boolean estado) {
        this.FileNAme = FileNAme;
        this.Texto = Texto;
        this.IdProyecto = IdProyecto;
        this.mensaje = mensaje;
        this.estado = estado;
    }
    
    

    public UploadDTO(String FileNAme, String Texto, String IdProyecto) {
        this.FileNAme = FileNAme;
        this.Texto = Texto;
        this.IdProyecto = IdProyecto;
    }
    
    public UploadDTO() {
        this.FileNAme = null;
        this.Texto = null;
        this.IdProyecto = null;
        this.mensaje = null;
        this.estado = null;
    }
    
    
}
