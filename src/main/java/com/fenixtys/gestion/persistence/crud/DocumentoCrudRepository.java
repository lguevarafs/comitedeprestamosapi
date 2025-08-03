package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DocumentoCrudRepository extends JpaRepository<DocumentoEntity, Long> {
    List<DocumentoEntity> findByActivo(Boolean activo);
}
