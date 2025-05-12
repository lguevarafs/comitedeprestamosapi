package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Opciones;
import com.fenixtys.gestion.service.OpcionesService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/opciones")
public class OpcionesController {

    private final OpcionesService opcionesService;

    @Autowired
    public OpcionesController(OpcionesService opcionesService) {
        this.opcionesService = opcionesService;
    }

    @GetMapping
    public ResponseEntity<List<Opciones>> getAll() {
        return ResponseEntity.ok(opcionesService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<Opciones>> getDisponibles() {
        return opcionesService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Opciones> getById(@PathVariable Long id) {
        return opcionesService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Opciones> save(@RequestBody Opciones opciones) {
        return ResponseEntity.ok(opcionesService.save(opciones));
    }
}
