package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.SeguridadPersona;
import com.fenixtys.gestion.service.SeguridadPersonaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/seguridad-persona")
public class SeguridadPersonaController {

    private final SeguridadPersonaService seguridadPersonaService;

    @Autowired
    public SeguridadPersonaController(SeguridadPersonaService seguridadPersonaService) {
        this.seguridadPersonaService = seguridadPersonaService;
    }

    @GetMapping
    public ResponseEntity<List<SeguridadPersona>> getAll() {
        return ResponseEntity.ok(seguridadPersonaService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<SeguridadPersona>> getDisponibles() {
        return seguridadPersonaService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/persona-activa/{idPersona}")
    public ResponseEntity<List<SeguridadPersona>> getPersonaActiva(@PathVariable Long idPersona) {
        return seguridadPersonaService.getPersonaActiva(idPersona)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<SeguridadPersona> getById(@PathVariable Long id) {
        return seguridadPersonaService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<SeguridadPersona> save(@RequestBody SeguridadPersona seguridadPersona) {
        return ResponseEntity.ok(seguridadPersonaService.save(seguridadPersona));
    }
}
