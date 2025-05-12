package com.fenixtys.gestion.persistence.crud;

import java.util.List;
import java.util.Optional;
import org.springframework.data.repository.CrudRepository;
import com.fenixtys.gestion.persistence.entity.Dominio;

public interface DominioCrudRepository extends CrudRepository<Dominio, Long> {

        Optional<List<Dominio>> findByDomActivo(boolean b);

}
