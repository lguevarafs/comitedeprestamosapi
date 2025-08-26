package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import lombok.Data;

@Data
@Entity
@Table(name = "proyectoseguimineto")
@SequenceGenerator(
    name = "seq_proyectoseguimineto",
    sequenceName = "seq_proyectoseguimineto",
    allocationSize = 1
)
public class ProyectoSeguimientoEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "seq_proyectoseguimineto")
    @Column(name = "prs_id")
    private Long id;

    @Column(name = "prs_pry_id", nullable = false)
    private Long idPry;

    @Column(name = "prs_per_id", nullable = false)
    private Long idPer;

    // Si conservas el id simple, pon la relación como solo-lectura del mismo campo
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prs_pry_id", nullable = false, insertable = false, updatable = false)
    private ProyectoEntity proyecto;

    // DDL: prs_recogePND varchar(2500)
    @Column(name = "prs_recogePND", length = 2500)
    private String seRecogeEnPND;

    // DDL: prs_espertinte bigint
    @Column(name = "prs_espertinte")
    private Long idEsPertinte;

    // DDL: prs_indicadores varchar(2500)
    @Column(name = "prs_indicadores", length = 2500)
    private String indicadores;

    // DDL: prs_estadoobservaciones varchar(2500)
    @Column(name = "prs_estadoobservaciones", length = 2500)
    private String observaciones;

    // DDL: prs_usopresupuestal numeric(19,2) default 0
    @Column(name = "prs_usopresupuestal", precision = 19, scale = 2)
    private BigDecimal usopresupuestal;
   
    
    // DDL: prs_crea timestamp not null
    @Column(name = "prs_tiempoproyecto", nullable = false)
    private LocalDateTime tiempoProyecto;

    // DDL: prs_usoadicion boolean default true
    @Column(name = "prs_usoadicion")
    private Boolean seUsaAdiciona;

    // DDL: prp_activo boolean default true
    @Column(name = "prp_activo")
    private Boolean activo;

    // DDL: prs_crea timestamp not null
    @Column(name = "prs_crea", nullable = false)
    private LocalDateTime fechaCreacion;

    // DDL: prs_modifica timestamp not null
    @Column(name = "prs_modifica", nullable = false)
    private LocalDateTime fechaModificacion;

    public Long getId() {
        return id;
    }

    public LocalDateTime getTiempoProyecto() {
        return tiempoProyecto;
    }

    public void setTiempoProyecto(LocalDateTime tiempoProyecto) {
        this.tiempoProyecto = tiempoProyecto;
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

    public ProyectoEntity getProyecto() {
        return proyecto;
    }

    public void setProyecto(ProyectoEntity proyecto) {
        this.proyecto = proyecto;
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
        if(this.tiempoProyecto==null )
            this.tiempoProyecto=fechaCreacion;
        this.fechaCreacion = fechaCreacion;
    }

    public LocalDateTime getFechaModificacion() {
        return fechaModificacion;
    }

    public void setFechaModificacion(LocalDateTime fechaModificacion) {
        this.fechaModificacion = fechaModificacion;
    }
    
    
    

    /* Opcional: seteo automático de timestamps */
    @PrePersist
    protected void onCreate() {
        if (fechaCreacion == null) fechaCreacion = LocalDateTime.now();
        if (fechaModificacion == null) fechaModificacion = fechaCreacion;
        if (activo == null) activo = Boolean.TRUE;
        if (seUsaAdiciona == null) seUsaAdiciona = Boolean.TRUE;
        if (usopresupuestal == null) usopresupuestal = BigDecimal.ZERO;
    }

    @PreUpdate
    protected void onUpdate() {
        fechaModificacion = LocalDateTime.now();
    }
}
