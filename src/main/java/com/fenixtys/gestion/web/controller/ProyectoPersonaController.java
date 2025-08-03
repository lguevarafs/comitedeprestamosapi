package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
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
    public List<ProyectoPersonaEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProyectoPersonaEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ProyectoPersonaEntity create(@RequestBody ProyectoPersonaEntity proyectoPersona) {
        return service.save(proyectoPersona);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProyectoPersonaEntity> update(@PathVariable Long id, @RequestBody ProyectoPersonaEntity proyectoPersona) {
        return ResponseEntity.ok(service.update(id, proyectoPersona));
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
     */
}
