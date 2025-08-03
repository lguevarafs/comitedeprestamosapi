package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PersonaRepository extends JpaRepository<PersonaEntity, Long> {
     Optional<PersonaEntity> findByEmailAndActivoTrue(String email);
     
     
}
