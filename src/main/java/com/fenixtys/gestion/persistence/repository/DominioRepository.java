package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.DominioEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DominioRepository extends JpaRepository<DominioEntity, Long> {
}
