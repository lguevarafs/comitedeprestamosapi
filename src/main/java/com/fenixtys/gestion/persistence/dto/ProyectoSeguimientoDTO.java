package com.fenixtys.gestion.persistence.dto;


import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Date;

/**
 *
 * @author luisc
 */
public class ProyectoSeguimientoDTO {
    private Long id;
    private Long idPry;
    private Long idPer;
    private String seRecogeEnPND;
    private Long idEsPertinte;
    private String indicadores;
    private String observaciones;
    private BigDecimal usopresupuestal;
    private Date tiempoProyecto;
    private Boolean seUsaAdiciona;
    private Boolean activo;
    private LocalDateTime fechaCreacion;
    private LocalDateTime fechaModificacion;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getIdPry() {
        return idPry;
    }

    public void setIdPry(Long idPry) {
        this.idPry = idPry;
    }

    public Long getIdPer() {
        return idPer;
    }

    public void setIdPer(Long idPer) {
        this.idPer = idPer;
    }

    public String getSeRecogeEnPND() {
        return seRecogeEnPND;
    }

    public void setSeRecogeEnPND(String seRecogeEnPND) {
        this.seRecogeEnPND = seRecogeEnPND;
    }

    public Long getIdEsPertinte() {
        return idEsPertinte;
    }

    public void setIdEsPertinte(Long idEsPertinte) {
        this.idEsPertinte = idEsPertinte;
    }

    public String getIndicadores() {
        return indicadores;
    }

    public void setIndicadores(String indicadores) {
        this.indicadores = indicadores;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public BigDecimal getUsopresupuestal() {
        return usopresupuestal;
    }

    public void setUsopresupuestal(BigDecimal usopresupuestal) {
        this.usopresupuestal = usopresupuestal;
    }

    public Boolean getSeUsaAdiciona() {
        return seUsaAdiciona;
    }

    public void setSeUsaAdiciona(Boolean seUsaAdiciona) {
        this.seUsaAdiciona = seUsaAdiciona;
    }

    public Boolean getActivo() {
        return activo;
    }

    public void setActivo(Boolean activo) {
        this.activo = activo;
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

    public Date getTiempoProyecto() {
        return tiempoProyecto;
    }

    public void setTiempoProyecto(Date tiempoProyecto) {
        this.tiempoProyecto = tiempoProyecto;
    }

    

    
    

}
