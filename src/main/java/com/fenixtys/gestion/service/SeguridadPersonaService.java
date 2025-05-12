package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class SeguridadPersonaService {

    private final SeguridadPersonaRepository seguridadPersonaRepository;

    @Autowired
    public SeguridadPersonaService(SeguridadPersonaRepository seguridadPersonaRepository) {
        this.seguridadPersonaRepository = seguridadPersonaRepository;
    }

    public List<SeguridadPersona> getAll() {
        return seguridadPersonaRepository.findAll();
    }

    public Optional<List<SeguridadPersona>> getDisponibles() {
        return seguridadPersonaRepository.findDisponibles();
    }

    public Optional<List<SeguridadPersona>> getPersonaActiva(Long idPersona) {
        return seguridadPersonaRepository.findPersonaActivOptional(idPersona);
    }

    public Optional<SeguridadPersona> getById(Long id) {
        return seguridadPersonaRepository.findById(id);
    }

    public SeguridadPersona save(SeguridadPersona seguridadPersona) {
        return seguridadPersonaRepository.save(seguridadPersona);
    }
}
