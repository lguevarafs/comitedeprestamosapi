package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoPersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProyectoPersonaService {

    private final ProyectoPersonaCrudRepository repository;

    public ProyectoPersonaService(ProyectoPersonaCrudRepository repository) {
        this.repository = repository;
    }

    public List<ProyectoPersonaEntity> getAll() {
        return repository.findAll();
    }

    public Optional<ProyectoPersonaEntity> getById(Long id) {
        return repository.findById(id);
    }

    public ProyectoPersonaEntity save(ProyectoPersonaEntity proyectoPersona) {
        return repository.save(proyectoPersona);
    }

    public ProyectoPersonaEntity update(Long id, ProyectoPersonaEntity proyectoPersona) {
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
