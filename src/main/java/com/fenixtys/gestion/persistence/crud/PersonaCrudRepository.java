package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PersonaCrudRepository extends JpaRepository<PersonaEntity, Long> {
    List<PersonaEntity> findByActivo(Boolean activo);
    PersonaEntity findByEmail(String email);
}
