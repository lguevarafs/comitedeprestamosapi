package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.DominioEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DominioCrudRepository extends JpaRepository<DominioEntity, Long> {
    List<DominioEntity> findByActivo(Boolean activo);
    List<DominioEntity> findByAgrupador(String agrupador);
}
