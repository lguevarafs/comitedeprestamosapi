package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.OpcionesCrudRepository;
import com.fenixtys.gestion.persistence.entity.OpcionesEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class OpcionesService {

    private final OpcionesCrudRepository repository;

    public OpcionesService(OpcionesCrudRepository repository) {
        this.repository = repository;
    }

    public List<OpcionesEntity> getAll() {
        return repository.findAll();
    }

    public Optional<OpcionesEntity> getById(Long id) {
        return repository.findById(id);
    }

    public OpcionesEntity save(OpcionesEntity opciones) {
        return repository.save(opciones);
    }

    public OpcionesEntity update(Long id, OpcionesEntity opciones) {
        return repository.findById(id).map(existing -> {
            existing.setTitulo(opciones.getTitulo());
            existing.setRuta(opciones.getRuta());
            existing.setIdPadre(opciones.getIdPadre());
            existing.setActivo(opciones.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Opción no encontrada"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
