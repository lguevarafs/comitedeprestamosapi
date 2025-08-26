package com.fenixtys.gestion.persistence.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 *
 * @author luisc
 */
public class ReporteDTO {
    private ProyectoDTO  proyecto;
    private List<ProyectoSeguimientoDTO> seguimintos;
    private List<FileResponseDTO>  fileResponse;
    
    private BigDecimal valorPresupuestal;
    private BigDecimal valorEjecutado;
    
    private LocalDateTime fechaIniciProyecto; 
    private LocalDateTime fechaFinProyecto; 
    

    public ProyectoDTO getProyecto() {
        return proyecto;
    }

    public void setProyecto(ProyectoDTO proyecto) {
        this.proyecto = proyecto;
    }

    public List<ProyectoSeguimientoDTO> getSeguimintos() {
        return seguimintos;
    }

    public void setSeguimintos(List<ProyectoSeguimientoDTO> seguimintos) {
        this.seguimintos = seguimintos;
    }

    public List<FileResponseDTO> getFileResponse() {
        return fileResponse;
    }

    public void setFileResponse(List<FileResponseDTO> fileResponse) {
        this.fileResponse = fileResponse;
    }

    public LocalDateTime getFechaIniciProyecto() {
        return fechaIniciProyecto;
    }

    public void setFechaIniciProyecto(LocalDateTime fechaIniciProyecto) {
        this.fechaIniciProyecto = fechaIniciProyecto;
    }

    public LocalDateTime getFechaFinProyecto() {
        return fechaFinProyecto;
    }

    public void setFechaFinProyecto(LocalDateTime fechaFinProyecto) {
        this.fechaFinProyecto = fechaFinProyecto;
    }

    public BigDecimal getValorPresupuestal() {
        return valorPresupuestal;
    }

    public void setValorPresupuestal(BigDecimal valorPresupuestal) {
        this.valorPresupuestal = valorPresupuestal;
    }

    public BigDecimal getValorEjecutado() {
        return valorEjecutado;
    }

    public void setValorEjecutado(BigDecimal valorEjecutado) {
        this.valorEjecutado = valorEjecutado;
    }

    public ReporteDTO(ProyectoDTO proyecto, List<ProyectoSeguimientoDTO> seguimintos, List<FileResponseDTO> fileResponse, BigDecimal valorPresupuestal, BigDecimal valorEjecutado, LocalDateTime fechaIniciProyecto, LocalDateTime fechaFinProyecto) {
        this.proyecto = proyecto;
        this.seguimintos = seguimintos;
        this.fileResponse = fileResponse;
        this.valorPresupuestal = valorPresupuestal;
        this.valorEjecutado = valorEjecutado;
        this.fechaIniciProyecto = fechaIniciProyecto;
        this.fechaFinProyecto = fechaFinProyecto;
    } 

    
    
    public ReporteDTO(ProyectoDTO proyecto, List<ProyectoSeguimientoDTO> seguimintos, List<FileResponseDTO> fileResponse) {
        this.proyecto = proyecto;
        this.seguimintos = seguimintos;
        this.fileResponse = fileResponse;
    }

    public ReporteDTO() {
        this.proyecto = null;
        this.seguimintos = null;
        this.fileResponse = null;
        this.valorPresupuestal = null;
        this.valorEjecutado = null;
        this.fechaIniciProyecto = null;
        this.fechaFinProyecto = null;
    }
    
}
