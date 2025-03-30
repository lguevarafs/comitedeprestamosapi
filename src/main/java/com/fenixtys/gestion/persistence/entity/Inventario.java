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
@Table(name = "inventario")
public class Inventario {
    @Column(name = "inv_id")
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long invId;

    @Column(name = "inv_producto")
    private Long invProducto;

    @Column(name = "inv_serial")
    private String invSerial;

    @Column(name = "inv_crea")
    private LocalDateTime invCrea;

    @Column(name = "inv_modifica")
    private LocalDateTime invModifica;

    @Column(name = "inv_activo")
    private Boolean invActivo;

    @OneToMany(mappedBy = "productos")
    private List<Producto> productos;

    @ManyToOne
    @JoinColumn(name = "inv_id", referencedColumnName = "dvn_inventario", insertable = false, updatable = false)
    private DetalleVenta detalleVentasInventario;

    public Long getInvId() {
        return invId;
    }

    public void setInvId(Long invId) {
        this.invId = invId;
    }

    public String getInvSerial() {
        return invSerial;
    }

    public void setInvSerial(String invSerial) {
        this.invSerial = invSerial;
    }

    public LocalDateTime getInvCrea() {
        return invCrea;
    }

    public void setInvCrea(LocalDateTime invCrea) {
        this.invCrea = invCrea;
    }

    public LocalDateTime getInvModifica() {
        return invModifica;
    }

    public void setInvModifica(LocalDateTime invModifica) {
        this.invModifica = invModifica;
    }

    public Boolean getInvActivo() {
        return invActivo;
    }

    public void setInvActivo(Boolean invActivo) {
        this.invActivo = invActivo;
    }

    public Long getInvProducto() {
        return invProducto;
    }

    public void setInvProducto(Long invProducto) {
        this.invProducto = invProducto;
    }

    public List<Producto> getProductos() {
        return productos;
    }

    public void setProductos(List<Producto> productos) {
        this.productos = productos;
    }

    public DetalleVenta getDetalleVentasInventario() {
        return detalleVentasInventario;
    }

    public void setDetalleVentasInventario(DetalleVenta detalleVentasInventario) {
        this.detalleVentasInventario = detalleVentasInventario;
    }

}
