package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.RolMenuEntity;
import com.fenixtys.gestion.persistence.service.RolMenuService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/rol-menu")
public class RolMenuController {

    private final RolMenuService service;

    public RolMenuController(RolMenuService service) {
        this.service = service;
    }

    @GetMapping
    public List<RolMenuEntity> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<RolMenuEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public RolMenuEntity create(@RequestBody RolMenuEntity rolMenu) {
        return service.save(rolMenu);
    }

    @PutMapping("/{id}")
    public ResponseEntity<RolMenuEntity> update(@PathVariable Long id, @RequestBody RolMenuEntity rolMenu) {
        return ResponseEntity.ok(service.update(id, rolMenu));
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
   */
}
