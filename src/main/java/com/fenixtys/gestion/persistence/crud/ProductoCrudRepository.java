package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.Producto;

public interface ProductoCrudRepository extends CrudRepository<Producto, Long> {

    Optional<List<Producto>> findByProActivo(boolean b);

}
