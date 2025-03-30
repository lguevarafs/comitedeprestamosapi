package com.fenixtys.gestion.persistence.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Table;

@Entity
@Table(name = "persona")
public class Persona {

    @Column(name = "per_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long perId;

    @Column(name = "per_tipodocumento")
    private Long perTipodocumento;

    @Column(name = "per_nombres")
    private String perNombres;

    @Column(name = "per_apellidos")
    private String perApellidos;

    @Column(name = "per_email")
    private String perEmail;

    @Column(name = "per_numerodocumento")
    private Long perNumerodocumento;

    @Column(name = "per_crea")
    private LocalDateTime domCrea;

    @Column(name = "per_modifica")
    private LocalDateTime domModifica;

    @Column(name = "per_activo")
    private Boolean perActivo;

    @ManyToOne
    @JoinColumn(name = "per_tipodocumento", referencedColumnName = "dom_id", insertable = false, updatable = false)
    private Dominio perTipodocumentos;

    @ManyToOne
    @JoinColumn(name = "per_id", referencedColumnName = "seg_id", insertable = false, updatable = false)
    private SeguridadPersona seguridadPersona;

    @ManyToOne
    @JoinColumn(name = "per_id", referencedColumnName = "ven_cliente", insertable = false, updatable = false)
    private Venta ventaCliente;

    @ManyToOne
    @JoinColumn(name = "per_id", referencedColumnName = "prl_id_per", insertable = false, updatable = false)
    private PersonaRol personaRol;

    public Long getPerId() {
        return perId;
    }

    public void setPerId(Long perId) {
        this.perId = perId;
    }

    public String getPerNombres() {
        return perNombres;
    }

    public void setPerNombres(String perNombres) {
        this.perNombres = perNombres;
    }

    public String getPerApellidos() {
        return perApellidos;
    }

    public void setPerApellidos(String perApellidos) {
        this.perApellidos = perApellidos;
    }

    public String getPerEmail() {
        return perEmail;
    }

    public void setPerEmail(String perEmail) {
        this.perEmail = perEmail;
    }

    public Long getPerNumerodocumento() {
        return perNumerodocumento;
    }

    public void setPerNumerodocumento(Long perNumerodocumento) {
        this.perNumerodocumento = perNumerodocumento;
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

    public Boolean getPerActivo() {
        return perActivo;
    }

    public void setPerActivo(Boolean perActivo) {
        this.perActivo = perActivo;
    }

    public void setPerTipodocumento(Long perTipodocumento) {
        this.perTipodocumento = perTipodocumento;
    }

    public Dominio getPerTipodocumentos() {
        return perTipodocumentos;
    }

    public void setPerTipodocumentos(Dominio perTipodocumentos) {
        this.perTipodocumentos = perTipodocumentos;
    }

    public SeguridadPersona getSeguridadPersona() {
        return seguridadPersona;
    }

    public void setSeguridadPersona(SeguridadPersona seguridadPersona) {
        this.seguridadPersona = seguridadPersona;
    }

    public Dominio getPerTipodocumento() {
        return perTipodocumentos;
    }

    public void setPerTipodocumento(Dominio perTipodocumento) {
        this.perTipodocumentos = perTipodocumento;
    }

}
