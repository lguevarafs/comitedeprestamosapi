package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.Persona;
import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PersonaRepository extends JpaRepository<Persona, Long> {
     Optional<Persona> findByEmailAndActivoTrue(String email);
     
     
}
