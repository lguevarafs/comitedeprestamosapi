package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.PersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.Persona;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PersonaService {

    private final PersonaCrudRepository repository;

    public PersonaService(PersonaCrudRepository repository) {
        this.repository = repository;
    }

    public List<Persona> getAll() {
        return repository.findAll();
    }

    public Optional<Persona> getById(Long id) {
        return repository.findById(id);
    }

    public Persona save(Persona persona) {
        return repository.save(persona);
    }

    public Persona update(Long id, Persona persona) {
        return repository.findById(id).map(existing -> {
            existing.setNombres(persona.getNombres());
            existing.setApellidos(persona.getApellidos());
            existing.setTipoDocumento(persona.getTipoDocumento());
            existing.setNumeroDocumento(persona.getNumeroDocumento());
            existing.setEmail(persona.getEmail());
            existing.setActivo(persona.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Persona no encontrada"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
