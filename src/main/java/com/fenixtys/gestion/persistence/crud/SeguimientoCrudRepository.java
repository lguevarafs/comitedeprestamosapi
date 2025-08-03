package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Seguimiento;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SeguimientoCrudRepository extends JpaRepository<Seguimiento, Long> {
    List<Seguimiento> findByActivo(Boolean activo);
}
