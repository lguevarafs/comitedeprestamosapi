package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DominioCrudRepository;
import com.fenixtys.gestion.persistence.crud.PersonaCrudRepository;
import com.fenixtys.gestion.persistence.dto.PersonaDTO;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import java.util.ArrayList;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

@Service
public class PersonaService {

    private final PersonaCrudRepository repository;
    
    private final DominioCrudRepository repositoryDominio;

    public PersonaService(PersonaCrudRepository repository, DominioCrudRepository repositoryDominio) {
        this.repository = repository;
        this.repositoryDominio = repositoryDominio;
    }

    /**
     * Retorna las personas paginadas en formato DTO
     */
    
    
    public List<PersonaEntity> getAll() {
        return repository.findAll();
    }

    public Optional<PersonaEntity> getById(Long id) {
        return repository.findById(id);
    }

    public PersonaEntity save(PersonaEntity persona) {
        return repository.save(persona);
    }

    public PersonaEntity update(Long id, PersonaEntity persona) {
        return repository.findById(id).map(existing -> {
            existing.setNombres(persona.getNombres());
            existing.setApellidos(persona.getApellidos());
            existing.setTipoDocumento(persona.getTipoDocumento());
            existing.setNumeroDocumento(persona.getNumeroDocumento());
            existing.setEmail(persona.getEmail());
            existing.setFoto(persona.getFoto());
            existing.setActivo(persona.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Persona no encontrada"));
    }

    /*public void delete(Long id) {
        repository.deleteById(id);
    }*/
    
        
    public Page<PersonaEntity> getAllPag(Boolean activo, Pageable pageable) {
        return repository.findAll(pageable);
    }
    
    
    
    
    public List<PersonaDTO> getAllDTO() {
        List<PersonaEntity>  perEntidad = repository.findAll();
        List<PersonaDTO>  perDTOList  = new ArrayList(); 
        for(PersonaEntity  reg : perEntidad){
            PersonaDTO perDTO = new PersonaDTO();
            perDTO.setId(reg.getId());
            perDTO.setNombres(reg.getNombres());
            perDTO.setApellidos(reg.getApellidos());
            perDTO.setEmail(reg.getEmail());
            perDTO.setNumeroDocumento(reg.getNumeroDocumento());
            perDTO.setFoto(reg.getFoto());
            perDTO.setActivo(reg.getActivo());
            perDTO.setFechaCreacion(reg.getFechaCreacion());
            perDTO.setFechaModificacion(reg.getFechaModificacion());
            perDTO.setIdtTpoDocumento(reg.getTipoDocumento().getId());
            perDTO.setTipoDocumento(reg.getTipoDocumento().getValor());
            perDTOList.add(perDTO);
        }
        return perDTOList;
    }
    
    public PersonaDTO updateDTO(Long id, PersonaDTO persona) {
        DominioEntity TipoDoc =  repositoryDominio.getById(persona.getIdtTpoDocumento());
        PersonaDTO personaRes = new PersonaDTO();        
        return repository.findById(id).map(existing -> {
            existing.setNombres(persona.getNombres());
            existing.setApellidos(persona.getApellidos());
            existing.setTipoDocumento(TipoDoc);
            existing.setNumeroDocumento(persona.getNumeroDocumento());
            existing.setEmail(persona.getEmail());
            existing.setFoto(persona.getFoto());
            existing.setActivo(persona.getActivo());
            PersonaEntity Respesta = null;
            Respesta=repository.save(existing);
            if(Respesta!=null){
                personaRes.setId(Respesta.getId());
                personaRes.setNombres(Respesta.getNombres());
                personaRes.setApellidos(Respesta.getApellidos());
                personaRes.setFoto(Respesta.getFoto());
                personaRes.setIdtTpoDocumento(Respesta.getTipoDocumento().getId());
                personaRes.setTipoDocumento(Respesta.getTipoDocumento().getValor());
                personaRes.setActivo(Respesta.getActivo());
                personaRes.setFechaCreacion(Respesta.getFechaCreacion());
                personaRes.setFechaModificacion(Respesta.getFechaModificacion());
            }            
            return personaRes;
        }).orElseThrow(() -> new RuntimeException("Persona no encontrada"));
    }
    
    
    public Optional<PersonaDTO> getByIdDTO(Long id) {
        Optional<PersonaEntity> perLis = repository.findById(id);        
        Optional<PersonaDTO> personaResO = Optional.empty();;
        PersonaDTO personaRes = new PersonaDTO();  
        if(perLis!=null){
              PersonaEntity per = perLis.get();
              PersonaDTO perDTO = new PersonaDTO();
              perDTO.setId(per.getId());
              perDTO.setNombres(per.getNombres());
              perDTO.setApellidos(per.getApellidos());
              perDTO.setFoto(per.getFoto());                                          
              perDTO.setIdtTpoDocumento(per.getTipoDocumento().getId());
              perDTO.setTipoDocumento(per.getTipoDocumento().getValor());
              perDTO.setActivo(per.getActivo());
              perDTO.setFechaCreacion(per.getFechaCreacion());
              perDTO.setFechaModificacion(per.getFechaModificacion());                            
              personaResO = Optional.of(perDTO);
        }                
        return personaResO;    
    }
}
