package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.SeguridadPersonaCrudRepository;
import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class SeguridadPersonaRepository {
    private SeguridadPersonaCrudRepository seguridadPersonaCrudRepository;

    public List<SeguridadPersona> findAll() {
        return (List<SeguridadPersona>) seguridadPersonaCrudRepository.findAll();
    }

    public Optional<List<SeguridadPersona>> findDisponibles() {
        return seguridadPersonaCrudRepository.findBySegActivo(true);
    }

    public Optional<List<SeguridadPersona>> findPersonaActivOptional(Long id) {
        return seguridadPersonaCrudRepository.findBySegIdPersonaAndSegActivo(id, true);
    }

    public Optional<SeguridadPersona> findById(Long id) {
        return seguridadPersonaCrudRepository.findById(id);
    }

    public SeguridadPersona save(SeguridadPersona seguridadPersona) {
        return seguridadPersonaCrudRepository.save(seguridadPersona);
    }

}
