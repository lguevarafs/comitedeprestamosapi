package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Opciones;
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
    public List<Opciones> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Opciones> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Opciones create(@RequestBody Opciones opciones) {
        return service.save(opciones);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Opciones> update(@PathVariable Long id, @RequestBody Opciones opciones) {
        return ResponseEntity.ok(service.update(id, opciones));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
