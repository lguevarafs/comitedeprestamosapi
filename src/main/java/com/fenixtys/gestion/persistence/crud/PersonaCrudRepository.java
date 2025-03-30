package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;
import org.springframework.data.repository.CrudRepository;
import com.fenixtys.gestion.persistence.entity.Persona;

public interface PersonaCrudRepository extends CrudRepository<Persona, Long> {
    Optional<List<Persona>> findByPerActivo(boolean b);
}
