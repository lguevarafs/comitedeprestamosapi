package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.SeguridadPersonaDTO;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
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
    public List<SeguridadPersonaEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<SeguridadPersonaEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public SeguridadPersonaEntity create(@RequestBody SeguridadPersonaEntity seguridadPersona) {
        return service.save(seguridadPersona);
    }

    @PutMapping("/{id}")
    public ResponseEntity<SeguridadPersonaEntity> update(@PathVariable Long id, @RequestBody SeguridadPersonaEntity seguridadPersona) {
        return ResponseEntity.ok(service.update(id, seguridadPersona));
    }
    
    
    @PostMapping("/creaclave")
    public SeguridadPersonaDTO crearClave(@RequestParam String email, @RequestParam String password) {
        return service.crearUsuarioConPassword(email, password);
    }
    
    
    @PostMapping("/actualizaclave")
    public SeguridadPersonaDTO actualaizaClave(@RequestParam String email, @RequestParam String password) {
        return service.actualizaUsuarioConPassword(email, password);
    }
    
/*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
*/
    
}
