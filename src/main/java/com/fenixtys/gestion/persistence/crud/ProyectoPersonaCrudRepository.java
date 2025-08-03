package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.ProyectoPersona;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProyectoPersonaCrudRepository extends JpaRepository<ProyectoPersona, Long> {
    List<ProyectoPersona> findByActivo(Boolean activo);
}
