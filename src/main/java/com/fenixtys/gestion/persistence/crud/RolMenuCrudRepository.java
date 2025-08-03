package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.RolMenu;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface RolMenuCrudRepository extends JpaRepository<RolMenu, Long> {
    List<RolMenu> findByActivo(Boolean activo);
}
