package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.OpcionesEntity;
import com.fenixtys.gestion.persistence.service.OpcionesService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/opciones")
public class OpcionesController {

    private final OpcionesService service;

    public OpcionesController(OpcionesService service) {
        this.service = service;
    }

    @GetMapping
    public List<OpcionesEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<OpcionesEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public OpcionesEntity create(@RequestBody OpcionesEntity opciones) {
        return service.save(opciones);
    }

    @PutMapping("/{id}")
    public ResponseEntity<OpcionesEntity> update(@PathVariable Long id, @RequestBody OpcionesEntity opciones) {
        return ResponseEntity.ok(service.update(id, opciones));
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
    */
}
