package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.PersonaRolCrudRepository;
import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PersonaRolService {

    private final PersonaRolCrudRepository repository;

    public PersonaRolService(PersonaRolCrudRepository repository) {
        this.repository = repository;
    }

    public List<PersonaRolEntity> getAll() {
        return repository.findAll();
    }

    public Optional<PersonaRolEntity> getById(Long id) {
        return repository.findById(id);
    }

    public PersonaRolEntity save(PersonaRolEntity personaRol) {
        return repository.save(personaRol);
    }

    public PersonaRolEntity update(Long id, PersonaRolEntity personaRol) {
        return repository.findById(id).map(existing -> {
            existing.setPersona(personaRol.getPersona());
            existing.setRol(personaRol.getRol());
            existing.setActivo(personaRol.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("PersonaRol no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
