package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.FlujoAprobacionCrudRepository;
import com.fenixtys.gestion.persistence.entity.FlujoAprobacionEntity;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class FlujoAprobacionRepository {

    private final FlujoAprobacionCrudRepository crud;

    public FlujoAprobacionRepository(FlujoAprobacionCrudRepository crud) {
        this.crud = crud;
    }

    public List<FlujoAprobacionEntity> getAll() {
        return (List<FlujoAprobacionEntity>) crud.findAll();
    }

    public Optional<FlujoAprobacionEntity> getById(Long id) {
        return crud.findById(id);
    }

    public List<FlujoAprobacionEntity> getByDocumento(Long docId) {
        return crud.findByDocumento_Id(docId);
    }

    public FlujoAprobacionEntity save(FlujoAprobacionEntity entity) {
        return crud.save(entity);
    }

    public void delete(Long id) {
        crud.deleteById(id);
    }
}
