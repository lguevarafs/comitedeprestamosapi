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
@Table(name = "detalleventa")
public class DetalleVenta {

    @Column(name = "dvn_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long dvnId;

    @Column(name = "dvn_ven_id")
    private Long dvnVenId;

    @Column(name = "dvn_inventario")
    private Long dvnInventario;

    @Column(name = "dvn_crea")
    private LocalDateTime dvnCrea;

    @Column(name = "dvn_modifica")
    private LocalDateTime dvnModifica;

    @Column(name = "dvn_activo")
    private Boolean dvnActivo;

    @OneToMany(mappedBy = "detalleVentas")
    private List<Venta> detalleVentas;

    @OneToMany(mappedBy = "detalleVentasInventario")
    private List<Inventario> detalleVentasInventario;

    public List<Venta> getDetalleVentas() {
        return detalleVentas;
    }

    public void setDetalleVentas(List<Venta> detalleVentas) {
        this.detalleVentas = detalleVentas;
    }

    public Long getDvnId() {
        return dvnId;
    }

    public void setDvnId(Long dvnId) {
        this.dvnId = dvnId;
    }

    public Long getDvnInventario() {
        return dvnInventario;
    }

    public void setDvnInventario(Long dvnInventario) {
        this.dvnInventario = dvnInventario;
    }

    public LocalDateTime getDvnCrea() {
        return dvnCrea;
    }

    public void setDvnCrea(LocalDateTime dvnCrea) {
        this.dvnCrea = dvnCrea;
    }

    public LocalDateTime getDvnModifica() {
        return dvnModifica;
    }

    public void setDvnModifica(LocalDateTime dvnModifica) {
        this.dvnModifica = dvnModifica;
    }

    public Boolean getDvnActivo() {
        return dvnActivo;
    }

    public void setDvnActivo(Boolean dvnActivo) {
        this.dvnActivo = dvnActivo;
    }

    public Long getDvnVenId() {
        return dvnVenId;
    }

    public void setDvnVenId(Long dvnVenId) {
        this.dvnVenId = dvnVenId;
    }

    public List<Inventario> getDetalleVentasInventario() {
        return detalleVentasInventario;
    }

    public void setDetalleVentasInventario(List<Inventario> detalleVentasInventario) {
        this.detalleVentasInventario = detalleVentasInventario;
    }

}
