package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PersonaRolCrudRepository extends JpaRepository<PersonaRolEntity, Long> {
    List<PersonaRolEntity> findByActivo(Boolean activo);
}
