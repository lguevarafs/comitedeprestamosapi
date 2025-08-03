package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.RolMenuEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface RolMenuCrudRepository extends JpaRepository<RolMenuEntity, Long> {
    List<RolMenuEntity> findByActivo(Boolean activo);
}
