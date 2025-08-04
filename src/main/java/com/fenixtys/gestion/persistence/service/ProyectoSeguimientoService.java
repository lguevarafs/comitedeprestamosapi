package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import com.fenixtys.gestion.persistence.repository.ProyectoSeguimientoRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProyectoSeguimientoService {

    private final ProyectoSeguimientoRepository repository;

    public ProyectoSeguimientoService(ProyectoSeguimientoRepository repository) {
        this.repository = repository;
    }

    public List<ProyectoSeguimientoEntity> listar() {
        return repository.getAll();
    }

    public Optional<ProyectoSeguimientoEntity> obtenerPorId(Long id) {
        return repository.getById(id);
    }

    public List<ProyectoSeguimientoEntity> obtenerPorProyecto(Long proyectoId) {
        return repository.getByProyecto(proyectoId);
    }

    public ProyectoSeguimientoEntity guardar(ProyectoSeguimientoEntity entity) {
        return repository.save(entity);
    }

    public ProyectoSeguimientoEntity actualizar(Long id, ProyectoSeguimientoEntity entity) {
        return repository.getById(id).map(existing -> {
            existing.setProyecto(entity.getProyecto());
            existing.setFechaSeguimiento(entity.getFechaSeguimiento());
            existing.setObservacion(entity.getObservacion());
            existing.setEstado(entity.getEstado());
            existing.setActivo(entity.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Registro no encontrado"));
    }

    public void eliminar(Long id) {
        repository.delete(id);
    }
}
