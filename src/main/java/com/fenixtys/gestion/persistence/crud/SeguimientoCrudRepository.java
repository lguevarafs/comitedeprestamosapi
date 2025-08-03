package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.SeguimientoEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SeguimientoCrudRepository extends JpaRepository<SeguimientoEntity, Long> {
    List<SeguimientoEntity> findByActivo(Boolean activo);
}
