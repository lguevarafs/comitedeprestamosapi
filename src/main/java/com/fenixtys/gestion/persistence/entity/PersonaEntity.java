package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "persona")
@Getter
@Setter
public class PersonaEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "per_id")
    private Long id;

    @Column(name = "per_nombres", nullable = false, length = 120)
    private String nombres;

    @Column(name = "per_apellidos", nullable = false, length = 200)
    private String apellidos;
    
    @Column(name = "per_foto", nullable = false, length = 700)
    private String foto;

    @ManyToOne
    @JoinColumn(name = "per_tipodocumento", nullable = false)
    private DominioEntity tipoDocumento;

    @Column(name = "per_numerodocumento", nullable = false)
    private Long numeroDocumento;

    @Column(name = "per_email", nullable = false, unique = true, length = 200)
    private String email;

    @Column(name = "per_crea", nullable = false)
    private LocalDateTime fechaCreacion;

    @Column(name = "per_modifica", nullable = false)
    private LocalDateTime fechaModificacion;

    @Column(name = "per_activo")
    private Boolean activo;

    // Relación uno a muchos con SeguridadPersona
    @OneToMany(mappedBy = "persona")
    private List<SeguridadPersonaEntity> seguridades;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public DominioEntity getTipoDocumento() {
        return tipoDocumento;
    }

    public void setTipoDocumento(DominioEntity tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
    }

    public Long getNumeroDocumento() {
        return numeroDocumento;
    }

    public void setNumeroDocumento(Long numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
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

    public List<SeguridadPersonaEntity> getSeguridades() {
        return seguridades;
    }

    public void setSeguridades(List<SeguridadPersonaEntity> seguridades) {
        this.seguridades = seguridades;
    }

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }
    
    
    
}
