package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;
import com.fenixtys.gestion.persistence.entity.Opciones;

public interface OpcionesCrudRepository extends CrudRepository<Opciones, Long> {
    Optional<List<Opciones>> findByOpsActivo(boolean b);
}
