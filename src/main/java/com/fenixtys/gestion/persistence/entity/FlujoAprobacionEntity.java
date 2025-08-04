package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Entity
@Table(name = "flujoaprobacion")
@Data
public class FlujoAprobacionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "fab_id")
    private Long id;
    
    @Column(name = "fab_observacion",   length = 1000)
    private String observacion;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "fab_estado", nullable = false)
    private DominioEntity estado; // Relación con dominio (flujoaprobacion)

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "fab_doc_id", nullable = false)
    private DocumentoEntity documento; // Relación con documento

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "fab_per_id", nullable = false)
    private PersonaEntity persona; // Relación con persona

    @Column(name = "fab_crea", updatable = false)
    private LocalDateTime fechaCreacion = LocalDateTime.now();

    @Column(name = "fab_modifica")
    private LocalDateTime fechaModificacion = LocalDateTime.now();

    @Column(name = "fab_activo")
    private Boolean activo = true;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public DominioEntity getEstado() {
        return estado;
    }

    public void setEstado(DominioEntity estado) {
        this.estado = estado;
    }

    public DocumentoEntity getDocumento() {
        return documento;
    }

    public void setDocumento(DocumentoEntity documento) {
        this.documento = documento;
    }

    public PersonaEntity getPersona() {
        return persona;
    }

    public void setPersona(PersonaEntity persona) {
        this.persona = persona;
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

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }
    
    
    
}
