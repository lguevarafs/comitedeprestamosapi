package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;

@Data
@Entity
@Table(name = "proyecto")
@ToString(exclude = { "ciudad", "entidadCompetenteGeneral", "responsableSeguimiento", "coordinacion" })
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
public class ProyectoEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "pry_id")
    @EqualsAndHashCode.Include
    private Long id;

    @Column(name = "pry_padre")
    private Long padre;

    @Column(name = "pry_nombres", nullable = false, length = 520)
    private String nombres;

    // Relaciones con Dominio (como ya las tenías)
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "pry_entidad_competente_general", nullable = false)
    private DominioEntity entidadCompetenteGeneral;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "pry_responsable_seguiimento", nullable = false)
    private DominioEntity responsableSeguimiento;

    // 🔗 RELACIÓN CON DIVIPOLA (ciudad)
    // usa dvp_id como FK en la columna pry_ciudad
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(
            name = "pry_ciudad",
            referencedColumnName = "dvp_id",
            nullable = false,
            foreignKey = @ForeignKey(name = "fk_proyecto_divipola_ciudad")
    )
    private DivipolaEntity ciudad;

    @Column(name = "pry_eje_tema", nullable = false, length = 512)
    private String ejeTema;

    @Column(name = "pry_entidad_competente_detallado", length = 1000)
    private String entidadCompetenteDetallado;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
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

    public DivipolaEntity getCiudad() {
        return ciudad;
    }

    public void setCiudad(DivipolaEntity ciudad) {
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
    
    public Date getFechaDate() {
        Date date = Date.from(fecha.atZone(ZoneId.systemDefault()).toInstant());      
        return date;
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

    public ProyectoEntity() {} 
    
    public ProyectoEntity(Long id, Long padre, String nombres, DominioEntity entidadCompetenteGeneral, DominioEntity responsableSeguimiento, DivipolaEntity ciudad, String ejeTema, String entidadCompetenteDetallado, DominioEntity coordinacion, BigDecimal valorPresupuestal, LocalDateTime fecha, LocalDateTime crea, LocalDateTime modifica, Boolean activo) {
        this.id = id;
        this.padre = padre;
        this.nombres = nombres;
        this.entidadCompetenteGeneral = entidadCompetenteGeneral;
        this.responsableSeguimiento = responsableSeguimiento;
        this.ciudad = ciudad;
        this.ejeTema = ejeTema;
        this.entidadCompetenteDetallado = entidadCompetenteDetallado;
        this.coordinacion = coordinacion;
        this.valorPresupuestal = valorPresupuestal;
        this.fecha = fecha;
        this.crea = crea;
        this.modifica = modifica;
        this.activo = activo;
    }
    
    
    
}
