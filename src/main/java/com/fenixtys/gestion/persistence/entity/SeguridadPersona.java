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
@Table(name = "seguridadpersona")
public class SeguridadPersona {
    @Column(name = "seg_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long segId;

    @Column(name = "seg_id_persona")
    private Long segIdPersona;

    @Column(name = "seg_password")
    private String segPassword;

    @Column(name = "seg_crea")
    private LocalDateTime segCrea;

    @Column(name = "seg_modifica")
    private LocalDateTime segModifica;

    @Column(name = "seg_activo")
    private Boolean segActivo;

    @OneToMany(mappedBy = "seguridadPersona")
    private List<Persona> seguridadPersona;

    public Long getSegId() {
        return segId;
    }

    public void setSegId(Long segId) {
        this.segId = segId;
    }

    public Long getSegIdPersona() {
        return segIdPersona;
    }

    public void setSegIdPersona(Long segIdPersona) {
        this.segIdPersona = segIdPersona;
    }

    public String getSegPassword() {
        return segPassword;
    }

    public void setSegPassword(String segPassword) {
        this.segPassword = segPassword;
    }

    public LocalDateTime getSegCrea() {
        return segCrea;
    }

    public void setSegCrea(LocalDateTime segCrea) {
        this.segCrea = segCrea;
    }

    public LocalDateTime getSegModifica() {
        return segModifica;
    }

    public void setSegModifica(LocalDateTime segModifica) {
        this.segModifica = segModifica;
    }

    public Boolean getSegActivo() {
        return segActivo;
    }

    public void setSegActivo(Boolean segActivo) {
        this.segActivo = segActivo;
    }

    public List<Persona> getSeguridadPersona() {
        return seguridadPersona;
    }

    public void setSeguridadPersona(List<Persona> seguridadPersona) {
        this.seguridadPersona = seguridadPersona;
    }

}
