package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.PersonaDTO;
import com.fenixtys.gestion.persistence.dto.PersonaRegistroDTO;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import com.fenixtys.gestion.persistence.repository.DominioRepository;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import com.fenixtys.gestion.persistence.repository.PersonaRolRepository;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import com.fenixtys.gestion.persistence.service.PersonaService;
import java.time.LocalDateTime;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;

@RestController
@RequestMapping("/api/personas")
public class PersonaController {

    private final PersonaService service;
    
    @Autowired
    private PersonaRepository personaRepository;

    @Autowired
    private SeguridadPersonaRepository seguridadPersonaRepository;
    
    @Autowired
    private DominioRepository dominioRepository;
    
    @Autowired
    private PersonaRolRepository personaRolRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;
    

    public PersonaController(PersonaService service) {
        this.service = service;
    }

    @GetMapping
    public List<PersonaEntity> getAll() {
        return service.getAll();
    }
    
    @GetMapping("/dto/getdto")
    public List<PersonaDTO> getAllDTO() {
        return service.getAllDTO();
    }

    @GetMapping("/{id}")
    public ResponseEntity<PersonaEntity> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public PersonaEntity create(@RequestBody PersonaEntity persona) {
        return service.save(persona);
    }

    @PutMapping("/{id}")
    public ResponseEntity<PersonaEntity> update(@PathVariable Long id, @RequestBody PersonaEntity persona) {
        return ResponseEntity.ok(service.update(id, persona));
    }
 
    
    @PostMapping("/registro")
    public ResponseEntity<?> registrarPost(@RequestBody PersonaRegistroDTO dto) {
        // Validación previa (opcional)
        System.out.println(dto.toString());
        Optional<PersonaEntity>  perss = personaRepository.findByEmailAndActivoTrue(dto.getEmail());
        if (perss.isPresent()) {
            return ResponseEntity.badRequest().body("El email ya está registrado.");
        }
        long idTipoDoc = Long.parseLong(dto.getTpoDocumento());
        Optional<DominioEntity> tipdoc  = dominioRepository.findById(idTipoDoc);
        Optional<DominioEntity> rol  = dominioRepository.findById(dto.getRols());
        // Guardar persona
        PersonaEntity persona = new PersonaEntity();
        persona.setNombres(dto.getNombre());
        persona.setApellidos(dto.getApellido());
        persona.setEmail(dto.getEmail());
        persona.setActivo(true);
        Long docnum = Long.parseLong(dto.getNumeroDocumento());
        persona.setNumeroDocumento(docnum);;
        persona.setTipoDocumento(tipdoc.get());
        LocalDateTime ahora = LocalDateTime.now();
        persona.setActivo(true);
        persona.setFechaCreacion(ahora);
        persona.setFechaModificacion(ahora);
        persona = personaRepository.save(persona);

        // Guardar seguridad
        SeguridadPersonaEntity seguridad = new SeguridadPersonaEntity();
        seguridad.setPersona(persona);
        seguridad.setPassword(passwordEncoder.encode(dto.getPassword()));
        seguridad.setFechaCreacion(ahora);
        seguridad.setFechaModificacion(ahora);
        seguridad.setActivo(true);
        seguridadPersonaRepository.save(seguridad);
        
        PersonaRolEntity prol =new PersonaRolEntity();
        
        prol.setPersona(persona);
        prol.setRol(rol.get());
        prol.setActivo(true);
        prol.setFechaCreacion(ahora);
        prol.setFechaModificacion(ahora);        
        personaRolRepository.save(prol);
        return ResponseEntity.ok("Persona actualizada exitosamente.");
    }
    
    
    @PutMapping("/registro")
    public ResponseEntity<?> registrarPut(@RequestBody PersonaRegistroDTO dto) {
        System.out.println(dto.toString());
        Optional<PersonaEntity> perss = personaRepository.findByEmailAndActivoTrue(dto.getEmail());
        if (perss.isEmpty()) {
            return ResponseEntity.badRequest().body("La persona no existe o está inactiva.");
        }

        long idTipoDoc = Long.parseLong(dto.getTpoDocumento());
        Optional<DominioEntity> tipdoc = dominioRepository.findById(idTipoDoc);
        Optional<DominioEntity> rol = dominioRepository.findById(dto.getRols());

        if (tipdoc.isEmpty() || rol.isEmpty()) {
            return ResponseEntity.badRequest().body("Tipo de documento o rol no válidos.");
        }

        // Actualizar persona
        PersonaEntity persona = perss.get();
        persona.setNombres(dto.getNombre());
        persona.setApellidos(dto.getApellido());
        persona.setEmail(dto.getEmail());
        persona.setActivo(true);
        persona.setNumeroDocumento(Long.parseLong(dto.getNumeroDocumento()));
        persona.setTipoDocumento(tipdoc.get());
        LocalDateTime ahora = LocalDateTime.now();
        persona.setFechaModificacion(ahora);
        persona = personaRepository.save(persona);

        // Actualizar seguridad (password)
        if (dto.getPassword() != null && !dto.getPassword().isBlank() && dto.getPassword().length() > 6) {
            Optional<SeguridadPersonaEntity> seguridades = seguridadPersonaRepository
                    .findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(persona.getEmail());
            seguridades.ifPresent(seg -> {
                seg.setActivo(Boolean.FALSE);
                seg.setFechaModificacion(ahora);
                seguridadPersonaRepository.save(seg);
            });

            SeguridadPersonaEntity seguridad = new SeguridadPersonaEntity();
            seguridad.setPersona(persona);
            seguridad.setPassword(passwordEncoder.encode(dto.getPassword()));
            seguridad.setFechaCreacion(ahora);
            seguridad.setFechaModificacion(ahora);
            seguridad.setActivo(true);
            seguridadPersonaRepository.save(seguridad);
        }

        // Actualizar rol
        List<PersonaRolEntity> rolesActivos = personaRolRepository.findByPersonaIdAndActivoTrue(persona.getId());
        boolean mismoRol = rolesActivos.stream()
                .anyMatch(r -> r.getRol().getId().equals(rol.get().getId()));

        if (!mismoRol) {
            // Desactivar roles activos actuales
            for (PersonaRolEntity r : rolesActivos) {
                r.setActivo(Boolean.FALSE);
                r.setFechaModificacion(ahora);
                personaRolRepository.save(r);
            }
            // Insertar nuevo rol
            PersonaRolEntity nuevoRol = new PersonaRolEntity();
            nuevoRol.setPersona(persona);
            nuevoRol.setRol(rol.get());
            nuevoRol.setActivo(true);
            nuevoRol.setFechaCreacion(ahora);
            nuevoRol.setFechaModificacion(ahora);
            personaRolRepository.save(nuevoRol);
        }

        return ResponseEntity.ok("Persona actualizada exitosamente.");
    }

    /*
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
    */
    
    @PutMapping("/dto/{id}")
    public ResponseEntity<PersonaDTO> updateDTO(@PathVariable Long id, @RequestBody PersonaDTO personaRegDTO) {                
        return ResponseEntity.ok(service.updateDTO(id, personaRegDTO));
    }
    
    @GetMapping("/dto/{id}")
    public ResponseEntity<PersonaDTO> getByIdDTO(@PathVariable Long id) {
        return service.getByIdDTO(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
    
}
