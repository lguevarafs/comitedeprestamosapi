package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Descuentos;
import com.fenixtys.gestion.service.DescuentosService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/descuentos")
public class DescuentosController {

    private final DescuentosService descuentosService;

    @Autowired
    public DescuentosController(DescuentosService descuentosService) {
        this.descuentosService = descuentosService;
    }

    @GetMapping
    public ResponseEntity<List<Descuentos>> getAll() {
        return ResponseEntity.ok(descuentosService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<Descuentos>> getDisponibles() {
        return descuentosService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Descuentos> getById(@PathVariable Long id) {
        return descuentosService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Descuentos> save(@RequestBody Descuentos descuento) {
        return ResponseEntity.ok(descuentosService.save(descuento));
    }
}
