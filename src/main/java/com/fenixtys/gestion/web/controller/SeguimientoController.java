package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Seguimiento;
import com.fenixtys.gestion.persistence.service.SeguimientoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.util.List;

@RestController
@RequestMapping("/api/seguimientos")
public class SeguimientoController {

    private final SeguimientoService seguimientoService;

    public SeguimientoController(SeguimientoService seguimientoService) {
        this.seguimientoService = seguimientoService;
    }

    // Crear un nuevo seguimiento
    @PostMapping
    public ResponseEntity<Seguimiento> crear(@RequestBody Seguimiento seguimiento) {
        Seguimiento guardado = seguimientoService.guardar(seguimiento);
        return ResponseEntity.created(URI.create("/api/seguimientos/" + guardado.getId())).body(guardado);
    }

    // Actualizar un seguimiento existente
    @PutMapping("/{id}")
    public ResponseEntity<Seguimiento> actualizar(@PathVariable Long id, @RequestBody Seguimiento seguimiento) {
        return seguimientoService.obtenerPorId(id)
                .map(existente -> {
                    seguimiento.setId(id);
                    Seguimiento actualizado = seguimientoService.guardar(seguimiento);
                    return ResponseEntity.ok(actualizado);
                })
                .orElse(ResponseEntity.notFound().build());
    }

    // Obtener todos los seguimientos
    @GetMapping
    public ResponseEntity<List<Seguimiento>> listarTodos() {
        return ResponseEntity.ok(seguimientoService.listarTodos());
    }

    // Obtener un seguimiento por ID
    @GetMapping("/{id}")
    public ResponseEntity<Seguimiento> obtenerPorId(@PathVariable Long id) {
        return seguimientoService.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    // Eliminar un seguimiento
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        return seguimientoService.obtenerPorId(id)
                .map(existente -> {
                    seguimientoService.eliminar(id);
                    return ResponseEntity.noContent().<Void>build();
                })
                .orElse(ResponseEntity.notFound().build());
    }

    // Buscar seguimientos por persona
    @GetMapping("/persona/{personaId}")
    public ResponseEntity<List<Seguimiento>> buscarPorPersona(@PathVariable Long personaId) {
        return ResponseEntity.ok(seguimientoService.buscarPorPersona(personaId));
    }

    // Buscar seguimientos por documento
    @GetMapping("/documento/{documentoId}")
    public ResponseEntity<List<Seguimiento>> buscarPorDocumento(@PathVariable Long documentoId) {
        return ResponseEntity.ok(seguimientoService.buscarPorDocumento(documentoId));
    }
}
