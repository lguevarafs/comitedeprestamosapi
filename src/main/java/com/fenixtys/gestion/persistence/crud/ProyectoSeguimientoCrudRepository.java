package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface ProyectoSeguimientoCrudRepository extends CrudRepository<ProyectoSeguimientoEntity, Long> {
    List<ProyectoSeguimientoEntity> findByProyecto_Id(Long proyectoId);
}
