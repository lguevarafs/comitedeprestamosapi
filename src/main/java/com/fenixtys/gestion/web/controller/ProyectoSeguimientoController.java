package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import com.fenixtys.gestion.persistence.service.ProyectoSeguimientoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/proyectoseguimiento")
public class ProyectoSeguimientoController {

    private final ProyectoSeguimientoService service;

    public ProyectoSeguimientoController(ProyectoSeguimientoService service) {
        this.service = service;
    }

    @GetMapping
    public List<ProyectoSeguimientoEntity> listar() {
        return service.listar();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProyectoSeguimientoEntity> obtenerPorId(@PathVariable Long id) {
        return service.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/proyecto/{proyectoId}")
    public List<ProyectoSeguimientoEntity> obtenerPorProyecto(@PathVariable Long proyectoId) {
        return service.obtenerPorProyecto(proyectoId);
    }

    @PostMapping
    public ResponseEntity<ProyectoSeguimientoEntity> crear(@RequestBody ProyectoSeguimientoEntity entity) {
        return ResponseEntity.ok(service.guardar(entity));
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProyectoSeguimientoEntity> actualizar(@PathVariable Long id, @RequestBody ProyectoSeguimientoEntity entity) {
        return ResponseEntity.ok(service.actualizar(id, entity));
    }

/*    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        service.eliminar(id);
        return ResponseEntity.noContent().build();
    }*/
}
