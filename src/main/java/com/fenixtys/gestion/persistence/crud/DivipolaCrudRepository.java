package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface DivipolaCrudRepository extends JpaRepository<DivipolaEntity, Long> {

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
        select distinct new com.fenixtys.gestion.persistence.dto.MunicipioDTO(d.id, d.codigoMunicipio, d.nombreMunicipio, d.codigoDepartamento,
                    d.nombreDepartamento, d.tipo, d.longitud, d.latitud
        )
        from DivipolaEntity d
        where (:codigoDepartamento is null or d.codigoDepartamento = :codigoDepartamento)
        order by d.nombreMunicipio
    """)
    List<MunicipioDTO> findDistinctAllMunicipios();

    

    @Query("""
        select distinct new com.fenixtys.gestion.persistence.dto.MunicipioDTO(d.id, d.codigoMunicipio, d.nombreMunicipio, d.codigoDepartamento,
                    d.nombreDepartamento , d.tipo, d.longitud, d.latitud
        )
        from DivipolaEntity d
        where (:codigoDepartamento is null or d.codigoDepartamento = :codigoDepartamento)
          and (
               coalesce(:filtro,'') = '' 
               or lower(d.nombreMunicipio) like lower(concat('%', :filtro, '%')) 
               or lower(d.codigoMunicipio) like lower(concat('%', :filtro, '%'))
          )
        order by d.nombreMunicipio
    """)
    List<MunicipioDTO> findFilteredMunicipiosByDepartamentoCodigoAsc(
            @Param("codigoDepartamento") String codigoDepartamento,
            @Param("filtro") String filtro);
    
    
    @Query("""
        select distinct new com.fenixtys.gestion.persistence.dto.MunicipioDTO(d.id, d.codigoMunicipio, d.nombreMunicipio, d.codigoDepartamento,
                    d.nombreDepartamento , d.tipo, d.longitud, d.latitud
        )
        from DivipolaEntity d
        where (:codigoDepartamento is null or d.codigoDepartamento = :codigoDepartamento)          
        order by d.nombreMunicipio
    """)
    List<MunicipioDTO> findFilteredMunicipiosByCodigoDepAsc(
            @Param("codigoDepartamento") String codigoDepartamento);
    

    // Método derivado ajustado a los nombres reales de la entidad
    
}
