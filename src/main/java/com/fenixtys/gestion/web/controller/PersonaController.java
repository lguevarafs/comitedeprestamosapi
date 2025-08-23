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
import com.fenixtys.gestion.web.api.ApiResponse;

import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;

@RestController
@RequestMapping("/api/personas")
public class PersonaController {

    private final PersonaService service;

    @Autowired private PersonaRepository personaRepository;
    @Autowired private SeguridadPersonaRepository seguridadPersonaRepository;
    @Autowired private DominioRepository dominioRepository;
    @Autowired private PersonaRolRepository personaRolRepository;
    @Autowired private org.springframework.security.crypto.password.PasswordEncoder passwordEncoder;

    public PersonaController(PersonaService service) {
        this.service = service;
    }

    // ---------- GETs sin data en la respuesta ----------
    @GetMapping
    public ResponseEntity<ApiResponse<Void>> getAll() {
        // Ejecuta la lógica si la necesitas (cache, conteos, etc.)
        service.getAll();
        return ok("Listado de personas obtenido.");
    }

    @GetMapping("/dto/getdto")
    public ResponseEntity<ApiResponse<List<PersonaDTO>>> getAllDTO() {
        List<PersonaDTO> data = service.getAllDTO(); // debe retornar List<PersonaDTO>
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de personas (DTO) obtenido.", data, HttpStatus.OK.value())
        );
    }
    
    
    @GetMapping("/dto/getdtopaginado")
    public ResponseEntity<ApiResponse<Page<PersonaDTO>>> listarPersonasDTO(
            @RequestParam(defaultValue = "0")  int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "asc") String direction
    ) {
        Sort sort = direction.equalsIgnoreCase("desc")
                ? Sort.by(sortBy).descending()
                : Sort.by(sortBy).ascending();

        Pageable pageable = PageRequest.of(page, size, sort);                
        // Obtener entidades paginadas
        Page<PersonaEntity> entityPage = service.getAllPag(true, pageable);
        Page<PersonaDTO> dtoPage = entityPage.map(this::toDTO);

        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de personas (DTO) paginado.", dtoPage, HttpStatus.OK.value())
        );
    }



    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> getById(@PathVariable Long id) {
        Optional<PersonaEntity> opt = service.getById(id);
        if (opt.isPresent()) {
            return ok("Persona encontrada.");
        }
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, "No existe la persona solicitada.", null, HttpStatus.NOT_FOUND.value()));
    }

    // ---------- CRUD básico sin data ----------
    @PostMapping
    public ResponseEntity<ApiResponse<Void>> create(@Valid @RequestBody PersonaEntity persona) {
        PersonaEntity saved = service.save(persona);
        return created("/api/personas/" + saved.getId(), "Persona creada.");
    }

    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> update(@PathVariable Long id, @Valid @RequestBody PersonaEntity persona) {
        service.update(id, persona);
        return ok("Persona actualizada.");
    }

    // ---------- Registro (POST / PUT) sin data ----------
    @PostMapping("/registro")
    public ResponseEntity<ApiResponse<Void>> registrarPost(@Valid @RequestBody PersonaRegistroDTO dto) {
        if (personaRepository.findByEmailAndActivoTrue(dto.getEmail()).isPresent()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(new ApiResponse<>(false, "El email ya está registrado.", null, HttpStatus.BAD_REQUEST.value()));
        }

        DominioEntity tipdoc = dominioRepository.findById(dto.getIdtTpoDocumento())
                .orElseThrow(() -> new IllegalArgumentException("Tipo de documento no válido"));
        DominioEntity rol = dominioRepository.findById(dto.getRol())
                .orElseThrow(() -> new IllegalArgumentException("Rol no válido"));

        LocalDateTime ahora = LocalDateTime.now();

        PersonaEntity persona = new PersonaEntity();
        persona.setNombres(dto.getNombres());
        persona.setApellidos(dto.getApellidos());
        persona.setEmail(dto.getEmail());
        persona.setActivo(true);
        persona.setNumeroDocumento(dto.getNumeroDocumento()); // <- corregido
        persona.setTipoDocumento(tipdoc);
        persona.setFechaCreacion(ahora);
        persona.setFechaModificacion(ahora);
        persona = personaRepository.save(persona);

        SeguridadPersonaEntity seguridad = new SeguridadPersonaEntity();
        seguridad.setPersona(persona);
        seguridad.setPassword(passwordEncoder.encode(dto.getPassword()));
        seguridad.setFechaCreacion(ahora);
        seguridad.setFechaModificacion(ahora);
        seguridad.setActivo(true);
        seguridadPersonaRepository.save(seguridad);

        PersonaRolEntity prol = new PersonaRolEntity();
        prol.setPersona(persona);
        prol.setRol(rol);
        prol.setActivo(true);
        prol.setFechaCreacion(ahora);
        prol.setFechaModificacion(ahora);
        personaRolRepository.save(prol);

        return created("/api/personas/" + persona.getId(), "Persona registrada exitosamente.");
    }

    @PutMapping("/registro")
    public ResponseEntity<ApiResponse<Void>> registrarPut(@Valid @RequestBody PersonaRegistroDTO dto) {
        PersonaEntity persona = personaRepository.findByEmailAndActivoTrue(dto.getEmail())
                .orElseThrow(() -> new IllegalArgumentException("La persona no existe o está inactiva."));

        DominioEntity tipdoc = dominioRepository.findById(dto.getIdtTpoDocumento())
                .orElseThrow(() -> new IllegalArgumentException("Tipo de documento no válido"));
        DominioEntity rol = dominioRepository.findById(dto.getRol())
                .orElseThrow(() -> new IllegalArgumentException("Rol no válido"));

        LocalDateTime ahora = LocalDateTime.now();

        persona.setNombres(dto.getNombres());
        persona.setApellidos(dto.getApellidos());
        persona.setEmail(dto.getEmail());
        persona.setActivo(true);
        persona.setNumeroDocumento(dto.getNumeroDocumento());
        persona.setTipoDocumento(tipdoc);
        persona.setFechaModificacion(ahora);
        personaRepository.save(persona);

        if (dto.getPassword() != null && !dto.getPassword().isBlank() && dto.getPassword().length() > 6) {
            seguridadPersonaRepository
                .findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(persona.getEmail())
                .ifPresent(seg -> {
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

        List<PersonaRolEntity> rolesActivos = personaRolRepository.findByPersonaIdAndActivoTrue(persona.getId());
        boolean mismoRol = rolesActivos.stream().anyMatch(r -> r.getRol().getId().equals(rol.getId()));
        if (!mismoRol) {
            for (PersonaRolEntity r : rolesActivos) {
                r.setActivo(Boolean.FALSE);
                r.setFechaModificacion(ahora);
                personaRolRepository.save(r);
            }
            PersonaRolEntity nuevoRol = new PersonaRolEntity();
            nuevoRol.setPersona(persona);
            nuevoRol.setRol(rol);
            nuevoRol.setActivo(true);
            nuevoRol.setFechaCreacion(ahora);
            nuevoRol.setFechaModificacion(ahora);
            personaRolRepository.save(nuevoRol);
        }

        return ok("Persona actualizada exitosamente.");
    }

    // ---------- DTO endpoints sin data ----------
    @PutMapping("/dto/{id}")
    public ResponseEntity<ApiResponse<Void>> updateDTO(@PathVariable Long id, @Valid @RequestBody PersonaDTO personaRegDTO) {
        service.updateDTO(id, personaRegDTO);
        return ok("Persona (DTO) actualizada.");
    }

    @GetMapping("/dto/{id}")
    public ResponseEntity<ApiResponse<Void>> getByIdDTO(@PathVariable Long id) {
        return service.getByIdDTO(id)
                .map(dto -> ok("Persona (DTO) encontrada."))
                .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(new ApiResponse<>(false, "No existe la persona solicitada.", null, HttpStatus.NOT_FOUND.value())));
    }

    // ---------- Helpers: respuestas sin data ----------
    private ResponseEntity<ApiResponse<Void>> ok(String message) {
        return ResponseEntity.ok(new ApiResponse<>(true, message, null, HttpStatus.OK.value()));
    }

    private ResponseEntity<ApiResponse<Void>> created(String location, String message) {
        return ResponseEntity.created(URI.create(location))
                .body(new ApiResponse<>(true, message, null, HttpStatus.CREATED.value()));
    }
    
    
    // Mapper sencillo (puedes usar MapStruct o ModelMapper si quieres automatizar)
    private PersonaDTO toDTO(PersonaEntity entity) {
        PersonaDTO dto = new PersonaDTO();
        dto.setId(entity.getId());
        dto.setNombres(entity.getNombres());
        dto.setApellidos(entity.getApellidos());
        dto.setEmail(entity.getEmail());
        dto.setNumeroDocumento(entity.getNumeroDocumento());
        dto.setActivo(entity.getActivo());
        dto.setFoto(entity.getFoto());
        dto.setFechaCreacion(entity.getFechaCreacion());
        dto.setFechaModificacion(entity.getFechaModificacion());
        if (entity.getTipoDocumento() != null) {
            dto.setIdtTpoDocumento(entity.getTipoDocumento().getId());
        }
        return dto;
    }
}
