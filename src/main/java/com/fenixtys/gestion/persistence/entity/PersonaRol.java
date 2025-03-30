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
@Table(name = "personarol")
public class PersonaRol {

    @Column(name = "prl_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long prlId;

    @Column(name = "prl_id_per")
    private Long prlIdPer;

    @Column(name = "prl_id_rol")
    private Long prlIdRol;

    @Column(name = "prl_crea")
    private LocalDateTime prlCrea;

    @Column(name = "prl_modifica")
    private LocalDateTime prlModifica;

    @Column(name = "prl_activo")
    private Boolean prlActivo;

    @OneToMany(mappedBy = "personaRol")
    private List<Persona> personas;

    @OneToMany(mappedBy = "prlIdRols")
    private List<Dominio> prlIdRols;

    public Long getPrlId() {
        return prlId;
    }

    public void setPrlId(Long prlId) {
        this.prlId = prlId;
    }

    public Long getPrlIdPer() {
        return prlIdPer;
    }

    public void setPrlIdPer(Long prlIdPer) {
        this.prlIdPer = prlIdPer;
    }

    public Long getPrlIdRol() {
        return prlIdRol;
    }

    public void setPrlIdRol(Long prlIdRol) {
        this.prlIdRol = prlIdRol;
    }

    public LocalDateTime getPrlCrea() {
        return prlCrea;
    }

    public void setPrlCrea(LocalDateTime prlCrea) {
        this.prlCrea = prlCrea;
    }

    public LocalDateTime getPrlModifica() {
        return prlModifica;
    }

    public void setPrlModifica(LocalDateTime prlModifica) {
        this.prlModifica = prlModifica;
    }

    public Boolean getPrlActivo() {
        return prlActivo;
    }

    public void setPrlActivo(Boolean prlActivo) {
        this.prlActivo = prlActivo;
    }

    public List<Persona> getPersonas() {
        return personas;
    }

    public void setPersonas(List<Persona> personas) {
        this.personas = personas;
    }

    public List<Dominio> getPrlIdRols() {
        return prlIdRols;
    }

    public void setPrlIdRols(List<Dominio> prlIdRols) {
        this.prlIdRols = prlIdRols;
    }

}
