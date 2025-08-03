package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Persona;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PersonaCrudRepository extends JpaRepository<Persona, Long> {
    List<Persona> findByActivo(Boolean activo);
    Persona findByEmail(String email);
}
