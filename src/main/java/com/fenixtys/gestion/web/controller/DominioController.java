package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.service.DominioService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/dominios")
public class DominioController {

    private final DominioService service;

    public DominioController(DominioService service) {
        this.service = service;
    }

    @GetMapping
    public List<DominioEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<DominioEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public DominioEntity create(@RequestBody DominioEntity dominio) {
        return service.save(dominio);
    }

    @PutMapping("/{id}")
    public ResponseEntity<DominioEntity> update(@PathVariable Long id, @RequestBody DominioEntity dominio) {
        return ResponseEntity.ok(service.update(id, dominio));
    }
    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
    */
    
    @GetMapping("/dominios/agrupador/{agrupador}")
    public ResponseEntity<List<DominioEntity>> getByAgrupador(@PathVariable String agrupador) {
        List<DominioEntity> dominios = service.buscarPorAgrupador(agrupador);
        return ResponseEntity.ok(dominios);
    }
}
