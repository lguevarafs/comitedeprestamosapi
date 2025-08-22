package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

@Repository
public interface ProyectoSeguimientoRepository
        extends JpaRepository<ProyectoSeguimientoEntity, Long>,
                JpaSpecificationExecutor<ProyectoSeguimientoEntity> {

    // Búsquedas básicas
    List<ProyectoSeguimientoEntity> findByActivo(Boolean activo);
    List<ProyectoSeguimientoEntity> findByActivoTrue();
    Page<ProyectoSeguimientoEntity> findAllByActivoTrue(Pageable pageable);

    // Por proyecto/persona (usando los campos simples)
    List<ProyectoSeguimientoEntity> findByIdPry(Long idPry);
    List<ProyectoSeguimientoEntity> findByIdPryAndActivo(Long idPry, Boolean activo);
    List<ProyectoSeguimientoEntity> findByIdPer(Long idPer);

    // Por relación ManyToOne (si quieres navegar por la entidad relacionada)
    List<ProyectoSeguimientoEntity> findByProyecto_Id(Long proyectoId);
    List<ProyectoSeguimientoEntity> findByProyecto_IdAndActivoTrue(Long proyectoId);

    // Por fechas
    List<ProyectoSeguimientoEntity> findByFechaCreacionBetween(LocalDateTime from, LocalDateTime to);
    List<ProyectoSeguimientoEntity> findByFechaModificacionBetween(LocalDateTime from, LocalDateTime to);

    
    boolean existsByIdPryAndActivoTrue(Long idPry);
}
