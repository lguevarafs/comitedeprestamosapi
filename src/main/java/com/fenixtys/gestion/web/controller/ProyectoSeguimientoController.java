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
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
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
        Date date = Date.from(e.getTiempoProyecto().atZone(ZoneId.systemDefault()).toInstant());
        dto.setTiempoProyecto(date);
        dto.setFechaCreacion(e.getFechaCreacion());
        dto.setFechaModificacion(e.getFechaModificacion());
        return dto;
    }        
    
    
    public ProyectoSeguimientoEntity toEntity(ProyectoSeguimientoDTO dto) {
        if (dto == null) return null;
        ProyectoSeguimientoEntity e = new ProyectoSeguimientoEntity();
        e.setId(dto.getId());
        e.setIdPry(dto.getIdPry());
        e.setIdPer(dto.getIdPer());
        e.setSeRecogeEnPND(dto.getSeRecogeEnPND());
        e.setIdEsPertinte(dto.getIdEsPertinte());
        e.setIndicadores(dto.getIndicadores());      // campo String en la entidad
        e.setObservaciones(dto.getObservaciones());
        e.setUsopresupuestal(dto.getUsopresupuestal());        
        ZoneId zone = ZoneId.systemDefault();
        LocalDateTime ldt = dto.getTiempoProyecto().toInstant().atZone(zone).toLocalDateTime();

        e.setTiempoProyecto(ldt);
        e.setSeUsaAdiciona(dto.getSeUsaAdiciona());
        e.setActivo(dto.getActivo());
        e.setFechaCreacion(dto.getFechaCreacion());
        e.setFechaModificacion(dto.getFechaModificacion());
        return e;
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
    
    @PostMapping(value = "/dto/registro", produces = "application/json")
    public ResponseEntity<ApiResponse<ProyectoSeguimientoDTO>> registrarDto(
            @RequestBody ProyectoSeguimientoDTO body
    ) {
        LocalDateTime ahora = LocalDateTime.now();

        ProyectoSeguimientoEntity ent = toEntity(body);
        ent.setFechaCreacion(ahora);
        ent.setFechaModificacion(ahora);
        if(ent.getTiempoProyecto()==null){
            ent.setTiempoProyecto(ahora);
        }else{
            if(ent.getTiempoProyecto().toString().length()<=0){
                    ent.setTiempoProyecto(ahora);
            }
        }
        ent.setId(null); 

        ent = service.save(ent);

        ProyectoSeguimientoDTO dto = toDTO(ent);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(new ApiResponse<>(true, "Seguimiento registrado guardado.", dto, HttpStatus.CREATED.value()));
    }



/*    @PostMapping("/registro")
    public ResponseEntity<ApiResponse<ProyectoSeguimientoEntity>> setAllDTOProyectoId(@RequestBody ProyectoSeguimientoDTO e) {
        LocalDateTime ahora = LocalDateTime.now();
        ProyectoSeguimientoEntity  reg = toEntity(e);
        reg.setFechaCreacion(ahora);
        reg.setFechaModificacion(ahora);
        /*if(e.getTiempoProyecto()!=null){
            ZoneId zone = ZoneId.systemDefault();
            System.out.println("Tiempo"+e.getTiempoProyecto().toString());
            LocalDateTime ldt = e.getTiempoProyecto().toInstant().atZone(zone).toLocalDateTime();
            reg.setTiempoProyecto(ldt);
        }else{
            reg.setTiempoProyecto(ahora);
        }*/
/*        
        reg = service.save(reg);
                
        return ResponseEntity.status(HttpStatus.CREATED)
        .body(new ApiResponse<>(true, "Seguimiento registrado guardado.", reg, HttpStatus.CREATED.value()));
    }
*/


}
