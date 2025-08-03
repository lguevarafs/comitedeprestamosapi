package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Proyecto;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProyectoCrudRepository extends JpaRepository<Proyecto, Long> {
    List<Proyecto> findByActivo(Boolean activo);
}
