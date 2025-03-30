package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;

import java.time.LocalDateTime;
import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Table;

@Entity
@Table(name = "opciones")
public class Opciones {

    @Column(name = "ops_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long opsId;

    @Column(name = "ops_id_padre")
    private Long opsIdPadre;

    @Column(name = "ops_titulo")
    private String opsTitulo;

    @Column(name = "ops_ruta")
    private String opsRuta;

    @Column(name = "ops_crea")
    private LocalDateTime opsCrea;

    @Column(name = "ops_modifica")
    private LocalDateTime opsModifica;

    @Column(name = "ops_activo")
    private Boolean opsActivo;

    @OneToMany(mappedBy = "rmeIdRol")
    private List<RolMenu> rolMenu;

    @ManyToOne
    @JoinColumn(name = "ops_id", referencedColumnName = "rme_id_men", insertable = false, updatable = false)
    private RolMenu opcionesMenus;

    public Long getOpsId() {
        return opsId;
    }

    public void setOpsId(Long opsId) {
        this.opsId = opsId;
    }

    public Long getOpsIdPadre() {
        return opsIdPadre;
    }

    public void setOpsIdPadre(Long opsIdPadre) {
        this.opsIdPadre = opsIdPadre;
    }

    public String getOpsTitulo() {
        return opsTitulo;
    }

    public void setOpsTitulo(String opsTitulo) {
        this.opsTitulo = opsTitulo;
    }

    public String getOpsRuta() {
        return opsRuta;
    }

    public void setOpsRuta(String opsRuta) {
        this.opsRuta = opsRuta;
    }

    public LocalDateTime getOpsCrea() {
        return opsCrea;
    }

    public void setOpsCrea(LocalDateTime opsCrea) {
        this.opsCrea = opsCrea;
    }

    public LocalDateTime getOpsModifica() {
        return opsModifica;
    }

    public void setOpsModifica(LocalDateTime opsModifica) {
        this.opsModifica = opsModifica;
    }

    public Boolean getOpsActivo() {
        return opsActivo;
    }

    public void setOpsActivo(Boolean opsActivo) {
        this.opsActivo = opsActivo;
    }

    public List<RolMenu> getRolMenu() {
        return rolMenu;
    }

    public void setRolMenu(List<RolMenu> rolMenu) {
        this.rolMenu = rolMenu;
    }

    public RolMenu getOpcionesMenus() {
        return opcionesMenus;
    }

    public void setOpcionesMenus(RolMenu opcionesMenus) {
        this.opcionesMenus = opcionesMenus;
    }

}
