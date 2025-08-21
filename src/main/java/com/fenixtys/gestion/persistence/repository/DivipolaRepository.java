// src/main/java/com/fenixtys/gestion/persistence/repository/DivipolaRepository.java
package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface DivipolaRepository extends JpaRepository<DivipolaEntity, Long> {
    
    

    @Query("""
        select distinct new com.fenixtys.gestion.persistence.dto.DepartamentoDTO(
            d.codigoDepartamento,
            d.nombreDepartamento
        )
        from DivipolaEntity d
        order by d.nombreDepartamento
    """)
    List<DepartamentoDTO> findDistinctDepartamentos();

    @Query("""
        select distinct d.codigoMunicipio, d.nombreMunicipio
        from DivipolaEntity d
        where (:codigoDepartamento is null or d.codigoDepartamento = :codigoDepartamento)
        order by d.nombreMunicipio
    """)
    List<Object[]> findDistinctMunicipiosByDepartamento(String codigoDepartamento);

    @Query("""
        select distinct d.codigoMunicipio, d.nombreMunicipio
        from DivipolaEntity d
        where (:codigoDepartamento is null or d.codigoDepartamento = :codigoDepartamento)
          and (coalesce(:filtro, '') = '' 
               or lower(d.nombreMunicipio) like lower(concat('%', :filtro, '%')) 
               or lower(d.codigoMunicipio) like lower(concat('%', :filtro, '%')))
        order by d.nombreMunicipio
    """)
    List<Object[]> findFilteredMunicipiosByDepartamentoNombreCodigo(String codigoDepartamento, String filtro);
}
