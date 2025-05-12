package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Dominio;
import com.fenixtys.gestion.service.DominioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/dominios")
public class DominioController {

    private final DominioService dominioService;

    @Autowired
    public DominioController(DominioService dominioService) {
        this.dominioService = dominioService;
    }

    @GetMapping("/all")
    public ResponseEntity<List<Dominio>> getAll() {
        return ResponseEntity.ok(dominioService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<Dominio>> getDisponibles() {
        return dominioService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Dominio> getById(@PathVariable Long id) {
        return dominioService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Dominio> save(@RequestBody Dominio dominio) {
        return ResponseEntity.ok(dominioService.save(dominio));
    }
}
