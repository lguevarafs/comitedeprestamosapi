package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProyectoCrudRepository extends JpaRepository<ProyectoEntity, Long> {
    List<ProyectoEntity> findByActivo(Boolean activo);
}
