package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoSeguimientoCrudRepository;
import com.fenixtys.gestion.persistence.dto.ProyectoSeguimientoDTO;
import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class ProyectoSeguimientoService {

    private final ProyectoSeguimientoCrudRepository proyectoSeguimintoRepository;

    public ProyectoSeguimientoService(ProyectoSeguimientoCrudRepository proyectoSeguimintoRepository) {
        this.proyectoSeguimintoRepository = proyectoSeguimintoRepository;
    }

    /* =========================================================
     * Transformaciones Entity ⇄ DTO
     * ========================================================= */
    public ProyectoSeguimientoDTO toDTO(ProyectoSeguimientoEntity e) {
        if (e == null) return null;
        ProyectoSeguimientoDTO dto = new ProyectoSeguimientoDTO();
        dto.setId(e.getId());
        dto.setIdPry(e.getIdPry());
        dto.setIdPer(e.getIdPer());
        dto.setSeRecogeEnPND(e.getSeRecogeEnPND());
        dto.setIdEsPertinte(e.getIdEsPertinte());
        dto.setIndicadores(e.getIndicadores());      // campo String en la entidad
        dto.setObservaciones(e.getObservaciones());
        dto.setUsopresupuestal(e.getUsopresupuestal());
        Date date = Date.from(e.getTiempoProyecto().atZone(ZoneId.systemDefault()).toInstant());
        dto.setTiempoProyecto(date);
        dto.setSeUsaAdiciona(e.getSeUsaAdiciona());
        dto.setActivo(e.getActivo());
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

    private void copyUpdatableFields(ProyectoSeguimientoEntity target, ProyectoSeguimientoEntity src) {
        target.setIdPry(src.getIdPry());
        target.setIdPer(src.getIdPer());
        target.setSeRecogeEnPND(src.getSeRecogeEnPND());
        target.setIdEsPertinte(src.getIdEsPertinte());
        target.setIndicadores(src.getIndicadores());
        target.setObservaciones(src.getObservaciones());
        target.setUsopresupuestal(src.getUsopresupuestal());
        target.setTiempoProyecto(src.getTiempoProyecto());
        target.setSeUsaAdiciona(src.getSeUsaAdiciona());
        target.setActivo(src.getActivo());
    }

    /* =========================================================
     * CRUD básico (Entity)
     * ========================================================= */
    public Optional<ProyectoSeguimientoEntity> obtenerPorId(Long id) {
        return proyectoSeguimintoRepository.findById(id);
    }

    public List<ProyectoSeguimientoEntity> listarTodo() {
        List<ProyectoSeguimientoEntity> out = new ArrayList<>();
        proyectoSeguimintoRepository.findAll().forEach(out::add); // CrudRepository devuelve Iterable
        return out;
    }

    @Transactional
    public ProyectoSeguimientoEntity crear(ProyectoSeguimientoEntity entidad) {
        LocalDateTime ahora = LocalDateTime.now();
        if (entidad.getFechaCreacion() == null) entidad.setFechaCreacion(ahora);
        entidad.setFechaModificacion(ahora);
        return proyectoSeguimintoRepository.save(entidad);
    }

    @Transactional
    public Optional<ProyectoSeguimientoEntity> actualizar(Long id, ProyectoSeguimientoEntity cambios) {
        return proyectoSeguimintoRepository.findById(id).map(actual -> {
            copyUpdatableFields(actual, cambios);
            actual.setFechaModificacion(LocalDateTime.now());
            return proyectoSeguimintoRepository.save(actual);
        });
    }
/*
    @Transactional
    public boolean eliminar(Long id) {
        if (!repository.existsById(id)) return false;
        repository.deleteById(id);
        return true;
    }
    */

    /* =========================================================
     * CRUD con DTO
     * ========================================================= */
    public Optional<ProyectoSeguimientoDTO> obtenerDtoPorId(Long id) {
        return proyectoSeguimintoRepository.findById(id).map(this::toDTO);
    }

    @Transactional
    public ProyectoSeguimientoDTO crearDesdeDTO(ProyectoSeguimientoDTO dto) {
        ProyectoSeguimientoEntity entidad = toEntity(dto);
        LocalDateTime ahora = LocalDateTime.now();
        entidad.setFechaCreacion(ahora);
        entidad.setFechaModificacion(ahora);
        ProyectoSeguimientoEntity saved = proyectoSeguimintoRepository.save(entidad);
        return toDTO(saved);
    }

    @Transactional
    public Optional<ProyectoSeguimientoDTO> actualizarDesdeDTO(Long id, ProyectoSeguimientoDTO dto) {
        ProyectoSeguimientoEntity cambios = toEntity(dto);
        return actualizar(id, cambios).map(this::toDTO);
    }
    
    
    public Page<ProyectoSeguimientoEntity> findByProyectoId(Long idProyecto, Pageable pageable) {
        return proyectoSeguimintoRepository.findByProyectoId(idProyecto, pageable);
    }
    

    /* =========================================================
     * Consultas específicas
     * ========================================================= */
    public List<ProyectoSeguimientoEntity> listarActivos() {
        return proyectoSeguimintoRepository.findByActivoTrue();
    }

    public List<ProyectoSeguimientoEntity> listarPorActivo(Boolean activo) {
        return proyectoSeguimintoRepository.findByActivo(activo);
    }

    public Page<ProyectoSeguimientoDTO> listarActivos(Pageable pageable) {
        return proyectoSeguimintoRepository.findAllByActivoTrue(pageable).map(this::toDTO);
    }

    public List<ProyectoSeguimientoEntity> listarPorProyectoId(Long idPry) {
        return proyectoSeguimintoRepository.findByIdPry(idPry);
    }

    public List<ProyectoSeguimientoEntity> listarPorProyectoIdYActivo(Long idPry, Boolean activo) {
        return proyectoSeguimintoRepository.findByIdPryAndActivo(idPry, activo);
    }

    public List<ProyectoSeguimientoEntity> listarPorPersonaId(Long idPer) {
        return  proyectoSeguimintoRepository.findByIdPer(idPer);
    }

    public List<ProyectoSeguimientoEntity> listarPorProyectoRelacion(Long proyectoId) {
        return  proyectoSeguimintoRepository.findByProyecto_Id(proyectoId);
    }



    public boolean existeSeguimientoActivoPorProyecto(Long idPry) {
        return  proyectoSeguimintoRepository.existsByIdPryAndActivoTrue(idPry);
    }

    /* =========================================================
     * Utilidades de estado
     * ========================================================= */
    @Transactional
    public Optional<ProyectoSeguimientoEntity> activar(Long id) {
        return cambiarEstado(id, true);
    }

    @Transactional
    public Optional<ProyectoSeguimientoEntity> desactivar(Long id) {
        return cambiarEstado(id, false);
    }

    private Optional<ProyectoSeguimientoEntity> cambiarEstado(Long id, boolean estado) {
        return  proyectoSeguimintoRepository.findById(id).map(ent -> {
            ent.setActivo(estado);
            ent.setFechaModificacion(LocalDateTime.now());
            return  proyectoSeguimintoRepository.save(ent);
        });
    }
}
