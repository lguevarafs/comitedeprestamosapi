package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.PersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.Persona;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class PersonaRepository {
    private PersonaCrudRepository personaCrudRepository;

    public List<Persona> findAll() {
        return (List<Persona>) personaCrudRepository.findAll();
    }

    public Optional<List<Persona>> findDisponibles() {
        return personaCrudRepository.findByPerActivo(true);
    }

    public Optional<Persona> findById(Long id) {
        return personaCrudRepository.findById(id);
    }

    public Persona save(Persona persona) {
        return personaCrudRepository.save(persona);
    }

}
