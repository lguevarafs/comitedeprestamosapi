package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.Documento;
import com.fenixtys.gestion.persistence.service.DocumentoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/documentos")
public class DocumentoController {

    private final DocumentoService service;

    public DocumentoController(DocumentoService service) {
        this.service = service;
    }

    @GetMapping
    public List<Documento> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Documento> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Documento create(@RequestBody Documento documento) {
        return service.save(documento);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Documento> update(@PathVariable Long id, @RequestBody Documento documento) {
        return ResponseEntity.ok(service.update(id, documento));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
