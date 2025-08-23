package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.dto.PersonaDTO;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;

public interface PersonaCrudRepository extends JpaRepository<PersonaEntity, Long> {
    List<PersonaEntity> findByActivo(Boolean activo);
    PersonaEntity findByEmail(String email);
    Page<PersonaEntity> findByActivo(Boolean activo, Pageable pageable);
    Page<PersonaEntity> findAll(Pageable pageable);


}
