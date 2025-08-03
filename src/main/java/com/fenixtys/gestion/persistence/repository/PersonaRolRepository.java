package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.PersonaRol;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PersonaRolRepository extends JpaRepository<PersonaRol, Long> {
}
