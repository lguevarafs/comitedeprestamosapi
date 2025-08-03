package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.ProyectoPersona;
import com.fenixtys.gestion.persistence.service.ProyectoPersonaService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/proyecto-persona")
public class ProyectoPersonaController {

    private final ProyectoPersonaService service;

    public ProyectoPersonaController(ProyectoPersonaService service) {
        this.service = service;
    }

    @GetMapping
    public List<ProyectoPersona> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProyectoPersona> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ProyectoPersona create(@RequestBody ProyectoPersona proyectoPersona) {
        return service.save(proyectoPersona);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProyectoPersona> update(@PathVariable Long id, @RequestBody ProyectoPersona proyectoPersona) {
        return ResponseEntity.ok(service.update(id, proyectoPersona));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
