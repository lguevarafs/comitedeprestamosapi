package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.Documento;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DocumentoCrudRepository extends JpaRepository<Documento, Long> {
    List<Documento> findByActivo(Boolean activo);
}
