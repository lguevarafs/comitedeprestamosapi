package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.RolMenu;

public interface RolMenuCrudRepository extends CrudRepository<RolMenu, Long> {
    Optional<List<RolMenu>> findByRmeActivo(boolean b);
}
