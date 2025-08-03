package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "seguimiento")
@Getter
@Setter
public class SeguimientoEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "seg_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "seg_tipo", nullable = false)
    private DominioEntity tipo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "seg_doc_id", nullable = false)
    private DocumentoEntity documento;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "seg_per_id", nullable = false)
    private PersonaEntity persona;

    @Column(name = "seg_crea", nullable = false)
    private LocalDateTime fechaCreacion;

    @Column(name = "seg_modifica", nullable = false)
    private LocalDateTime fechaModificacion;

    @Column(name = "seg_activo")
    private Boolean activo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public DominioEntity getTipo() {
        return tipo;
    }

    public void setTipo(DominioEntity tipo) {
        this.tipo = tipo;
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
    
}
