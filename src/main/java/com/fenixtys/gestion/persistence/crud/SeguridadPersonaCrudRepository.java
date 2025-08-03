package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface SeguridadPersonaCrudRepository extends JpaRepository<SeguridadPersonaEntity, Long> {
    List<SeguridadPersonaEntity> findByActivo(Boolean activo);
    Optional<SeguridadPersonaEntity> findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(String email);
   
}
