package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.time.LocalDateTime;

@Entity
@Table(name = "documento")
@Getter
@Setter
public class DocumentoEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "doc_id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "doc_tipo", nullable = false)
    private DominioEntity tipo;

    @ManyToOne
    @JoinColumn(name = "doc_pry_id", nullable = false)
    private ProyectoEntity proyecto;

    @Column(name = "doc_descripcion", nullable = false, length = 1000)
    private String descripcion;

    @Column(name = "doc_texto", columnDefinition = "TEXT")
    private String texto;

    @Column(name = "doc_crea", nullable = false)
    private LocalDateTime fechaCreacion;

    @Column(name = "doc_modifica", nullable = false)
    private LocalDateTime fechaModificacion;

    @Column(name = "doc_aprobado")
    private Boolean aprobado;
        
    @Column(name = "doc_activo")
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

    public ProyectoEntity getProyecto() {
        return proyecto;
    }

    public void setProyecto(ProyectoEntity proyecto) {
        this.proyecto = proyecto;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getTexto() {
        return texto;
    }

    public void setTexto(String texto) {
        this.texto = texto;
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

    public Boolean getAprobado() {
        return aprobado;
    }

    public void setAprobado(Boolean aprobado) {
        this.aprobado = aprobado;
    }

    public DocumentoEntity(Long id, DominioEntity tipo, ProyectoEntity proyecto, String descripcion, String texto, LocalDateTime fechaCreacion, LocalDateTime fechaModificacion, Boolean aprobado, Boolean activo) {
        this.id = id;
        this.tipo = tipo;
        this.proyecto = proyecto;
        this.descripcion = descripcion;
        this.texto = texto;
        this.fechaCreacion = fechaCreacion;
        this.fechaModificacion = fechaModificacion;
        this.aprobado = aprobado;
        this.activo = activo;
    }
    
    public DocumentoEntity() {
        this.id = null;
        this.tipo = null;
        this.proyecto = null;
        this.descripcion = null;
        this.texto = null;
        this.fechaCreacion = null;
        this.fechaModificacion = null;
        this.aprobado = false;
        this.activo = null;
    }
    
}
