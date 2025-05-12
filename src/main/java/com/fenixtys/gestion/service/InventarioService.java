package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Inventario;
import com.fenixtys.gestion.persistence.repository.InventarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class InventarioService {

    private final InventarioRepository inventarioRepository;

    @Autowired
    public InventarioService(InventarioRepository inventarioRepository) {
        this.inventarioRepository = inventarioRepository;
    }

    public List<Inventario> getAll() {
        return inventarioRepository.findAll();
    }

    public Optional<List<Inventario>> getDisponibles() {
        return inventarioRepository.findDisponibles();
    }

    public Optional<Inventario> getById(Long id) {
        return inventarioRepository.findById(id);
    }

    public Inventario save(Inventario inventario) {
        return inventarioRepository.save(inventario);
    }
}
