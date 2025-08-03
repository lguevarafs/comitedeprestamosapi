package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.Persona;
import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface SeguridadPersonaRepository extends JpaRepository<SeguridadPersona, Long> {

    // Consulta usando email de Persona y validando que ambas entidades estén activas
    Optional<SeguridadPersona> findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(String email);
    Optional<SeguridadPersona> findByPersonaAndActivoTrue(Persona persona);
}
