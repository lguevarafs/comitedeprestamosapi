package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.DetalleVentaCrudRepository;
import com.fenixtys.gestion.persistence.entity.DetalleVenta;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class DetalleVentaRepository {
    private DetalleVentaCrudRepository detalleVentaCrudRepository;

    public List<DetalleVenta> findAll() {
        return (List<DetalleVenta>) detalleVentaCrudRepository.findAll();
    }

    public Optional<List<DetalleVenta>> findDisponibles() {
        return detalleVentaCrudRepository.findByDvnActivo(true);
    }

    public Optional<DetalleVenta> findById(Long id) {
        return detalleVentaCrudRepository.findById(id);
    }

    public DetalleVenta save(DetalleVenta detalleVenta) {
        return detalleVentaCrudRepository.save(detalleVenta);
    }

}
