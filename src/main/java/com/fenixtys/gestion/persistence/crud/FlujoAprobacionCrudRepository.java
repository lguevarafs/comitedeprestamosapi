package com.fenixtys.gestion.persistence.crud;

import com.fenixtys.gestion.persistence.entity.FlujoAprobacionEntity;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface FlujoAprobacionCrudRepository extends CrudRepository<FlujoAprobacionEntity, Long> {
    List<FlujoAprobacionEntity> findByDocumento_Id(Long docId);
}
