package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Persona;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PersonaService {

    private final PersonaRepository personaRepository;

    @Autowired
    public PersonaService(PersonaRepository personaRepository) {
        this.personaRepository = personaRepository;
    }

    public List<Persona> getAll() {
        return personaRepository.findAll();
    }

    public Optional<List<Persona>> getDisponibles() {
        return personaRepository.findDisponibles();
    }

    public Optional<Persona> getById(Long id) {
        return personaRepository.findById(id);
    }

    public Persona save(Persona persona) {
        return personaRepository.save(persona);
    }
}
