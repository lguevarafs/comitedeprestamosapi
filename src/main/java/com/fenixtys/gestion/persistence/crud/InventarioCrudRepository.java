package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;
import org.springframework.data.repository.CrudRepository;
import com.fenixtys.gestion.persistence.entity.Inventario;

public interface InventarioCrudRepository extends CrudRepository<Inventario, Long> {
    Optional<List<Inventario>> findByInvActivo(boolean b);
}
