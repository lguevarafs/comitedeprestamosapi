package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.ProyectoCrudRepository;
import com.fenixtys.gestion.persistence.dto.ProyectoDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ProyectoService {

    private final ProyectoCrudRepository repository;
    

    public ProyectoService(ProyectoCrudRepository repository) {
        this.repository = repository;
    }

    public List<ProyectoEntity> getAll() {
        return repository.findAll();
    }
    
    public Page<ProyectoEntity> getAllPag(Pageable pageable) {
        return repository.findAll(pageable);
    }

    public Optional<ProyectoEntity> getById(Long id) {
        return repository.findById(id);
    }

    public ProyectoEntity save(ProyectoEntity proyecto) {
        return repository.save(proyecto);
    }

     // -------------------- BÚSQUEDAS --------------------

    @Transactional(readOnly = true)
    public List<ProyectoEntity> findByActivo(Boolean activo) {
        return repository.findByActivo(activo);
    }

    @Transactional(readOnly = true)
    public List<ProyectoEntity> findByNombre(String nombreExacto) {
        return repository.findByActivoTrueAndNombresIgnoreCase(nombreExacto);
    }

    @Transactional(readOnly = true)
    public List<ProyectoEntity> findByNombreContains(String fragmento) {
        return repository.findByActivoTrueAndNombresContainingIgnoreCase(fragmento);
    }

    @Transactional(readOnly = true)
    public Page<ProyectoEntity> search(String q, Boolean activo, Pageable pageable) {
        return repository.search(q, activo, pageable);
    }

    
    
    public ProyectoEntity update(Long id, ProyectoEntity proyecto) {
        return repository.findById(id).map(existing -> {
            existing.setNombres(proyecto.getNombres());
            existing.setPadre(proyecto.getPadre());
            existing.setActivo(proyecto.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Proyecto no encontrado"));
    }
    
    
    @Transactional(readOnly = true)
    public List<ProyectoDTO> getAllDTO() {
        return repository.findAllAsDto();
    }

    @Transactional(readOnly = true)
    public Optional<ProyectoDTO> getByIdDTO(Long id) {
        return repository.findDtoById(id);
    }

    @Transactional(readOnly = true)
    public Page<ProyectoDTO> searchDTO(String q, Boolean activo, Pageable pageable) {
        return repository.searchDto(q, activo, pageable);
    }
    
    @Transactional(readOnly = true)
    public List<ProyectoDTO> findByNombreContainsDTO(String fragmento) {
        List<ProyectoDTO> res = new ArrayList();
        List<ProyectoEntity> regs = repository.findByActivoTrueAndNombresContainingIgnoreCase(fragmento);
        for(ProyectoEntity row:regs){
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
            reg.setFecha(date);
            reg.setActivo(row.getActivo());
            res.add(reg);                        
        }
        return res;
    }
    

}
