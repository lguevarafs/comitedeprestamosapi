package com.fenixtys.gestion.web.controller;


import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import com.fenixtys.gestion.persistence.crud.ProyectoSeguimientoCrudRepository;
import com.fenixtys.gestion.persistence.dto.ProyectoSeguimientoDTO;
import com.fenixtys.gestion.persistence.dto.SeguridadPersonaDTO;
import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import com.fenixtys.gestion.persistence.repository.DominioRepository;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import com.fenixtys.gestion.persistence.repository.PersonaRolRepository;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import com.fenixtys.gestion.persistence.service.PersonaService;
import com.fenixtys.gestion.persistence.service.ProyectoSeguimientoService;
import com.fenixtys.gestion.web.api.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import java.net.URI;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;

@RestController
@RequestMapping("/api/proyectos-seguimiento")
@RequiredArgsConstructor
public class ProyectoSeguimientoController {

    @Autowired private ProyectoSeguimientoCrudRepository service;
    @Autowired private PersonaRepository personaRepository;
    @Autowired private SeguridadPersonaRepository seguridadPersonaRepository;
    @Autowired private DominioRepository dominioRepository;
    @Autowired private PersonaRolRepository personaRolRepository;
    @Autowired private org.springframework.security.crypto.password.PasswordEncoder passwordEncoder;

    public  ProyectoSeguimientoDTO toDTO(ProyectoSeguimientoEntity e) {
        if (e == null) return null;
        ProyectoSeguimientoDTO dto = new ProyectoSeguimientoDTO();
        dto.setId(e.getId());
        dto.setIdPry(e.getIdPry());
        dto.setIdPer(e.getIdPer());
        dto.setSeRecogeEnPND(e.getSeRecogeEnPND());
        dto.setIdEsPertinte(e.getIdEsPertinte());
        dto.setIndicadores(e.getIndicadores());
        dto.setObservaciones(e.getObservaciones());
        dto.setUsopresupuestal(e.getUsopresupuestal());
        dto.setSeUsaAdiciona(e.getSeUsaAdiciona());
        dto.setActivo(e.getActivo());
        dto.setFechaCreacion(e.getFechaCreacion());
        dto.setFechaModificacion(e.getFechaModificacion());
        return dto;
    }        
    
    public ProyectoSeguimientoEntity  toEntity(ProyectoSeguimientoDTO e) {
        if (e == null) return null;
        ProyectoSeguimientoEntity dto = new ProyectoSeguimientoEntity();
        //dto.setId(e.getId());
        dto.setIdPry(e.getIdPry());
        dto.setIdPer(e.getIdPer());
        dto.setSeRecogeEnPND(e.getSeRecogeEnPND());
        dto.setIdEsPertinte(e.getIdEsPertinte());
        dto.setIndicadores(e.getIndicadores());
        dto.setObservaciones(e.getObservaciones());
        dto.setUsopresupuestal(e.getUsopresupuestal());
        dto.setSeUsaAdiciona(e.getSeUsaAdiciona());
        dto.setActivo(e.getActivo());
        dto.setFechaCreacion(e.getFechaCreacion());
        dto.setFechaModificacion(e.getFechaModificacion());
        return dto;
    }        


    /* =========================
     * CRUD con DTO
     * ========================= */

    /*public ProyectoSeguimientoController(ProyectoSeguimientoService service) {
        this.service = service;
    }*/

    @GetMapping("/dtoall")
    public ResponseEntity<ApiResponse<List<ProyectoSeguimientoDTO>>> getAllDTO() {
        List<ProyectoSeguimientoDTO> ret= new ArrayList();
        Iterable<ProyectoSeguimientoEntity> data = service.findAll();
        for (ProyectoSeguimientoEntity e : data) {
                ProyectoSeguimientoDTO fila = new ProyectoSeguimientoDTO(); 
                fila = toDTO(e);
                if(fila != null){
                    ret.add(fila);
                }
        }
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de seguimientos (DTO) obtenido.", ret, HttpStatus.OK.value())
        );
    }

    @GetMapping("/dtoproyectoid")
    public ResponseEntity<ApiResponse<List<ProyectoSeguimientoDTO>>> getAllDTOProyectoId(@RequestParam("idProyecto")  Long idProyecto) {
        List<ProyectoSeguimientoDTO> ret= new ArrayList();
        Iterable<ProyectoSeguimientoEntity> data = service.findByIdPry(idProyecto);
        for (ProyectoSeguimientoEntity e : data) {
                ProyectoSeguimientoDTO fila = new ProyectoSeguimientoDTO(); 
                fila = toDTO(e);
                if(fila != null){
                    ret.add(fila);
                }
        }
        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de seguimientos (DTO) obtenido.", ret, HttpStatus.OK.value())
        );
    }
    
    
    @GetMapping("/dtoproyectoidpaginado")
    public ResponseEntity<ApiResponse<Page<ProyectoSeguimientoDTO>>> getAllDTOProyectoIdPag(
            @RequestParam("idProyecto") Long idProyecto,
            @RequestParam(defaultValue = "0")  int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "asc") String direction
    ) {
        Sort sort = direction.equalsIgnoreCase("desc")
                ? Sort.by(sortBy).descending()
                : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);

        Page<ProyectoSeguimientoEntity> pageEntities = service.findByProyectoId(idProyecto, pageable);

        Page<ProyectoSeguimientoDTO> pageDTO = pageEntities.map(this::toDTO);

        return ResponseEntity.ok(
            new ApiResponse<>(true, "Listado de seguimientos (DTO) paginado.", pageDTO, HttpStatus.OK.value())
        );
    }


    @PutMapping("/guardar")
    public ResponseEntity<ApiResponse<ProyectoSeguimientoEntity>> setAllDTOProyectoId(@RequestBody ProyectoSeguimientoDTO e) {
        LocalDateTime ahora = LocalDateTime.now();
        ProyectoSeguimientoEntity  reg = toEntity(e);
        reg.setFechaCreacion(ahora);
        reg.setFechaModificacion(ahora);
        reg = service.save(reg);
                
        return ResponseEntity.status(HttpStatus.CREATED)
        .body(new ApiResponse<>(true, "Seguimiento registrado guardado.", reg, HttpStatus.CREATED.value()));
    }

}
