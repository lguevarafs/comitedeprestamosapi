package com.fenixtys.gestion.persistence.dto;

import java.math.BigDecimal;
import java.util.Date;


/**
 *
 * @author luisc
 */
public class ProyectoDTO {
 
    private Long id;
    private Long padreId;
    private String nombres;
    private Long idEntidadCompetenteGeneral;// Dominio idEentidadCompetenteGeneral
    private Long idResponsableSeguimiento;   // Dominio
    private Long idCiudad;       // idDIVIPOLA
    private String ejeTema;
    private String entidadCompetenteDetallado;
    private Long idCoordinacion;    // Dominio
    private BigDecimal valorPresupuestal;
    private Date fecha;
    private Date fechaCrea;
    private Boolean activo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getPadreId() {
        return padreId;
    }

    public void setPadreId(Long padreId) {
        this.padreId = padreId;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public Long getIdEntidadCompetenteGeneral() {
        return idEntidadCompetenteGeneral;
    }

    public void setIdEntidadCompetenteGeneral(Long idEntidadCompetenteGeneral) {
        this.idEntidadCompetenteGeneral = idEntidadCompetenteGeneral;
    }

    public Long getIdResponsableSeguimiento() {
        return idResponsableSeguimiento;
    }

    public void setIdResponsableSeguimiento(Long idResponsableSeguimiento) {
        this.idResponsableSeguimiento = idResponsableSeguimiento;
    }

    public Long getIdCiudad() {
        return idCiudad;
    }

    public void setIdCiudad(Long idCiudad) {
        this.idCiudad = idCiudad;
    }

    public String getEjeTema() {
        return ejeTema;
    }

    public void setEjeTema(String ejeTema) {
        this.ejeTema = ejeTema;
    }

    public String getEntidadCompetenteDetallado() {
        return entidadCompetenteDetallado;
    }

    public void setEntidadCompetenteDetallado(String entidadCompetenteDetallado) {
        this.entidadCompetenteDetallado = entidadCompetenteDetallado;
    }

    public Long getIdCoordinacion() {
        return idCoordinacion;
    }

    public void setIdCoordinacion(Long idCoordinacion) {
        this.idCoordinacion = idCoordinacion;
    }

    public BigDecimal getValorPresupuestal() {
        return valorPresupuestal;
    }

    public void setValorPresupuestal(BigDecimal valorPresupuestal) {
        this.valorPresupuestal = valorPresupuestal;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public Boolean getActivo() {
        return activo;
    }

    public void setActivo(Boolean activo) {
        this.activo = activo;
    }

    public Date getFechaCrea() {
        return fechaCrea;
    }

    public void setFechaCrea(Date fechaCrea) {
        this.fechaCrea = fechaCrea;
    }

    
    public ProyectoDTO(Long id, Long padreId, String nombres,
                   Long idEntidadCompetenteGeneral, Long idResponsableSeguimiento, Long idCiudad,
                   String ejeTema, String entidadCompetenteDetallado, Long idCoordinacion,
                   BigDecimal valorPresupuestal, java.time.LocalDateTime fechaLdt, Boolean activo) {
    this(id, padreId, nombres, idEntidadCompetenteGeneral, idResponsableSeguimiento, idCiudad,
         ejeTema, entidadCompetenteDetallado, idCoordinacion, valorPresupuestal,
         fechaLdt == null ? null : java.util.Date.from(fechaLdt
             .atZone(java.time.ZoneId.systemDefault()).toInstant()),
         activo);
    }
    
    
    public ProyectoDTO(Long id, Long padreId, String nombres, Long idEntidadCompetenteGeneral, Long idResponsableSeguimiento, Long idCiudad, String ejeTema, String entidadCompetenteDetallado, Long idCoordinacion, BigDecimal valorPresupuestal, Date fecha, Date fechaCrea, Boolean activo) {
        this.id = id;
        this.padreId = padreId;
        this.nombres = nombres;
        this.idEntidadCompetenteGeneral = idEntidadCompetenteGeneral;
        this.idResponsableSeguimiento = idResponsableSeguimiento;
        this.idCiudad = idCiudad;
        this.ejeTema = ejeTema;
        this.entidadCompetenteDetallado = entidadCompetenteDetallado;
        this.idCoordinacion = idCoordinacion;
        this.valorPresupuestal = valorPresupuestal;
        this.fecha = fecha;
        this.fechaCrea = fechaCrea;
        this.activo = activo;
    }
    
    
    

    public ProyectoDTO(Long id, Long padreId, String nombres, Long idEntidadCompetenteGeneral, Long idResponsableSeguimiento, Long idCiudad, String ejeTema, String entidadCompetenteDetallado, Long idCoordinacion, BigDecimal valorPresupuestal, Date fecha, Boolean activo) {
        this.id = id;
        this.padreId = padreId;
        this.nombres = nombres;
        this.idEntidadCompetenteGeneral = idEntidadCompetenteGeneral;
        this.idResponsableSeguimiento = idResponsableSeguimiento;
        this.idCiudad = idCiudad;
        this.ejeTema = ejeTema;
        this.entidadCompetenteDetallado = entidadCompetenteDetallado;
        this.idCoordinacion = idCoordinacion;
        this.valorPresupuestal = valorPresupuestal;
        this.fecha = fecha;
        this.activo = activo;
    }
    
    public ProyectoDTO() {
        this.id = null;
        this.padreId = null;
        this.nombres = null;
        this.idEntidadCompetenteGeneral = null;
        this.idResponsableSeguimiento = null;
        this.idCiudad = null;
        this.ejeTema = null;
        this.entidadCompetenteDetallado = null;
        this.idCoordinacion = null;
        this.valorPresupuestal = null;
        this.fecha = null;
        this.activo = null;
    }    
        
    
}
