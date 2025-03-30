package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.Venta;

public interface VentaCrudRepository extends CrudRepository<Venta, Long> {
    Optional<List<Venta>> findByVenActivo(boolean b);

}
