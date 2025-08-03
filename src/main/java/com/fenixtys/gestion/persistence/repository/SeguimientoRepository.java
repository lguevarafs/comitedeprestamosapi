package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.Seguimiento;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SeguimientoRepository extends JpaRepository<Seguimiento, Long> {
    List<Seguimiento> findByPersona_Id(Long personaId);
    List<Seguimiento> findByDocumento_Id(Long documentoId);
}
