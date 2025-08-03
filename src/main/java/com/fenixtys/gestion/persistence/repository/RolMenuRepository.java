package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.entity.RolMenuEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RolMenuRepository extends JpaRepository<RolMenuEntity, Long> {
}
