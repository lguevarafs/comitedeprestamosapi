package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DominioCrudRepository;
import com.fenixtys.gestion.persistence.entity.Dominio;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DominioService {

    private final DominioCrudRepository repository;

    public DominioService(DominioCrudRepository repository) {
        this.repository = repository;
    }

    public List<Dominio> getAll() {
        return repository.findAll();
    }

    public Optional<Dominio> getById(Long id) {
        return repository.findById(id);
    }

    public Dominio save(Dominio dominio) {
        return repository.save(dominio);
    }

    public Dominio update(Long id, Dominio dominio) {
        return repository.findById(id).map(existing -> {
            existing.setAgrupador(dominio.getAgrupador());
            existing.setValor(dominio.getValor());
            existing.setActivo(dominio.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Dominio no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
