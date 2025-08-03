package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.OpcionesEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OpcionesCrudRepository extends JpaRepository<OpcionesEntity, Long> {
    List<OpcionesEntity> findByActivo(Boolean activo);
}
