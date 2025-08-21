package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.dto.ProyectoDTO;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import org.springframework.data.domain.Page;          // ✅ correcto
import org.springframework.data.domain.Pageable;      // ✅ correcto
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface ProyectoCrudRepository extends JpaRepository<ProyectoEntity, Long> {

    List<ProyectoEntity> findByActivo(Boolean activo);

    // Exacto por nombre (case-insensitive) y activo=true
    List<ProyectoEntity> findByActivoTrueAndNombresIgnoreCase(String nombres);

    // Contiene en el nombre (case-insensitive) y activo=true
    List<ProyectoEntity> findByActivoTrueAndNombresContainingIgnoreCase(String fragmento);

    // Versión paginada
    Page<ProyectoEntity> findByActivoTrueAndNombresContainingIgnoreCase(String fragmento, Pageable pageable);

    // Búsqueda flexible por varios campos (JPQL) + paginación
    @Query("""
        select p
        from ProyectoEntity p
        where (:q is null or
               lower(p.nombres) like lower(concat('%', :q, '%')) or
               lower(p.entidadCompetenteDetallado) like lower(concat('%', :q, '%')) or
               lower(p.ejeTema) like lower(concat('%', :q, '%')))
          and (:activo is null or p.activo = :activo)
    """)
    Page<ProyectoEntity> search(@Param("q") String q,
                                @Param("activo") Boolean activo,
                                Pageable pageable);
    
    
    // ---------- NUEVO: retornar DTO ----------
    @Query("""
        select new com.fenixtys.gestion.persistence.dto.ProyectoDTO(
            p.id,
            p.padre,
            p.nombres,
            eg.id,
            rs.id,
            c.id,
            p.ejeTema,
            p.entidadCompetenteDetallado,
            co.id,
            p.valorPresupuestal,
            p.fecha,
            p.activo
        )
        from ProyectoEntity p
        left join p.entidadCompetenteGeneral eg
        left join p.responsableSeguimiento rs
        left join p.ciudad c
        left join p.coordinacion co
        """)
    List<ProyectoDTO> findAllAsDto();

    @Query("""
        select new com.fenixtys.gestion.persistence.dto.ProyectoDTO(
            p.id,
            p.padre,
            p.nombres,
            eg.id,
            rs.id,
            c.id,
            p.ejeTema,
            p.entidadCompetenteDetallado,
            co.id,
            p.valorPresupuestal,
            p.fecha,
            p.activo
        )
        from ProyectoEntity p
        left join p.entidadCompetenteGeneral eg
        left join p.responsableSeguimiento rs
        left join p.ciudad c
        left join p.coordinacion co
        where p.id = :id
        """)
    Optional<ProyectoDTO> findDtoById(@Param("id") Long id);

    @Query("""
        select new com.fenixtys.gestion.persistence.dto.ProyectoDTO(
            p.id,
            p.padre,
            p.nombres,
            eg.id,
            rs.id,
            c.id,
            p.ejeTema,
            p.entidadCompetenteDetallado,
            co.id,
            p.valorPresupuestal,
            p.fecha,
            p.activo
        )
        from ProyectoEntity p
        left join p.entidadCompetenteGeneral eg
        left join p.responsableSeguimiento rs
        left join p.ciudad c
        left join p.coordinacion co
        where (:q is null or
               lower(p.nombres) like lower(concat('%', :q, '%')) or
               lower(p.entidadCompetenteDetallado) like lower(concat('%', :q, '%')) or
               lower(p.ejeTema) like lower(concat('%', :q, '%')))
          and (:activo is null or p.activo = :activo)
        """)
    Page<ProyectoDTO> searchDto(@Param("q") String q,
                                @Param("activo") Boolean activo,
                                Pageable pageable);
    
    
}
