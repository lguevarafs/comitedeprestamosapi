package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.DetalleVenta;

public interface DetalleVentaCrudRepository extends CrudRepository<DetalleVenta, Long> {
    Optional<List<DetalleVenta>> findByDvnActivo(boolean b);

}
