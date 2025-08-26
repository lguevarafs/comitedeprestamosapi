package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface DocumentoCrudRepository extends JpaRepository<DocumentoEntity, Long> {
    List<DocumentoEntity> findByActivo(Boolean activo);
    // 🔍 Buscar por ID de proyecto (usando la relación)
    List<DocumentoEntity> findByProyectoId(Long proyectoId);
    
    // 🔍 Buscar por ID de tipo (usando la relación)
    List<DocumentoEntity> findByTipoId(Long tipoId);
    
    // 🔍 Buscar por ID de proyecto y activo
    List<DocumentoEntity> findByProyectoIdAndActivo(Long proyectoId, Boolean activo);
    
    // 🔍 Buscar por ID de tipo y activo
    List<DocumentoEntity> findByTipoIdAndActivo(Long tipoId, Boolean activo);
    
    // 🔍 Buscar por ID de proyecto y ID de tipo
    List<DocumentoEntity> findByProyectoIdAndTipoId(Long proyectoId, Long tipoId);
    
    // 🔍 Buscar por ID de proyecto, ID de tipo y activo
    List<DocumentoEntity> findByProyectoIdAndTipoIdAndActivo(Long proyectoId, Long tipoId, Boolean activo);

    // 🔍 Buscar documentos aprobados por proyecto
    List<DocumentoEntity> findByProyectoIdAndAprobado(Long proyectoId, Boolean aprobado);
    
    // 🔍 Buscar documentos aprobados por tipo
    List<DocumentoEntity> findByTipoIdAndAprobado(Long tipoId, Boolean aprobado);

    // 📊 Consulta personalizada con JPQL
    @Query("SELECT d FROM DocumentoEntity d WHERE d.proyecto.id = :proyectoId AND d.activo = true")
    List<DocumentoEntity> findActivosByProyectoId(@Param("proyectoId") Long proyectoId);
    
     // --- Con @Query (solo false) ---
    @Query("SELECT d FROM DocumentoEntity d WHERE d.proyecto.id = :proyectoId AND d.aprobado = false")
    List<DocumentoEntity> findNoAprobadosByProyectoId(@Param("proyectoId") Long proyectoId);
    
    
    @Query("""
        SELECT d
        FROM DocumentoEntity d
        JOIN FETCH d.proyecto p
        WHERE p.id = :proyectoId AND d.aprobado = false
    """)
   List<DocumentoEntity> findNoAprobadosByProyectoIdFetch(@Param("proyectoId") Long proyectoId);
    

    @Query("SELECT d FROM DocumentoEntity d WHERE  d.aprobado = false")
    List<DocumentoEntity> findNoAprobados();

    
        
    @Query("""
        SELECT d
        FROM DocumentoEntity d
        JOIN FETCH d.proyecto p
        WHERE  d.aprobado = false
    """)
   List<DocumentoEntity> findNoAprobadosByProyectoIdFetch();

    
    
    @Query("SELECT d FROM DocumentoEntity d WHERE d.tipo.id = :tipoId AND d.activo = true")
    List<DocumentoEntity> findActivosByTipoId(@Param("tipoId") Long tipoId);

    // 📊 Consulta con JOIN explícito
    @Query("SELECT d FROM DocumentoEntity d JOIN d.proyecto p WHERE p.id = :proyectoId")
    List<DocumentoEntity> findByProyectoIdWithJoin(@Param("proyectoId") Long proyectoId);
    
    @Query("SELECT d FROM DocumentoEntity d JOIN d.tipo t WHERE t.id = :tipoId")
    List<DocumentoEntity> findByTipoIdWithJoin(@Param("tipoId") Long tipoId);

    // 📊 Consulta que retorna solo algunos campos (proyección)
    @Query("SELECT d.id, d.descripcion, d.fechaCreacion FROM DocumentoEntity d WHERE d.proyecto.id = :proyectoId")
    List<Object[]> findBasicInfoByProyectoId(@Param("proyectoId") Long proyectoId);
}
