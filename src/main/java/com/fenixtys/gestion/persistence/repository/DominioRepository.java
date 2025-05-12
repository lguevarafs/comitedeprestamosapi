package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.DominioCrudRepository;
import com.fenixtys.gestion.persistence.entity.Dominio;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

@Repository
public class DominioRepository {
    private DominioCrudRepository dominioCrudRepository;

    public List<Dominio> findAll() {
        return (List<Dominio>) dominioCrudRepository.findAll();
    }

    public Optional<List<Dominio>> findDisponibles() {
        return dominioCrudRepository.findByDomActivo(true);
    }

    public Optional<Dominio> findById(Long id) {
        return dominioCrudRepository.findById(id);

    }

    public Dominio save(Dominio dominio) {
        return dominioCrudRepository.save(dominio);
    }

}
