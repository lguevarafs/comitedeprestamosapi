package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Opciones;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OpcionesCrudRepository extends JpaRepository<Opciones, Long> {
    List<Opciones> findByActivo(Boolean activo);
}
