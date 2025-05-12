package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Venta;
import com.fenixtys.gestion.service.VentaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/ventas")
public class VentaController {

    private final VentaService ventaService;

    @Autowired
    public VentaController(VentaService ventaService) {
        this.ventaService = ventaService;
    }

    @GetMapping
    public ResponseEntity<List<Venta>> getAll() {
        return ResponseEntity.ok(ventaService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<Venta>> getDisponibles() {
        return ventaService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Venta> getById(@PathVariable Long id) {
        return ventaService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    /************* ✨ Windsurf Command ⭐ *************/
    /**
     * Saves a new Venta entity.
     *
     * @param venta the Venta entity to be saved
     * @return ResponseEntity containing the saved Venta entity
     */

    /******* 1a66b828-d2a3-4c14-851a-5cb7a0baa053 *******/
    @PostMapping
    public ResponseEntity<Venta> save(@RequestBody Venta venta) {
        return ResponseEntity.ok(ventaService.save(venta));
    }
}
