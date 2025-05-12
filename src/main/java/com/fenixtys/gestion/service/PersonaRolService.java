package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.PersonaRol;
import com.fenixtys.gestion.persistence.repository.PersonaRolRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PersonaRolService {

    private final PersonaRolRepository personaRolRepository;

    @Autowired
    public PersonaRolService(PersonaRolRepository personaRolRepository) {
        this.personaRolRepository = personaRolRepository;
    }

    public List<PersonaRol> getAll() {
        return personaRolRepository.findAll();
    }

    public Optional<List<PersonaRol>> getDisponibles() {
        return personaRolRepository.findDisponibles();
    }

    public Optional<PersonaRol> getById(Long id) {
        return personaRolRepository.findById(id);
    }

    public PersonaRol save(PersonaRol personaRol) {
        return personaRolRepository.save(personaRol);
    }
}
