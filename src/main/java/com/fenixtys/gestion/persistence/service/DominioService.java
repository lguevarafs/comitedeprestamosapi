package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DominioCrudRepository;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DominioService {

    private final DominioCrudRepository repository;

    public DominioService(DominioCrudRepository repository) {
        this.repository = repository;
    }

    public List<DominioEntity> getAll() {
        return repository.findAll();
    }

    public Optional<DominioEntity> getById(Long id) {
        return repository.findById(id);
    }

    public DominioEntity save(DominioEntity dominio) {
        return repository.save(dominio);
    }

    public DominioEntity update(Long id, DominioEntity dominio) {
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
    
    public List<DominioEntity> buscarPorAgrupador(String agrupador) {
        return repository.findByAgrupador(agrupador);
    }
}
