package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;

import java.time.LocalDateTime;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Table;

@Entity
@Table(name = "rolmenu")
public class RolMenu {

    @Column(name = "rme_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long rmeId;

    @Column(name = "rme_id_men")
    private Long rmeIdMen;

    @Column(name = "rme_id_rol")
    private Long rmeIdRol;

    @Column(name = "rme_crea")
    private LocalDateTime rmeCrea;

    @Column(name = "rme_modifica")
    private LocalDateTime rmeModifica;

    @Column(name = "rme_activo")
    private Boolean rmeActivo;

    @OneToMany(mappedBy = "rolMenus")
    private List<Dominio> rolMenus;

    @OneToMany(mappedBy = "opcionesMenus")
    private List<Opciones> opcionesMenus;

    public Long getRmeId() {
        return rmeId;
    }

    public void setRmeId(Long rmeId) {
        this.rmeId = rmeId;
    }

    public Long getRmeIdMen() {
        return rmeIdMen;
    }

    public void setRmeIdMen(Long rmeIdMen) {
        this.rmeIdMen = rmeIdMen;
    }

    public Long getRmeIdRol() {
        return rmeIdRol;
    }

    public void setRmeIdRol(Long rmeIdRol) {
        this.rmeIdRol = rmeIdRol;
    }

    public LocalDateTime getRmeCrea() {
        return rmeCrea;
    }

    public void setRmeCrea(LocalDateTime rmeCrea) {
        this.rmeCrea = rmeCrea;
    }

    public LocalDateTime getRmeModifica() {
        return rmeModifica;
    }

    public void setRmeModifica(LocalDateTime rmeModifica) {
        this.rmeModifica = rmeModifica;
    }

    public Boolean getRmeActivo() {
        return rmeActivo;
    }

    public void setRmeActivo(Boolean rmeActivo) {
        this.rmeActivo = rmeActivo;
    }

    public List<Dominio> getRolMenus() {
        return rolMenus;
    }

    public void setRolMenus(List<Dominio> rolMenus) {
        this.rolMenus = rolMenus;
    }

    public List<Opciones> getOpcionesMenus() {
        return opcionesMenus;
    }

    public void setOpcionesMenus(List<Opciones> opcionesMenus) {
        this.opcionesMenus = opcionesMenus;
    }

}
