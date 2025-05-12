package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.entity.PersonaRol;
import com.fenixtys.gestion.service.PersonaRolService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/personarol")
public class PersonaRolController {

    private final PersonaRolService personaRolService;

    @Autowired
    public PersonaRolController(PersonaRolService personaRolService) {
        this.personaRolService = personaRolService;
    }

    @GetMapping
    public ResponseEntity<List<PersonaRol>> getAll() {
        return ResponseEntity.ok(personaRolService.getAll());
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<PersonaRol>> getDisponibles() {
        return personaRolService.getDisponibles()
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.noContent().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<PersonaRol> getById(@PathVariable Long id) {
        return personaRolService.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<PersonaRol> save(@RequestBody PersonaRol personaRol) {
        return ResponseEntity.ok(personaRolService.save(personaRol));
    }
}
