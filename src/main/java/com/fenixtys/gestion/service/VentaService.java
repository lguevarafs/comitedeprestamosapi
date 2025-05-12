package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Venta;
import com.fenixtys.gestion.persistence.repository.VentaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class VentaService {

    private final VentaRepository ventaRepository;

    @Autowired
    public VentaService(VentaRepository ventaRepository) {
        this.ventaRepository = ventaRepository;
    }

    public List<Venta> getAll() {
        return ventaRepository.findAll();
    }

    public Optional<List<Venta>> getDisponibles() {
        return ventaRepository.findDisponibles();
    }

    public Optional<Venta> getById(Long id) {
        return ventaRepository.findById(id);
    }

    public Venta save(Venta venta) {
        return ventaRepository.save(venta);
    }
}
