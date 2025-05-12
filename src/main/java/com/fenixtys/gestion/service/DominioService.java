package com.fenixtys.gestion.service;

import com.fenixtys.gestion.persistence.entity.Dominio;
import com.fenixtys.gestion.persistence.repository.DominioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DominioService {

    private final DominioRepository dominioRepository;

    @Autowired
    public DominioService(DominioRepository dominioRepository) {
        this.dominioRepository = dominioRepository;
    }

    public List<Dominio> getAll() {
        return dominioRepository.findAll();
    }

    public Optional<List<Dominio>> getDisponibles() {
        return dominioRepository.findDisponibles();
    }

    public Optional<Dominio> getById(Long id) {
        return dominioRepository.findById(id);
    }

    public Dominio save(Dominio dominio) {
        return dominioRepository.save(dominio);
    }
}
