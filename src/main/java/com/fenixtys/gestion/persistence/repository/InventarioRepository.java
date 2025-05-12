package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.InventarioCrudRepository;
import com.fenixtys.gestion.persistence.entity.Inventario;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class InventarioRepository {
    private InventarioCrudRepository inventarioCrudRepository;

    public List<Inventario> findAll() {
        return (List<Inventario>) inventarioCrudRepository.findAll();
    }

    public Optional<List<Inventario>> findDisponibles() {
        return inventarioCrudRepository.findByInvActivo(true);
    }

    public Optional<Inventario> findById(Long id) {
        return inventarioCrudRepository.findById(id);
    }

    public Inventario save(Inventario inventario) {
        return inventarioCrudRepository.save(inventario);
    }

}
