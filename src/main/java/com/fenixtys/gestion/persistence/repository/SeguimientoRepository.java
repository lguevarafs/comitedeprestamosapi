package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.SeguimientoEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SeguimientoRepository extends JpaRepository<SeguimientoEntity, Long> {
    List<SeguimientoEntity> findByPersona_Id(Long personaId);
    List<SeguimientoEntity> findByDocumento_Id(Long documentoId);
}
