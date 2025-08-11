package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PersonaRolRepository extends JpaRepository<PersonaRolEntity, Long> {
    
      // Buscar todos los roles de una persona por su ID
    List<PersonaRolEntity> findByPersonaId(Long personaId);

    // Buscar si una persona tiene un rol específico (por ID de rol)
    Optional<PersonaRolEntity> findByPersonaIdAndRolId(Long personaId, Long rolId);

    // Buscar roles activos de una persona
    List<PersonaRolEntity> findByPersonaIdAndActivoTrue(Long personaId);

    // Contar cuántos roles tiene una persona
    long countByPersonaId(Long personaId);
    
}
