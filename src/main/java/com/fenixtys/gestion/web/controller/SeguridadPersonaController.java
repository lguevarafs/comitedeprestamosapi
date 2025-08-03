package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import com.fenixtys.gestion.persistence.service.SeguridadPersonaService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/seguridad-persona")
public class SeguridadPersonaController {

    private final SeguridadPersonaService service;

    public SeguridadPersonaController(SeguridadPersonaService service) {
        this.service = service;
    }

    @GetMapping
    public List<SeguridadPersona> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<SeguridadPersona> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public SeguridadPersona create(@RequestBody SeguridadPersona seguridadPersona) {
        return service.save(seguridadPersona);
    }

    @PutMapping("/{id}")
    public ResponseEntity<SeguridadPersona> update(@PathVariable Long id, @RequestBody SeguridadPersona seguridadPersona) {
        return ResponseEntity.ok(service.update(id, seguridadPersona));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
