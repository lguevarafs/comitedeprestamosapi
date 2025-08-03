package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoPersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.ProyectoPersona;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProyectoPersonaService {

    private final ProyectoPersonaCrudRepository repository;

    public ProyectoPersonaService(ProyectoPersonaCrudRepository repository) {
        this.repository = repository;
    }

    public List<ProyectoPersona> getAll() {
        return repository.findAll();
    }

    public Optional<ProyectoPersona> getById(Long id) {
        return repository.findById(id);
    }

    public ProyectoPersona save(ProyectoPersona proyectoPersona) {
        return repository.save(proyectoPersona);
    }

    public ProyectoPersona update(Long id, ProyectoPersona proyectoPersona) {
        return repository.findById(id).map(existing -> {
            existing.setPersona(proyectoPersona.getPersona());
            existing.setProyecto(proyectoPersona.getProyecto());
            existing.setActivo(proyectoPersona.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("ProyectoPersona no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
