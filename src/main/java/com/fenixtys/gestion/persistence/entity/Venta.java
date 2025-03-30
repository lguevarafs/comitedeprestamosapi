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
@Table(name = "venta")
public class Venta {

    @Column(name = "ven_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long venId;

    @Column(name = "ven_cliente")
    private Long venCliente;

    @Column(name = "ven_descuento")
    private Long venDescuento;

    @Column(name = "ven_valortotal")
    private Double venValortotal;

    @Column(name = "ven_crea")
    private LocalDateTime venCrea;

    @Column(name = "ven_modifica")
    private LocalDateTime venModifica;

    @Column(name = "ven_activo")
    private Boolean venActivo;

    @ManyToOne
    @JoinColumn(name = "ven_id", referencedColumnName = "dvn_ven_id", insertable = false, updatable = false)
    private DetalleVenta detalleVentas;

    @OneToMany(mappedBy = "dscVentas")
    private List<Descuentos> dscVentas;

    @OneToMany(mappedBy = "ventaCliente")
    private List<Persona> clientes;

    public Long getVenId() {
        return venId;
    }

    public void setVenId(Long venId) {
        this.venId = venId;
    }

    public Long getVenCliente() {
        return venCliente;
    }

    public void setVenCliente(Long venCliente) {
        this.venCliente = venCliente;
    }

    public Long getVenDescuento() {
        return venDescuento;
    }

    public void setVenDescuento(Long venDescuento) {
        this.venDescuento = venDescuento;
    }

    public Double getVenValortotal() {
        return venValortotal;
    }

    public void setVenValortotal(Double venValortotal) {
        this.venValortotal = venValortotal;
    }

    public LocalDateTime getVenCrea() {
        return venCrea;
    }

    public void setVenCrea(LocalDateTime venCrea) {
        this.venCrea = venCrea;
    }

    public LocalDateTime getVenModifica() {
        return venModifica;
    }

    public void setVenModifica(LocalDateTime venModifica) {
        this.venModifica = venModifica;
    }

    public Boolean getVenActivo() {
        return venActivo;
    }

    public void setVenActivo(Boolean venActivo) {
        this.venActivo = venActivo;
    }

    public List<Descuentos> getDscVentas() {
        return dscVentas;
    }

    public void setDscVentas(List<Descuentos> dscVentas) {
        this.dscVentas = dscVentas;
    }

}
