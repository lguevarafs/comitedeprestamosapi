package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoCrudRepository;
import com.fenixtys.gestion.persistence.entity.Proyecto;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProyectoService {

    private final ProyectoCrudRepository repository;

    public ProyectoService(ProyectoCrudRepository repository) {
        this.repository = repository;
    }

    public List<Proyecto> getAll() {
        return repository.findAll();
    }

    public Optional<Proyecto> getById(Long id) {
        return repository.findById(id);
    }

    public Proyecto save(Proyecto proyecto) {
        return repository.save(proyecto);
    }

    public Proyecto update(Long id, Proyecto proyecto) {
        return repository.findById(id).map(existing -> {
            existing.setNombres(proyecto.getNombres());
            existing.setPadre(proyecto.getPadre());
            existing.setActivo(proyecto.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Proyecto no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
