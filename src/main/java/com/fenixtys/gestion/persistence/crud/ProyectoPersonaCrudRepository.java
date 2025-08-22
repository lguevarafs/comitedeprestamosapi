package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ProyectoPersonaCrudRepository extends JpaRepository<ProyectoPersonaEntity, Long> {

    List<ProyectoPersonaEntity> findByActivo(Boolean activo);

    List<ProyectoPersonaEntity> findByPersona_IdAndActivo(Long personaId, Boolean activo);
    
        List<ProyectoPersonaEntity> findByProyecto_IdAndActivo(Long personaId, Boolean activo);

    Optional<ProyectoPersonaEntity> findByPersona_IdAndProyecto_Id(Long personaId, Long proyectoId);
}

