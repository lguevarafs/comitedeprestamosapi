package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.SeguridadPersona;

public interface SeguridadPersonaCrudRepository extends CrudRepository<SeguridadPersona, Long> {
    Optional<List<SeguridadPersona>> findBySegActivo(boolean b);

    Optional<List<SeguridadPersona>> findBySegIdPersonaAndSegActivo(Long segIdPersona, boolean b);
}
