package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import com.fenixtys.gestion.persistence.service.ProyectoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/proyectos")
public class ProyectoController {

    private final ProyectoService service;

    public ProyectoController(ProyectoService service) {
        this.service = service;
    }

    @GetMapping
    public List<ProyectoEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProyectoEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ProyectoEntity create(@RequestBody ProyectoEntity proyecto) {
        return service.save(proyecto);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProyectoEntity> update(@PathVariable Long id, @RequestBody ProyectoEntity proyecto) {
        return ResponseEntity.ok(service.update(id, proyecto));
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
    */
}
