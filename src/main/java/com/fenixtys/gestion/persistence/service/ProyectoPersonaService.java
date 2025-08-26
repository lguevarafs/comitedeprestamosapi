package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoPersonaCrudRepository;
import com.fenixtys.gestion.persistence.dto.ProyectoPersonaDTO;
import com.fenixtys.gestion.persistence.entity.ProyectoPersonaEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class ProyectoPersonaService {

    private final ProyectoPersonaCrudRepository repository;

    public ProyectoPersonaService(ProyectoPersonaCrudRepository repository) {
        this.repository = repository;
    }

    // ---------- Lecturas básicas ----------

    @Transactional(readOnly = true)
    public List<ProyectoPersonaEntity> getAll() {
        return repository.findAll();
    }

    @Transactional(readOnly = true)
    public Optional<ProyectoPersonaEntity> getById(Long id) {
        return repository.findById(id);
    }

    // ---------- Filtros específicos ----------

    @Transactional(readOnly = true)
    public List<ProyectoPersonaEntity> getByActivo(Boolean activo) {
        return repository.findByActivo(activo);
    }

    @Transactional(readOnly = true)
    public List<ProyectoPersonaEntity> getByPersonaAndActivo(Long personaId, Boolean activo) {
        return repository.findByPersona_IdAndActivo(personaId, activo);
    }

    @Transactional(readOnly = true)
    public List<ProyectoPersonaEntity> getByProyectoAndActivo(Long proyectoId, Boolean activo) {
        // Asegúrate de corregir la firma en el repository:
        // List<ProyectoPersonaEntity> findByProyecto_IdAndActivo(Long proyectoId, Boolean activo);
        return repository.findByProyecto_IdAndActivo(proyectoId, activo);
    }

    @Transactional(readOnly = true)
    public Optional<ProyectoPersonaEntity> getByPersonaAndProyecto(Long personaId, Long proyectoId) {
        return repository.findByPersona_IdAndProyecto_Id(personaId, proyectoId);
    }

    @Transactional(readOnly = true)
    public Optional<ProyectoPersonaEntity> getByPersonaAndProyectoAndActivo(Long personaId, Long proyectoId) {
        return repository.findByPersona_IdAndProyecto_Id(personaId, proyectoId);
    }


        // ---------- Filtros específicos DTO----------

    @Transactional(readOnly = true)
    public List<ProyectoPersonaDTO> getByActivoDTO(Boolean activo) {
        List<ProyectoPersonaEntity> por  =  repository.findByActivo(activo);
        List<ProyectoPersonaDTO>   properlist= new ArrayList();
        for(ProyectoPersonaEntity row: por){
            ProyectoPersonaDTO reg = new ProyectoPersonaDTO();
            reg.setPerId(row.getId());
            reg.setPerNombre(row.getPersona().getNombres()+" "+row.getPersona().getApellidos());
            reg.setPryId(row.getProyecto().getId());
            reg.setPryNombre(row.getProyecto().getNombres());
            reg.setPryActivo(reg.getPryActivo());
            properlist.add(reg);
        }
        return properlist;
    }

    @Transactional(readOnly = true)
    public List<ProyectoPersonaDTO> getByPersonaAndActivoDTO(Long personaId, Boolean activo) {        
        List<ProyectoPersonaEntity> por  =  repository.findByPersona_IdAndActivo(personaId, activo);
        List<ProyectoPersonaDTO>   properlist= new ArrayList();
        for(ProyectoPersonaEntity row: por){
            ProyectoPersonaDTO reg = new ProyectoPersonaDTO();
            reg.setPerId(row.getId());
            reg.setPerNombre(row.getPersona().getNombres()+" "+row.getPersona().getApellidos());
            reg.setPryId(row.getProyecto().getId());
            reg.setPryNombre(row.getProyecto().getNombres());
            reg.setPryActivo(reg.getPryActivo());
            properlist.add(reg);
        }
        return properlist;
    }

    @Transactional(readOnly = true)
    public List<ProyectoPersonaDTO> getByProyectoAndActivoDTO(Long proyectoId, Boolean activo) {        
        List<ProyectoPersonaEntity> por  =  repository.findByProyecto_IdAndActivo(proyectoId, activo);
        List<ProyectoPersonaDTO>   properlist= new ArrayList();
        for(ProyectoPersonaEntity row: por){
            ProyectoPersonaDTO reg = new ProyectoPersonaDTO();
            reg.setPerId(row.getId());
            reg.setPerNombre(row.getPersona().getNombres()+" "+row.getPersona().getApellidos());
            reg.setPryId(row.getProyecto().getId());
            reg.setPryNombre(row.getProyecto().getNombres());
            reg.setPryActivo(reg.getPryActivo());
            properlist.add(reg);
        }
        return properlist;
    }

    @Transactional(readOnly = true)
    public ProyectoPersonaDTO getByPersonaAndProyectoDTO(Long personaId, Long proyectoId) {        
        Optional<ProyectoPersonaEntity> por  =  repository.findByPersona_IdAndProyecto_Id(personaId, proyectoId);
        ProyectoPersonaDTO   properlist= new ProyectoPersonaDTO();        
        ProyectoPersonaDTO reg = new ProyectoPersonaDTO();
        reg.setPerId(reg.getPerId());
        reg.setPryId(reg.getPryId());
        reg.setPryActivo(reg.getPryActivo());
        return properlist;
    }

    
   
    // ---------- Crear / Actualizar ----------

    @Transactional
    public ProyectoPersonaEntity save(ProyectoPersonaEntity proyectoPersona) {
        // default de activo si viene nulo
        if (proyectoPersona.getActivo() == null) {
            proyectoPersona.setActivo(Boolean.TRUE);
        }
        LocalDateTime now = LocalDateTime.now();
        // setear timestamps
        proyectoPersona.setFechaCreacion(
                proyectoPersona.getFechaCreacion() == null ? now : proyectoPersona.getFechaCreacion()
        );
        proyectoPersona.setFechaModificacion(now);

        return repository.save(proyectoPersona);
    }

    @Transactional
    public ProyectoPersonaEntity update(Long id, ProyectoPersonaEntity proyectoPersona) {
        return repository.findById(id).map(existing -> {
            existing.setPersona(proyectoPersona.getPersona());
            existing.setProyecto(proyectoPersona.getProyecto());
            existing.setActivo(proyectoPersona.getActivo());
            // mantener fechaCreacion y actualizar fechaModificacion
            existing.setFechaModificacion(LocalDateTime.now());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("ProyectoPersona no encontrado con id " + id));
    }

    // ---------- Helpers de estado ----------

    @Transactional
    public ProyectoPersonaEntity activate(Long id) {
        return setActivo(id, true);
    }

    @Transactional
    public ProyectoPersonaEntity deactivate(Long id) {
        return setActivo(id, false);
    }

    private ProyectoPersonaEntity setActivo(Long id, boolean activo) {
        ProyectoPersonaEntity entity = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("ProyectoPersona no encontrado con id " + id));
        entity.setActivo(activo);
        entity.setFechaModificacion(LocalDateTime.now());
        return repository.save(entity);
    }
}
