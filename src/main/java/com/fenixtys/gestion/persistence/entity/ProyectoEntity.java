package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "proyecto")
public class ProyectoEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "pry_id")
    private Long id;

    @Column(name = "pry_padre")
    private Long padre; // Relación jerárquica (0 si no tiene padre)

    @Column(name = "pry_nombres", nullable = false, length = 520)
    private String nombres;

    // Relaciones con dominio
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pry_entidad_competente_general", nullable = false)
    private DominioEntity entidadCompetenteGeneral;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pry_responsable_seguiimento", nullable = false)
    private DominioEntity responsableSeguimiento;

    @Column(name = "pry_ciudad", nullable = false, length = 250)
    private String ciudad;

    @Column(name = "pry_eje_tema", nullable = false, length = 512)
    private String ejeTema;

    @Column(name = "pry_entidad_competente_detallado", length = 1000)
    private String entidadCompetenteDetallado;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pry_coordinacion", nullable = false)
    private DominioEntity coordinacion;

    @Column(name = "pry_valorpresupuestal")
    private BigDecimal valorPresupuestal;

    @Column(name = "pry_fecha")
    private LocalDateTime fecha;

    @Column(name = "pry_crea", updatable = false)
    private LocalDateTime crea;

    @Column(name = "pry_modifica")
    private LocalDateTime modifica;

    @Column(name = "pry_activo")
    private Boolean activo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getPadre() {
        return padre;
    }

    public void setPadre(Long padre) {
        this.padre = padre;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public DominioEntity getEntidadCompetenteGeneral() {
        return entidadCompetenteGeneral;
    }

    public void setEntidadCompetenteGeneral(DominioEntity entidadCompetenteGeneral) {
        this.entidadCompetenteGeneral = entidadCompetenteGeneral;
    }

    public DominioEntity getResponsableSeguimiento() {
        return responsableSeguimiento;
    }

    public void setResponsableSeguimiento(DominioEntity responsableSeguimiento) {
        this.responsableSeguimiento = responsableSeguimiento;
    }

    public String getCiudad() {
        return ciudad;
    }

    public void setCiudad(String ciudad) {
        this.ciudad = ciudad;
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

    public DominioEntity getCoordinacion() {
        return coordinacion;
    }

    public void setCoordinacion(DominioEntity coordinacion) {
        this.coordinacion = coordinacion;
    }

    public BigDecimal getValorPresupuestal() {
        return valorPresupuestal;
    }

    public void setValorPresupuestal(BigDecimal valorPresupuestal) {
        this.valorPresupuestal = valorPresupuestal;
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public void setFecha(LocalDateTime fecha) {
        this.fecha = fecha;
    }

    public LocalDateTime getCrea() {
        return crea;
    }

    public void setCrea(LocalDateTime crea) {
        this.crea = crea;
    }

    public LocalDateTime getModifica() {
        return modifica;
    }

    public void setModifica(LocalDateTime modifica) {
        this.modifica = modifica;
    }

    public Boolean getActivo() {
        return activo;
    }

    public void setActivo(Boolean activo) {
        this.activo = activo;
    }
    
    
}
