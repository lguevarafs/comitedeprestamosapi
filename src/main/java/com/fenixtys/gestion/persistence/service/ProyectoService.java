package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoCrudRepository;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProyectoService {

    private final ProyectoCrudRepository repository;
    

    public ProyectoService(ProyectoCrudRepository repository) {
        this.repository = repository;
    }

    public List<ProyectoEntity> getAll() {
        return repository.findAll();
    }

    public Optional<ProyectoEntity> getById(Long id) {
        return repository.findById(id);
    }

    public ProyectoEntity save(ProyectoEntity proyecto) {
        return repository.save(proyecto);
    }

    public ProyectoEntity update(Long id, ProyectoEntity proyecto) {
        return repository.findById(id).map(existing -> {
            existing.setNombres(proyecto.getNombres());
            existing.setPadre(proyecto.getPadre());
            existing.setActivo(proyecto.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Proyecto no encontrado"));
    }

/*    public void delete(Long id) {
        repository.deleteById(id);
    }
*/
}
