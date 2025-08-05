package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.DominioEntity;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DominioRepository extends JpaRepository<DominioEntity, Long> {
    // Buscar por agrupador exacto
    List<DominioEntity> findByAgrupador(String agrupador);
    // Si necesitas búsqueda parcial o insensible a mayúsculas
    List<DominioEntity> findByAgrupadorIgnoreCaseContaining(String agrupador);
    
}
