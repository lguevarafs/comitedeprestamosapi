package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface SeguridadPersonaRepository extends JpaRepository<SeguridadPersonaEntity, Long> {

    // Consulta usando email de Persona y validando que ambas entidades estén activas
    Optional<SeguridadPersonaEntity> findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(String email);
    Optional<SeguridadPersonaEntity> findByPersonaAndActivoTrue(PersonaEntity persona);
}
