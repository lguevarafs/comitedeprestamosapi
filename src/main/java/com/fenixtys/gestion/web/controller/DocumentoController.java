package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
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
    public List<DocumentoEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<DocumentoEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public DocumentoEntity create(@RequestBody DocumentoEntity documento) {
        return service.save(documento);
    }

    @PutMapping("/{id}")
    public ResponseEntity<DocumentoEntity> update(@PathVariable Long id, @RequestBody DocumentoEntity documento) {
        return ResponseEntity.ok(service.update(id, documento));
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
    */
}
