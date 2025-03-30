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
@Table(name = "descuentos")
public class Descuentos {

    @Column(name = "dsc_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long dscId;

    @Column(name = "dsc_descripcion")
    private String dscDescripcion;

    @Column(name = "dsc_porcentaje")
    private Double dscPorcentaje;

    @Column(name = "dsc_crea")
    private LocalDateTime dscCrea;

    @Column(name = "dsc_modifica")
    private LocalDateTime dscModifica;

    @Column(name = "dsc_activo")
    private Boolean dscActivo;

    @ManyToOne
    @JoinColumn(name = "dsc_id", referencedColumnName = "ven_descuento", insertable = false, updatable = false)
    private Venta dscVentas;

    public Long getDscId() {
        return dscId;
    }

    public void setDscId(Long dscId) {
        this.dscId = dscId;
    }

    public String getDscDescripcion() {
        return dscDescripcion;
    }

    public void setDscDescripcion(String dscDescripcion) {
        this.dscDescripcion = dscDescripcion;
    }

    public Double getDscPorcentaje() {
        return dscPorcentaje;
    }

    public void setDscPorcentaje(Double dscPorcentaje) {
        this.dscPorcentaje = dscPorcentaje;
    }

    public LocalDateTime getDscCrea() {
        return dscCrea;
    }

    public void setDscCrea(LocalDateTime dscCrea) {
        this.dscCrea = dscCrea;
    }

    public LocalDateTime getDscModifica() {
        return dscModifica;
    }

    public void setDscModifica(LocalDateTime dscModifica) {
        this.dscModifica = dscModifica;
    }

    public Boolean getDscActivo() {
        return dscActivo;
    }

    public void setDscActivo(Boolean dscActivo) {
        this.dscActivo = dscActivo;
    }

    public Venta getDscVentas() {
        return dscVentas;
    }

    public void setDscVentas(Venta dscVentas) {
        this.dscVentas = dscVentas;
    }

}
