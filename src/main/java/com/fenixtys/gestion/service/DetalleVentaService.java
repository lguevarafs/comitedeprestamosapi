package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.DetalleVenta;
import com.fenixtys.gestion.persistence.repository.DetalleVentaRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DetalleVentaService {

    private final DetalleVentaRepository detalleVentaRepository;

    @Autowired
    public DetalleVentaService(DetalleVentaRepository detalleVentaRepository) {
        this.detalleVentaRepository = detalleVentaRepository;
    }

    public List<DetalleVenta> getAll() {
        return detalleVentaRepository.findAll();
    }

    public Optional<List<DetalleVenta>> getDisponibles() {
        return detalleVentaRepository.findDisponibles();
    }

    public Optional<DetalleVenta> getById(Long id) {
        return detalleVentaRepository.findById(id);
    }

    public DetalleVenta save(DetalleVenta detalleVenta) {
        return detalleVentaRepository.save(detalleVenta);
    }
}
