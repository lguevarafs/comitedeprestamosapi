package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.FlujoAprobacionEntity;
import com.fenixtys.gestion.persistence.service.FlujoAprobacionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/flujoaprobacion")
public class FlujoAprobacionController {

    private final FlujoAprobacionService service;

    public FlujoAprobacionController(FlujoAprobacionService service) {
        this.service = service;
    }

    @GetMapping
    public List<FlujoAprobacionEntity> listar() {
        return service.listar();
    }

    @GetMapping("/{id}")
    public ResponseEntity<FlujoAprobacionEntity> obtenerPorId(@PathVariable Long id) {
        return service.obtenerPorId(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/documento/{docId}")
    public List<FlujoAprobacionEntity> obtenerPorDocumento(@PathVariable Long docId) {
        return service.obtenerPorDocumento(docId);
    }

    @PostMapping
    public ResponseEntity<FlujoAprobacionEntity> crear(@RequestBody FlujoAprobacionEntity entity) {
        return ResponseEntity.ok(service.guardar(entity));
    }

    @PutMapping("/{id}")
    public ResponseEntity<FlujoAprobacionEntity> actualizar(@PathVariable Long id, @RequestBody FlujoAprobacionEntity entity) {
        return ResponseEntity.ok(service.actualizar(id, entity));
    }

/*    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminar(@PathVariable Long id) {
        service.eliminar(id);
        return ResponseEntity.noContent().build();
    }*/
}
