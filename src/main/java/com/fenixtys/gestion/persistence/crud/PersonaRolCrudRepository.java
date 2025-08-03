package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.PersonaRol;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PersonaRolCrudRepository extends JpaRepository<PersonaRol, Long> {
    List<PersonaRol> findByActivo(Boolean activo);
}
