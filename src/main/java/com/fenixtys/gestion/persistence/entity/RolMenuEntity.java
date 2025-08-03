package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import java.time.LocalDateTime;

@Entity
@Table(name = "rolmenu")
@Getter
@Setter
public class RolMenuEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "rme_id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "rme_id_men", nullable = false)
    private OpcionesEntity menu;

    @ManyToOne
    @JoinColumn(name = "rme_id_rol", nullable = false)
    private DominioEntity rol;

    @Column(name = "rme_crea", nullable = false)
    private LocalDateTime fechaCreacion;

    @Column(name = "rme_modifica", nullable = false)
    private LocalDateTime fechaModificacion;

    @Column(name = "rme_activo")
    private Boolean activo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public OpcionesEntity getMenu() {
        return menu;
    }

    public void setMenu(OpcionesEntity menu) {
        this.menu = menu;
    }

    public DominioEntity getRol() {
        return rol;
    }

    public void setRol(DominioEntity rol) {
        this.rol = rol;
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
