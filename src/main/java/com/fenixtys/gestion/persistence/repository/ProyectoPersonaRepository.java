package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProyectoPersonaRepository extends JpaRepository<ProyectoPersonaEntity, Long> {
}
