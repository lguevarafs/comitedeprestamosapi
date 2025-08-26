package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.DocumentoDTO;
import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import com.fenixtys.gestion.persistence.service.DocumentoService;
import com.fenixtys.gestion.web.api.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import java.net.URI;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping(value = "/api/documentos", produces = "application/json")
public class DocumentoController {

    private final DocumentoService service;

    public DocumentoController(DocumentoService service) {
        this.service = service;
    }
    
    // En tu DocumentoController
    private DocumentoDTO toDTO(DocumentoEntity e) {
      DocumentoDTO d = new DocumentoDTO();
      d.setId(e.getId());
      d.setProyectoId(e.getProyecto() != null ? e.getProyecto().getId() : null);
      d.setTipoId(e.getTipo() != null ? e.getTipo().getId() : null);
      d.setDescripcion(e.getDescripcion());
      d.setTexto(e.getTexto());
      d.setAprobado(e.getAprobado());
      d.setActivo(e.getActivo());
      d.setFechaCreacion(e.getFechaCreacion());
      d.setFechaModificacion(e.getFechaModificacion());
      return d;
    }


    // GET /api/documentos
    @GetMapping
    public ResponseEntity<ApiResponse<List<DocumentoEntity>>> getAll() {
        List<DocumentoEntity> data = service.getAll();
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de documentos obtenido.", data, HttpStatus.OK.value())
        );
    }

    
    
    
    // GET /api/documentos/{id}
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<DocumentoEntity>> getById(@PathVariable Long id) {
        return service.getById(id)
            .map(doc -> ResponseEntity.ok(
                new ApiResponse<>(true, "Documento encontrado.", doc, HttpStatus.OK.value())
            ))
            .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, "Documento no encontrado.", null, HttpStatus.NOT_FOUND.value()))
            );
    }
    
    
    
    

    // GET /api/documentos/inactivos?idProyecto=123
    @GetMapping("/inactivos")
    public ResponseEntity<ApiResponse<List<DocumentoDTO>>> getInactivos(
            @RequestParam("idProyecto") Long idProyecto
    ) {
        // Usa tu servicio que filtra por proyecto (inactivos/por activar)
        List<DocumentoDTO> data = service.getPorActivar(idProyecto)
                .stream().map(this::toDTO).toList();

        return ResponseEntity.ok(
            new ApiResponse<>(true, "Documentos por activar obtenidos.", data, HttpStatus.OK.value())
        );
    }
    
    
    
    // GET /api/documentos/inactivos?idProyecto=123
    @GetMapping("/poraprobar/dto")
    public ResponseEntity<ApiResponse<List<DocumentoDTO>>> getPorActivarAll() {
        // Usa tu servicio que filtra por proyecto (inactivos/por activar)
        List<DocumentoDTO> data = service.getPorActivarAll();                
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Documentos por activar obtenidos.", data, HttpStatus.OK.value())
        );
    }

    
    
    // POST /api/documentos
    @PostMapping(consumes = "application/json")
    public ResponseEntity<ApiResponse<DocumentoEntity>> create(@RequestBody DocumentoEntity documento) {
        DocumentoEntity saved = service.save(documento);

        URI location = ServletUriComponentsBuilder
            .fromCurrentRequest()
            .path("/{id}")
            .buildAndExpand(saved.getId())
            .toUri();

        return ResponseEntity.created(location)
            .body(new ApiResponse<>(true, "Documento creado.", saved, HttpStatus.CREATED.value()));
    }

    // PUT /api/documentos/{id}
    @PutMapping(value = "/{id}", consumes = "application/json")
    public ResponseEntity<ApiResponse<DocumentoEntity>> update(
            @PathVariable Long id,
            @RequestBody DocumentoEntity documento
    ) {
        DocumentoEntity updated = service.update(id, documento);
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Documento actualizado.", updated, HttpStatus.OK.value())
        );
    }
    
    // PATCH o PUT según prefieras; aquí dejo PUT
    @PutMapping(value = "/aprobar/dto/{id}", produces = "application/json")
    public ResponseEntity<ApiResponse<DocumentoDTO>> aprobar(@PathVariable Long id) {
        return service.getById(id)
            .map(ent -> {
                ent.setAprobado(Boolean.TRUE);
                ent.setFechaModificacion(LocalDateTime.now());
                DocumentoEntity saved = service.update(id, ent); // update que hace fetch+save
                return ResponseEntity.ok(
                    new ApiResponse<>(true, "Documento aprobado.", toDTO(saved), HttpStatus.OK.value())
                );
            })
            .orElseGet(() -> ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, "Documento no encontrado.", null, HttpStatus.NOT_FOUND.value()))
            );
    }

}
