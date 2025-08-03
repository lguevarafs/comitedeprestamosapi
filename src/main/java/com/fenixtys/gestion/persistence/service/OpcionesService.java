package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.OpcionesCrudRepository;
import com.fenixtys.gestion.persistence.entity.Opciones;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class OpcionesService {

    private final OpcionesCrudRepository repository;

    public OpcionesService(OpcionesCrudRepository repository) {
        this.repository = repository;
    }

    public List<Opciones> getAll() {
        return repository.findAll();
    }

    public Optional<Opciones> getById(Long id) {
        return repository.findById(id);
    }

    public Opciones save(Opciones opciones) {
        return repository.save(opciones);
    }

    public Opciones update(Long id, Opciones opciones) {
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
