package com.fenixtys.gestion.persistence.repository;

import com.fenixtys.gestion.persistence.crud.ProyectoSeguimientoCrudRepository;
import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class ProyectoSeguimientoRepository {

    private final ProyectoSeguimientoCrudRepository crud;

    public ProyectoSeguimientoRepository(ProyectoSeguimientoCrudRepository crud) {
        this.crud = crud;
    }

    public List<ProyectoSeguimientoEntity> getAll() {
        return (List<ProyectoSeguimientoEntity>) crud.findAll();
    }

    public Optional<ProyectoSeguimientoEntity> getById(Long id) {
        return crud.findById(id);
    }

    public List<ProyectoSeguimientoEntity> getByProyecto(Long proyectoId) {
        return crud.findByProyecto_Id(proyectoId);
    }

    public ProyectoSeguimientoEntity save(ProyectoSeguimientoEntity entity) {
        return crud.save(entity);
    }

    public void delete(Long id) {
        crud.deleteById(id);
    }
}
