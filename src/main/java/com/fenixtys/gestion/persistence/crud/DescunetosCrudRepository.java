package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.fenixtys.gestion.persistence.entity.Descuentos;

public interface DescunetosCrudRepository extends CrudRepository<Descuentos, Long> {

    Optional<List<Descuentos>> findByDscActivo(boolean b);
}
