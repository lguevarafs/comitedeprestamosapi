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
@Table(name = "producto")
public class Producto {

    @Column(name = "pro_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long proId;

    @Column(name = "pro_tipo")
    private Long proTipo;

    @Column(name = "pro_descripcion")
    private String proDescripcion;

    @Column(name = "pro_precio")
    private String proPrecio;

    @Column(name = "pro_crea")
    private LocalDateTime proCrea;

    @Column(name = "pro_modifica")
    private LocalDateTime proModifica;

    @Column(name = "pro_activo")
    private Boolean proActivo;

    @ManyToOne
    @JoinColumn(name = "pro_tipo", referencedColumnName = "dom_id", insertable = false, updatable = false)
    private Dominio proTipos;

    // @OneToMany(mappedBy = "producto")
  //  @ManyToOne
  //  @JoinColumn(name = "pro_id", referencedColumnName = "inv_producto", insertable = false, updatable = false)
  //  private Inventario productos;

    public Long getProId() {
        return proId;
    }

    public void setProId(Long proId) {
        this.proId = proId;
    }

    public Dominio getProTipo() {
        return proTipos;
    }

    public void setProTipo(Dominio proTipo) {
        this.proTipos = proTipo;
    }

    public String getProDescripcion() {
        return proDescripcion;
    }

    public void setProDescripcion(String proDescripcion) {
        this.proDescripcion = proDescripcion;
    }

    public String getProPrecio() {
        return proPrecio;
    }

    public void setProPrecio(String proPrecio) {
        this.proPrecio = proPrecio;
    }

    public LocalDateTime getProCrea() {
        return proCrea;
    }

    public void setProCrea(LocalDateTime proCrea) {
        this.proCrea = proCrea;
    }

    public LocalDateTime getProModifica() {
        return proModifica;
    }

    public void setProModifica(LocalDateTime proModifica) {
        this.proModifica = proModifica;
    }

    public Boolean getProActivo() {
        return proActivo;
    }

    public void setProActivo(Boolean proActivo) {
        this.proActivo = proActivo;
    }

}
