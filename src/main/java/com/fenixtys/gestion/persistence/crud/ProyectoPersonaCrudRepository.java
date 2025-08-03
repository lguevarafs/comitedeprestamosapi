package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProyectoPersonaCrudRepository extends JpaRepository<ProyectoPersonaEntity, Long> {
    List<ProyectoPersonaEntity> findByActivo(Boolean activo);
}
