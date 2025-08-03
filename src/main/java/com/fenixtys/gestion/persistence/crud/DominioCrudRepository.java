package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Dominio;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DominioCrudRepository extends JpaRepository<Dominio, Long> {
    List<Dominio> findByActivo(Boolean activo);
    List<Dominio> findByAgrupador(String agrupador);
}
