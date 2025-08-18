package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProyectoRepository extends JpaRepository<ProyectoEntity, Long> {
    // por id de divipola (FK)
    List<ProyectoEntity> findByCiudadId(Long dvpId);

    // por código de municipio (campo de Divipola)
    List<ProyectoEntity> findByCiudad_CodigoMunicipio(String codigoMunicipio);

    // por código de departamento
    List<ProyectoEntity> findByCiudad_CodigoDepartamento(String codigoDepartamento);
}
