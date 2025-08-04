package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.entity.FlujoAprobacionEntity;
import com.fenixtys.gestion.persistence.repository.FlujoAprobacionRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class FlujoAprobacionService {

    private final FlujoAprobacionRepository repository;

    public FlujoAprobacionService(FlujoAprobacionRepository repository) {
        this.repository = repository;
    }

    public List<FlujoAprobacionEntity> listar() {
        return repository.getAll();
    }

    public Optional<FlujoAprobacionEntity> obtenerPorId(Long id) {
        return repository.getById(id);
    }

    public List<FlujoAprobacionEntity> obtenerPorDocumento(Long docId) {
        return repository.getByDocumento(docId);
    }

    public FlujoAprobacionEntity guardar(FlujoAprobacionEntity entity) {
        return repository.save(entity);
    }

    public FlujoAprobacionEntity actualizar(Long id, FlujoAprobacionEntity entity) {
        return repository.getById(id).map(existing -> {
            existing.setEstado(entity.getEstado());
            existing.setDocumento(entity.getDocumento());
            existing.setPersona(entity.getPersona());
            existing.setObservacion(entity.getObservacion());
            existing.setActivo(entity.getActivo());
            existing.setFechaModificacion(java.time.LocalDateTime.now());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Registro no encontrado"));
    }

    public void eliminar(Long id) {
        repository.delete(id);
    }
}
