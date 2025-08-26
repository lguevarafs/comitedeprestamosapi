package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.ProyectoPersonaDTO;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import com.fenixtys.gestion.persistence.service.ProyectoPersonaService;
import com.fenixtys.gestion.web.api.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping(value = "/api/proyecto-persona", produces = "application/json")
public class ProyectoPersonaController {

    private final ProyectoPersonaService service;

    public ProyectoPersonaController(ProyectoPersonaService service) {
        this.service = service;
    }

    // ----------------- ENTITIES -----------------

    // Lista de ENTIDADES
    
    // Lista de DTOs  -> ¡Ruta distinta!
    @GetMapping("/dto/activo")
    public ResponseEntity<ApiResponse<List<ProyectoPersonaDTO>>> getAllOrByActivoDTO(
            @RequestParam(value = "activo", required = false) Boolean activo
    ) {
        List<ProyectoPersonaEntity> data = (activo == null) ? service.getAll() : service.getByActivo(activo);

        List<ProyectoPersonaDTO> registros = new java.util.ArrayList<>(data.size());
        for (ProyectoPersonaEntity row : data) {
            ProyectoPersonaDTO dto = new ProyectoPersonaDTO();
            dto.setId(row.getId());
            dto.setPerId(row.getPersona() != null ? row.getPersona().getId() : null);
            String sNombrePer = row.getPersona().getApellidos()+" "+row.getPersona().getNombres();
            dto.setPerNombre(row.getPersona() != null ? sNombrePer: null);
            dto.setPryId(row.getProyecto() != null ? row.getProyecto().getId() : null);            
            dto.setPryNombre(row.getProyecto() != null ? row.getProyecto().getNombres() : null);
            dto.setPryActivo(row.getActivo());
            registros.add(dto);
        }

        String msg = (activo == null)
                ? "Listado de relaciones persona–proyecto (DTO) obtenido."
                : "Listado de relaciones (DTO) filtrado por 'activo' obtenido.";

        return ResponseEntity.ok(new ApiResponse<>(true, msg, registros, HttpStatus.OK.value()));
    }


    // GET /api/proyecto-persona/{id}
    @GetMapping("/dto/proyecto")
    public ResponseEntity<ApiResponse<List<ProyectoPersonaDTO>>> getByProyectoActivoDto(
                    @RequestParam("proyectoId")  Long proyectoId
    ) {
        List<ProyectoPersonaEntity> relaciones = service.getByProyectoAndActivo(proyectoId, Boolean.TRUE);

        if (relaciones == null || relaciones.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(new ApiResponse<>(false, "No existen relaciones activas para el proyecto solicitado.", null, HttpStatus.NOT_FOUND.value()));
        }
        
        List<ProyectoPersonaDTO> registros = new ArrayList();
        for (ProyectoPersonaEntity row : relaciones) {
            ProyectoPersonaDTO dto = new ProyectoPersonaDTO();
            dto.setId(row.getId());
            dto.setPerId(row.getPersona() != null ? row.getPersona().getId() : null);
            dto.setPryId(row.getProyecto() != null ? row.getProyecto().getId() : null);
            dto.setPryActivo(row.getActivo());
            registros.add(dto);
        }


        return ResponseEntity.ok(
                new ApiResponse<>(true, "Relaciones persona–proyecto (activas) encontradas.", registros, HttpStatus.OK.value())
        );
    }

    
    // GET /api/proyecto-persona/persona/{personaId}?activo=true|false
    @GetMapping("/dto/persona")
    public ResponseEntity<ApiResponse<List<ProyectoPersonaDTO>>> getByPrersonaActivoDto(
                    @RequestParam("personaId")  Long personaId
    ) {
        List<ProyectoPersonaEntity> relaciones = service.getByPersonaAndActivo(personaId, Boolean.TRUE);

        if (relaciones == null || relaciones.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(new ApiResponse<>(false, "No existen relaciones activas para el proyecto solicitado.", null, HttpStatus.NOT_FOUND.value()));
        }

        List<ProyectoPersonaDTO> registros = new ArrayList();
        for (ProyectoPersonaEntity row : relaciones) {
            ProyectoPersonaDTO dto = new ProyectoPersonaDTO();
            dto.setId(row.getId());
            dto.setPerId(row.getPersona() != null ? row.getPersona().getId() : null);
            dto.setPryId(row.getProyecto() != null ? row.getProyecto().getId() : null);
            dto.setPryActivo(row.getActivo());
            registros.add(dto);
        }
        
        return ResponseEntity.ok(
                new ApiResponse<>(true, "Relaciones persona–proyecto (activas) encontradas.", registros, HttpStatus.OK.value())
        );
    }

    // GET /api/proyecto-persona/proyecto/{proyectoId}?activo=true|false
    @GetMapping("/proyecto/{proyectoId}")
    public ResponseEntity<ApiResponse<Void>> getByProyectoAndActivo(
            @PathVariable Long proyectoId,
            @RequestParam(value = "activo", required = false) Boolean activo
    ) {
        if (activo == null) {
            service.getByProyectoAndActivo(proyectoId, true); // por defecto activos
            return ok("Relaciones del proyecto obtenidas (activas).");
        }
        service.getByProyectoAndActivo(proyectoId, activo);
        return ok("Relaciones del proyecto obtenidas con el filtro 'activo'.");
    }

    // GET /api/proyecto-persona/pair?personaId=1&proyectoId=2
    @GetMapping("/pair")
    public ResponseEntity<ApiResponse<Void>> getByPersonaAndProyecto(
            @RequestParam("personaId") Long personaId,
            @RequestParam("proyectoId") Long proyectoId
    ) {
        return service.getByPersonaAndProyecto(personaId, proyectoId)
                .map(pp -> ok("Relación persona–proyecto encontrada."))
                .orElseGet(() -> notFound("No existe relación entre la persona y el proyecto."));
    }

    // POST /api/proyecto-persona  (con body)
    @PostMapping(consumes = "application/json")
    public ResponseEntity<ApiResponse<Void>> create(@RequestBody ProyectoPersonaEntity proyectoPersona) {
        ProyectoPersonaEntity saved = service.save(proyectoPersona);
        return created("/api/proyecto-persona/" + saved.getId(), "Relación persona–proyecto creada.");
    }

    // PUT /api/proyecto-persona/{id}
    @PutMapping(value = "/{id}", consumes = "application/json")
    public ResponseEntity<ApiResponse<Void>> update(
            @PathVariable Long id,
            @RequestBody ProyectoPersonaEntity proyectoPersona
    ) {
        service.update(id, proyectoPersona);
        return ok("Relación persona–proyecto actualizada.");
    }

    // PATCH /api/proyecto-persona/{id}/activar
    @PatchMapping("/{id}/activar")
    public ResponseEntity<ApiResponse<Void>> activate(@PathVariable Long id) {
        service.activate(id);
        return ok("Relación persona–proyecto activada.");
    }

    // PATCH /api/proyecto-persona/{id}/desactivar
    @PatchMapping("/{id}/desactivar")
    public ResponseEntity<ApiResponse<Void>> deactivate(@PathVariable Long id) {
        service.deactivate(id);
        return ok("Relación persona–proyecto desactivada.");
    }

    // ----------------- DTOs -----------------

    // GET /api/proyecto-persona/dto?activo=true|false
    @GetMapping("/dto")
    public ResponseEntity<ApiResponse<Void>> getAllDtoOrByActivoDto(
            @RequestParam(value = "activo", required = false) Boolean activo
    ) {
        if (activo == null) {
            service.getByActivoDTO(true); // por defecto activos
            return ok("Listado DTO de relaciones obtenido (activas).");
        }
        service.getByActivoDTO(activo);
        return ok("Listado DTO de relaciones obtenido con el filtro 'activo'.");
    }

    // GET /api/proyecto-persona/dto/persona/{personaId}?activo=true|false
    @GetMapping("/dto/persona/{personaId}")
    public ResponseEntity<ApiResponse<Void>> getByPersonaAndActivoDto(
            @PathVariable Long personaId,
            @RequestParam(value = "activo", required = false) Boolean activo
    ) {
        if (activo == null) {
            service.getByPersonaAndActivoDTO(personaId, true);
            return ok("Listado DTO por persona obtenido (activas).");
        }
        service.getByPersonaAndActivoDTO(personaId, activo);
        return ok("Listado DTO por persona obtenido con el filtro 'activo'.");
    }

    // GET /api/proyecto-persona/dto/proyecto/{proyectoId}?activo=true|false
    @GetMapping("/dto/proyecto/{proyectoId}")
    public ResponseEntity<ApiResponse<Void>> getByProyectoAndActivoDto(
            @PathVariable Long proyectoId,
            @RequestParam(value = "activo", required = false) Boolean activo
    ) {
        if (activo == null) {
            service.getByProyectoAndActivoDTO(proyectoId, true);
            return ok("Listado DTO por proyecto obtenido (activas).");
        }
        service.getByProyectoAndActivoDTO(proyectoId, activo);
        return ok("Listado DTO por proyecto obtenido con el filtro 'activo'.");
    }

    // GET /api/proyecto-persona/dto/pair?personaId=1&proyectoId=2
    @GetMapping("/dto/pair")
    public ResponseEntity<ApiResponse<Void>> getByPersonaAndProyectoDto(
            @RequestParam("personaId") Long personaId,
            @RequestParam("proyectoId") Long proyectoId
    ) {
        ProyectoPersonaDTO dto = service.getByPersonaAndProyectoDTO(personaId, proyectoId);
        if (dto == null) return notFound("No existe relación (DTO) entre la persona y el proyecto.");
        return ok("Relación persona–proyecto (DTO) encontrada.");
    }

    // ----------------- Registrar (sin body) -----------------

    // PUT /api/proyecto-persona/registrar/{personaId}/{proyectoId}
    @PutMapping("/registrar/{personaId}/{proyectoId}")
    public ResponseEntity<ApiResponse<Void>> registrarPut(
            @PathVariable Long personaId,
            @PathVariable Long proyectoId
    ) {
        return registrarOperacion(personaId, proyectoId);
    }

    // POST /api/proyecto-persona/registrar/{personaId}/{proyectoId}
    @PostMapping("/registrar/{personaId}/{proyectoId}")
    public ResponseEntity<ApiResponse<Void>> registrarPost(
            @PathVariable Long personaId,
            @PathVariable Long proyectoId
    ) {
        return registrarOperacion(personaId, proyectoId);
    }

    // ---------- Operación registrar compartida ----------
    private ResponseEntity<ApiResponse<Void>> registrarOperacion(Long personaId, Long proyectoId) {
        return service.getByPersonaAndProyecto(personaId, proyectoId)
                .map(existing -> {
                    service.deactivate(existing.getId()); // existe -> desactivar
                    return ok("Relación existente desactivada.");
                })
                .orElseGet(() -> {
                    // no existe -> crear activa
                    ProyectoPersonaEntity nuevo = new ProyectoPersonaEntity();
                    PersonaEntity persona = new PersonaEntity(); persona.setId(personaId);
                    ProyectoEntity proyecto = new ProyectoEntity(); proyecto.setId(proyectoId);
                    nuevo.setPersona(persona);
                    nuevo.setProyecto(proyecto);
                    nuevo.setActivo(Boolean.TRUE);

                    ProyectoPersonaEntity creado = service.save(nuevo);
                    return created("/api/proyecto-persona/" + creado.getId(), "Relación creada y activada.");
                });
    }

    // ----------------- Helpers de respuesta (sin data) -----------------
    private ResponseEntity<ApiResponse<Void>> ok(String message) {
        return ResponseEntity.ok(new ApiResponse<>(true, message, null, HttpStatus.OK.value()));
    }

    private ResponseEntity<ApiResponse<Void>> created(String location, String message) {
        return ResponseEntity.created(URI.create(location))
                .body(new ApiResponse<>(true, message, null, HttpStatus.CREATED.value()));
    }

    private ResponseEntity<ApiResponse<Void>> notFound(String message) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, message, null, HttpStatus.NOT_FOUND.value()));
    }
}
