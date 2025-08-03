package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface SeguridadPersonaCrudRepository extends JpaRepository<SeguridadPersona, Long> {
    List<SeguridadPersona> findByActivo(Boolean activo);
    Optional<SeguridadPersona> findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(String email);
   
}
