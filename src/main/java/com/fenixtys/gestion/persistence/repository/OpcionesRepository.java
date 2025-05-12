package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.OpcionesCrudRepository;
import com.fenixtys.gestion.persistence.entity.Opciones;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class OpcionesRepository {
    private OpcionesCrudRepository opcionesCrudRepository;

    public List<Opciones> findAll() {
        return (List<Opciones>) opcionesCrudRepository.findAll();
    }

    public Optional<List<Opciones>> findDisponibles() {
        return opcionesCrudRepository.findByOpsActivo(true);
    }

    public Optional<Opciones> findById(Long id) {
        return opcionesCrudRepository.findById(id);
    }

    public Opciones save(Opciones opciones) {
        return opcionesCrudRepository.save(opciones);
    }

}
