package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.OpcionesEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OpcionesRepository extends JpaRepository<OpcionesEntity, Long> {
}
