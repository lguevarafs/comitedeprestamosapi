package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.ProyectoDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import com.fenixtys.gestion.persistence.service.DivipolaService;
import com.fenixtys.gestion.persistence.service.ProyectoService;
import com.fenixtys.gestion.persistence.repository.DominioRepository;
import com.fenixtys.gestion.web.api.ApiResponse;

import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.net.URI;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;

@RestController
@RequestMapping("/api/proyectos")
public class ProyectoController {

    private final ProyectoService proyectoService;
    private final DivipolaService divipolaService;
    private final DominioRepository dominioRepository;

    public ProyectoController(ProyectoService proyectoService,
                              DivipolaService divipolaService,
                              DominioRepository dominioRepository) {
        this.proyectoService = proyectoService;
        this.divipolaService = divipolaService;
        this.dominioRepository = dominioRepository;
    }

    // -------------------- GETs (sin data en respuesta) --------------------


    @GetMapping("/dto")
    public ResponseEntity<ApiResponse<List<ProyectoDTO>>> getAllDTO() {
        List<ProyectoEntity> entities = proyectoService.getAll();

        List<ProyectoDTO> dtos = new ArrayList<>();
        for (ProyectoEntity row : entities) {
            ProyectoDTO reg = new ProyectoDTO();
            DominioEntity entidadCompetenteGeneral = row.getEntidadCompetenteGeneral();
            DominioEntity responsableSeguimiento   = row.getResponsableSeguimiento();
            DominioEntity coordinacion             = row.getCoordinacion();
            DivipolaEntity ciudad                  = row.getCiudad();

            reg.setId(row.getId());
            reg.setPadreId(row.getPadre()); // si tu campo padre es un Long (FK directa)
            reg.setNombres(row.getNombres());
            if (entidadCompetenteGeneral != null) reg.setIdEntidadCompetenteGeneral(entidadCompetenteGeneral.getId());
            if (responsableSeguimiento != null)   reg.setIdResponsableSeguimiento(responsableSeguimiento.getId());
            if (coordinacion != null)             reg.setIdCoordinacion(coordinacion.getId());
            if (ciudad != null)                   reg.setIdCiudad(ciudad.getId());
            reg.setEjeTema(row.getEjeTema());
            reg.setEntidadCompetenteDetallado(row.getEntidadCompetenteDetallado());
            reg.setValorPresupuestal(row.getValorPresupuestal());
            Date date = Date.from(row.getFecha().atZone(ZoneId.systemDefault()).toInstant());
            Date date1 = Date.from(row.getCrea().atZone(ZoneId.systemDefault()).toInstant());
            reg.setFecha(date);
            reg.setFechaCrea(date1);
            reg.setActivo(row.getActivo());

            dtos.add(reg);
        }

        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de proyectos (DTO).", dtos, HttpStatus.OK.value())
        );
    }
    
    
    @GetMapping("/dtopaginado")
    public ResponseEntity<ApiResponse<Page<ProyectoDTO>>> getAllDTO(
            @RequestParam(defaultValue = "0")  int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "asc") String direction
    ) {
        Sort sort = direction.equalsIgnoreCase("desc")
                ? Sort.by(sortBy).descending()
                : Sort.by(sortBy).ascending();

        Pageable pageable = PageRequest.of(page, size, sort);

        Page<ProyectoEntity> entities = proyectoService.getAllPag(pageable);

        Page<ProyectoDTO> dtos = entities.map(this::toDto);

        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de proyectos (DTO) paginado.", dtos, HttpStatus.OK.value())
        );
    }

    
    
    @GetMapping("/dto/contains")
    public ResponseEntity<ApiResponse<List<ProyectoDTO>>> findByNombreContainsDTO(
            @RequestParam(name = "q") String q) {

        if (q == null || q.isBlank()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(new ApiResponse<>(false, "Parámetro 'q' es obligatorio.", null, HttpStatus.BAD_REQUEST.value()));
        }
        String term = q.trim();
        if (term.length() < 2) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(new ApiResponse<>(false, "El término de búsqueda debe tener al menos 2 caracteres.", null, HttpStatus.BAD_REQUEST.value()));
        }

        List<ProyectoDTO> data = proyectoService.findByNombreContainsDTO(term);

        return ResponseEntity.ok(
                new ApiResponse<>(true, "Búsqueda de proyectos por nombre (contiene).", data, HttpStatus.OK.value())
        );
    }


    @GetMapping("/dto/{id}")
    public ResponseEntity<ApiResponse<Void>> getByIdDTO(@PathVariable Long id) {
        Optional<ProyectoEntity> opt = proyectoService.getById(id);
        if (opt.isEmpty()) {
            return notFound("Proyecto (DTO) no encontrado.");
        }
        // Mapeo a DTO solo para validación interna (no se envía al cliente)
        ProyectoEntity row = opt.get();
        ProyectoDTO reg = new ProyectoDTO();
        DominioEntity entidadCompetenteGeneral = row.getEntidadCompetenteGeneral();
        DominioEntity responsableSeguimiento   = row.getResponsableSeguimiento();
        DominioEntity coordinacion             = row.getCoordinacion();
        DivipolaEntity ciudad                  = row.getCiudad();

        reg.setId(row.getId());
        reg.setPadreId(row.getPadre());
        reg.setNombres(row.getNombres());
        if (entidadCompetenteGeneral != null) reg.setIdEntidadCompetenteGeneral(entidadCompetenteGeneral.getId());
        if (responsableSeguimiento != null)   reg.setIdResponsableSeguimiento(responsableSeguimiento.getId());
        if (coordinacion != null)             reg.setIdCoordinacion(coordinacion.getId());
        if (ciudad != null)                   reg.setIdCiudad(ciudad.getId());
        reg.setEjeTema(row.getEjeTema());
        reg.setEntidadCompetenteDetallado(row.getEntidadCompetenteDetallado());
        reg.setValorPresupuestal(row.getValorPresupuestal());
        Date date = Date.from(row.getFecha().atZone(ZoneId.systemDefault()).toInstant());
        reg.setFecha(date);
        reg.setActivo(row.getActivo());
        
        return created("/api/proyectos/" + reg.getId(), "Proyecto (DTO) obtenido.");
    }

    // -------------------- Registro / Actualización (sin data) --------------------

    @PostMapping("/registro")
    public ResponseEntity<ApiResponse<Void>> registrarPost(@Valid @RequestBody ProyectoDTO dto) {
        if (dto.getNombres() == null || dto.getNombres().isBlank()) {
            return badRequest("El nombre del proyecto es obligatorio.");
        }

        // 🔒 Validar nulos ANTES de findById
        if (dto.getIdEntidadCompetenteGeneral() == null) return badRequest("idEentidadCompetenteGeneral es obligatorio.");
        if (dto.getIdResponsableSeguimiento()   == null) return badRequest("idResponsableSeguimiento es obligatorio.");
        if (dto.getIdCoordinacion()             == null) return badRequest("idCoordinacion es obligatorio.");
        if (dto.getIdCiudad()                   == null) return badRequest("idCiudad es obligatorio.");

        // Padre (solo si lo envían)
        if (dto.getPadreId() != null && proyectoService.getById(dto.getPadreId()).isEmpty() && dto.getPadreId() != 0) {
            return badRequest("Proyecto padre no existe.");
        }

        var entidadCompetenteGeneral = dominioRepository.findById(dto.getIdEntidadCompetenteGeneral())
            .orElse(null);
        var responsableSeguimiento = dominioRepository.findById(dto.getIdResponsableSeguimiento())
            .orElse(null);
        var coordinacion = dominioRepository.findById(dto.getIdCoordinacion())
            .orElse(null);
        var ciudad = divipolaService.getById(dto.getIdCiudad())
            .orElse(null);

        if (entidadCompetenteGeneral == null) return badRequest("Entidad competente general inválida.");
        if (responsableSeguimiento == null)   return badRequest("Responsable de seguimiento inválido.");
        if (coordinacion == null)             return badRequest("Coordinación inválida.");
        if (ciudad == null)                   return badRequest("Ciudad inválida.");

        LocalDateTime ahora = LocalDateTime.now();
        ProyectoEntity p = new ProyectoEntity();
        //p.setId(0L);
        p.setNombres(dto.getNombres());
        p.setCiudad(ciudad);
        p.setCoordinacion(coordinacion);
        p.setEjeTema(dto.getEjeTema());
        p.setEntidadCompetenteGeneral(entidadCompetenteGeneral);
        p.setEntidadCompetenteDetallado(dto.getEntidadCompetenteDetallado());
        LocalDateTime localDateTime =dto.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();        
        p.setFecha(localDateTime);
        p.setPadre(dto.getPadreId()); // si usas Long como FK directa
        p.setResponsableSeguimiento(responsableSeguimiento);
        p.setValorPresupuestal(dto.getValorPresupuestal());
        p.setActivo(Boolean.TRUE);
        p.setCrea(ahora);
        p.setModifica(ahora);

        p = proyectoService.save(p);
        return created("/api/proyectos/" + p.getId(), "Proyecto registrado exitosamente.");
    }


    @PutMapping("/registro")
    public ResponseEntity<ApiResponse<Void>> registrarPut(@Valid @RequestBody ProyectoDTO dto) {

        // Validaciones básicas
        if (dto.getId() == null) {
            return badRequest("El id del proyecto es obligatorio para actualizar.");
        }
        var currentOpt = proyectoService.getById(dto.getId());
        if (currentOpt.isEmpty()) {
            return badRequest("Proyecto no existe.");
        }
        if (dto.getNombres() == null || dto.getNombres().isBlank()) {
            return badRequest("El nombre del proyecto es obligatorio.");
        }

        // Validar proyecto padre (solo si viene)
        if (dto.getPadreId() != null && proyectoService.getById(dto.getPadreId()).isEmpty()) {
            return badRequest("Proyecto padre no existe.");
        }

        // Validar que los IDs requeridos no sean null ANTES de findById(...)
        if (dto.getIdEntidadCompetenteGeneral() == null) return badRequest("idEentidadCompetenteGeneral es obligatorio.");
        if (dto.getIdResponsableSeguimiento()   == null) return badRequest("idResponsableSeguimiento es obligatorio.");
        if (dto.getIdCoordinacion()             == null) return badRequest("idCoordinacion es obligatorio.");
        if (dto.getIdCiudad()                   == null) return badRequest("idCiudad es obligatorio.");
        if (dto.getFecha()  == null) return badRequest("La fecha fin delproyecto.");
        if (dto.getFechaCrea()== null) return badRequest("La fecha inicio delproyecto.");

        // Cargar relaciones (si alguna no existe -> 400)
        var entidadCompetenteGeneral = dominioRepository.findById(dto.getIdEntidadCompetenteGeneral()).orElse(null);
        var responsableSeguimiento   = dominioRepository.findById(dto.getIdResponsableSeguimiento()).orElse(null);
        var coordinacion             = dominioRepository.findById(dto.getIdCoordinacion()).orElse(null);
        var ciudad                   = divipolaService.getById(dto.getIdCiudad()).orElse(null);

        if (entidadCompetenteGeneral == null) return badRequest("Entidad competente general inválida.");
        if (responsableSeguimiento   == null) return badRequest("Responsable de seguimiento inválido.");
        if (coordinacion             == null) return badRequest("Coordinación inválida.");
        if (ciudad                   == null) return badRequest("Ciudad inválida.");

        // Actualizar entidad
        var ahora = LocalDateTime.now();
        var p = currentOpt.get();
        p.setNombres(dto.getNombres());
        p.setCiudad(ciudad);
        p.setCoordinacion(coordinacion);
        p.setEjeTema(dto.getEjeTema());
        p.setEntidadCompetenteGeneral(entidadCompetenteGeneral);
        p.setEntidadCompetenteDetallado(dto.getEntidadCompetenteDetallado());
        LocalDateTime localDateTime =dto.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
        p.setFecha(localDateTime);
        LocalDateTime localDateTime1 =dto.getFechaCrea().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
        p.setCrea(localDateTime1);
        p.setPadre(dto.getPadreId()); // si el campo 'padre' es Long en la entidad
        p.setResponsableSeguimiento(responsableSeguimiento);
        p.setValorPresupuestal(dto.getValorPresupuestal());
        if (dto.getActivo() != null) p.setActivo(dto.getActivo()); // respeta el DTO si lo envían
        p.setModifica(ahora);

        proyectoService.save(p);
        
        return created("/api/proyectos/" + p.getId(), "Proyecto actualizado exitosamente.");                
    }


    // -------------------- CRUD genérico (si los mantienes) --------------------

    @PostMapping
    public ResponseEntity<ApiResponse<Void>> create(@Valid @RequestBody ProyectoEntity proyecto) {
        ProyectoEntity saved = proyectoService.save(proyecto);
        return created("/api/proyectos/" + saved.getId(), "Proyecto creado.");
    }

        
    
    @GetMapping("/buscar")
    public ResponseEntity<ApiResponse<List<ProyectoEntity>>> buscar(
            @RequestParam String q,
            @RequestParam(required = false) Boolean activo,
            Pageable pageable) {
        var page = proyectoService.search(q, activo, pageable);
        return ResponseEntity.ok(new ApiResponse<>(true, "OK", page.getContent(), 200));
    }



    private ProyectoDTO toDto(ProyectoEntity row) {
        ProyectoDTO reg = new ProyectoDTO();

        DominioEntity entidadCompetenteGeneral = row.getEntidadCompetenteGeneral();
        DominioEntity responsableSeguimiento   = row.getResponsableSeguimiento();
        DominioEntity coordinacion             = row.getCoordinacion();
        DivipolaEntity ciudad                  = row.getCiudad();

        reg.setId(row.getId());
        reg.setPadreId(row.getPadre());
        reg.setNombres(row.getNombres());
        if (entidadCompetenteGeneral != null) reg.setIdEntidadCompetenteGeneral(entidadCompetenteGeneral.getId());
        if (responsableSeguimiento != null)   reg.setIdResponsableSeguimiento(responsableSeguimiento.getId());
        if (coordinacion != null)             reg.setIdCoordinacion(coordinacion.getId());
        if (ciudad != null)                   reg.setIdCiudad(ciudad.getId());
        reg.setEjeTema(row.getEjeTema());
        reg.setEntidadCompetenteDetallado(row.getEntidadCompetenteDetallado());
        reg.setValorPresupuestal(row.getValorPresupuestal());
        Date date = Date.from(row.getFecha().atZone(ZoneId.systemDefault()).toInstant());
        Date date1 = Date.from(row.getCrea().atZone(ZoneId.systemDefault()).toInstant());
        reg.setFecha(date);
        reg.setFechaCrea(date1);
        reg.setActivo(row.getActivo());
        return reg;
    }    
    
    
    // -------------------- Helpers uniformes --------------------

    private ResponseEntity<ApiResponse<Void>> ok(String message, Map<String, Object> payload) {
        return ResponseEntity.ok(new ApiResponse<>(true, message, null, HttpStatus.OK.value()));
    }

    private ResponseEntity<ApiResponse<Void>> created(String location, String message) {
        return ResponseEntity.created(URI.create(location))
                .body(new ApiResponse<>(true, message, null, HttpStatus.CREATED.value()));
    }

    private ResponseEntity<ApiResponse<Void>> badRequest(String message) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(new ApiResponse<>(false, message, null, HttpStatus.BAD_REQUEST.value()));
    }

    private ResponseEntity<ApiResponse<Void>> notFound(String message) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, message, null, HttpStatus.NOT_FOUND.value()));
    }
}
