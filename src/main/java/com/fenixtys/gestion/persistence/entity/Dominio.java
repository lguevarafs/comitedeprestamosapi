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
@Table(name = "dominio")
public class Dominio {

    @Column(name = "dom_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long domId;

    @Column(name = "dom_agrupador")
    private String domAgrupador;

    @Column(name = "dom_valor")
    private String domValor;

    @Column(name = "dom_crea")
    private LocalDateTime domCrea;

    @Column(name = "dom_modifica")
    private LocalDateTime domModifica;

    @Column(name = "dom_activo")
    private Boolean domActivo;

    @OneToMany(mappedBy = "perTipodocumentos")
    private List<Persona> personas;

    @OneToMany(mappedBy = "proTipos")
    private List<Producto> proTipos;

    @ManyToOne
    @JoinColumn(name = "dom_id", referencedColumnName = "prl_id_rol", insertable = false, updatable = false)
    private PersonaRol prlIdRols;

    @ManyToOne
    @JoinColumn(name = "dom_id", referencedColumnName = "rme_id_rol", insertable = false, updatable = false)
    private RolMenu rolMenus;

    public Long getDomId() {
        return domId;
    }

    public void setDomId(Long domId) {
        this.domId = domId;
    }

    public String getDomAgrupador() {
        return domAgrupador;
    }

    public void setDomAgrupador(String domAgrupador) {
        this.domAgrupador = domAgrupador;
    }

    public String getDomValor() {
        return domValor;
    }

    public void setDomValor(String domValor) {
        this.domValor = domValor;
    }

    public LocalDateTime getDomCrea() {
        return domCrea;
    }

    public void setDomCrea(LocalDateTime domCrea) {
        this.domCrea = domCrea;
    }

    public LocalDateTime getDomModifica() {
        return domModifica;
    }

    public void setDomModifica(LocalDateTime domModifica) {
        this.domModifica = domModifica;
    }

    public Boolean getDomActivo() {
        return domActivo;
    }

    public void setDomActivo(Boolean domActivo) {
        this.domActivo = domActivo;
    }

    public List<Persona> getPersonas() {
        return personas;
    }

    public void setPersonas(List<Persona> personas) {
        this.personas = personas;
    }

    public List<Producto> getProTipos() {
        return proTipos;
    }

    public void setProTipos(List<Producto> proTipos) {
        this.proTipos = proTipos;
    }

    public PersonaRol getPrlIdRols() {
        return prlIdRols;
    }

    public void setPrlIdRols(PersonaRol prlIdRols) {
        this.prlIdRols = prlIdRols;
    }

    public RolMenu getRolMenus() {
        return rolMenus;
    }

    public void setRolMenus(RolMenu rolMenus) {
        this.rolMenus = rolMenus;
    }

}
