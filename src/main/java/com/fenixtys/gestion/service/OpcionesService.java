package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Opciones;
import com.fenixtys.gestion.persistence.repository.OpcionesRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class OpcionesService {

    private final OpcionesRepository opcionesRepository;

    @Autowired
    public OpcionesService(OpcionesRepository opcionesRepository) {
        this.opcionesRepository = opcionesRepository;
    }

    public List<Opciones> getAll() {
        return opcionesRepository.findAll();
    }

    public Optional<List<Opciones>> getDisponibles() {
        return opcionesRepository.findDisponibles();
    }

    public Optional<Opciones> getById(Long id) {
        return opcionesRepository.findById(id);
    }

    public Opciones save(Opciones opciones) {
        return opcionesRepository.save(opciones);
    }
}
