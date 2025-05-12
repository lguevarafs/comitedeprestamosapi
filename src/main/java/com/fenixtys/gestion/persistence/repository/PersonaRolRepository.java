package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.PersonaRolCrudRepository;
import com.fenixtys.gestion.persistence.entity.PersonaRol;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class PersonaRolRepository {
    private PersonaRolCrudRepository personaRolCrudRepository;

    public List<PersonaRol> findAll() {
        return (List<PersonaRol>) personaRolCrudRepository.findAll();
    }

    public Optional<List<PersonaRol>> findDisponibles() {
        return personaRolCrudRepository.findByPrlActivo(true);
    }

    public Optional<PersonaRol> findById(Long id) {
        return personaRolCrudRepository.findById(id);
    }

    public PersonaRol save(PersonaRol personaRol) {
        return personaRolCrudRepository.save(personaRol);
    }

}
