package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.PersonaRol;
import com.fenixtys.gestion.persistence.service.PersonaRolService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/persona-rol")
public class PersonaRolController {

    private final PersonaRolService service;

    public PersonaRolController(PersonaRolService service) {
        this.service = service;
    }

    @GetMapping
    public List<PersonaRol> getAll() {
        return service.getAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<PersonaRol> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public PersonaRol create(@RequestBody PersonaRol personaRol) {
        return service.save(personaRol);
    }

    @PutMapping("/{id}")
    public ResponseEntity<PersonaRol> update(@PathVariable Long id, @RequestBody PersonaRol personaRol) {
        return ResponseEntity.ok(service.update(id, personaRol));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
