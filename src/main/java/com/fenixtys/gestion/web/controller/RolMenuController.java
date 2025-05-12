package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.RolMenu;
import com.fenixtys.gestion.service.RolMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/rolmenu")
public class RolMenuController {

    private final RolMenuService rolMenuService;

    @Autowired
    public RolMenuController(RolMenuService rolMenuService) {
        this.rolMenuService = rolMenuService;
    }

    @GetMapping
    public ResponseEntity<List<RolMenu>> getAll() {
        return ResponseEntity.ok(rolMenuService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<RolMenu>> getDisponibles() {
        return rolMenuService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<RolMenu> getById(@PathVariable Long id) {
        return rolMenuService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<RolMenu> save(@RequestBody RolMenu rolMenu) {
        return ResponseEntity.ok(rolMenuService.save(rolMenu));
    }
}
