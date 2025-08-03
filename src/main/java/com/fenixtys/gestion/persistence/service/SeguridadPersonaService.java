package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.SeguridadPersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class SeguridadPersonaService {

    private final SeguridadPersonaCrudRepository repository;

    public SeguridadPersonaService(SeguridadPersonaCrudRepository repository) {
        this.repository = repository;
    }

    public List<SeguridadPersonaEntity> getAll() {
        return repository.findAll();
    }

    public Optional<SeguridadPersonaEntity> getById(Long id) {
        return repository.findById(id);
    }

    public SeguridadPersonaEntity save(SeguridadPersonaEntity seguridadPersona) {
        return repository.save(seguridadPersona);
    }

   public SeguridadPersonaEntity update(Long id, SeguridadPersonaEntity seguridadPersona) {
    return repository.findById(id).map(existing -> {
        existing.setPassword(seguridadPersona.getPassword());  // Cambiado de setPassword a setClave
        existing.setActivo(seguridadPersona.getActivo());
        return repository.save(existing);
    }).orElseThrow(() -> new RuntimeException("Registro de seguridad no encontrado"));
}


    public void delete(Long id) {
        repository.deleteById(id);
    }
}
