package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import java.time.LocalDateTime;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.repository.CrudRepository;

import java.util.List;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ProyectoSeguimientoCrudRepository extends CrudRepository<ProyectoSeguimientoEntity, Long> {
    
    List<ProyectoSeguimientoEntity> findByActivo(Boolean activo);
    List<ProyectoSeguimientoEntity> findByActivoTrue();
    Page<ProyectoSeguimientoEntity> findAllByActivoTrue(Pageable pageable);
    List<ProyectoSeguimientoEntity> findByIdPry(Long idPry);
    List<ProyectoSeguimientoEntity> findByIdPryAndActivo(Long idPry, Boolean activo);
    List<ProyectoSeguimientoEntity> findByIdPer(Long idPer);
    List<ProyectoSeguimientoEntity> findByProyecto_Id(Long proyectoId);
    
    @Query("SELECT ps FROM ProyectoSeguimientoEntity ps WHERE ps.proyecto.id = :idProyecto")
    Page<ProyectoSeguimientoEntity> findByProyectoId(@Param("idProyecto") Long idProyecto, Pageable pageable);
    
    boolean existsByIdPryAndActivoTrue(Long idPry);
}
