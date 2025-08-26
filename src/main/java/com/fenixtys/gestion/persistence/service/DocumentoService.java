package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DocumentoCrudRepository;
import com.fenixtys.gestion.persistence.crud.ProyectoCrudRepository;
import com.fenixtys.gestion.persistence.dto.DocumentoDTO;
import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import java.util.ArrayList;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DocumentoService {

    private final DocumentoCrudRepository repository;
    private final ProyectoCrudRepository repositoryPreoyecto;

    public DocumentoService(DocumentoCrudRepository repository,ProyectoCrudRepository repositoryPreoyecto) {
        this.repository = repository;
        this.repositoryPreoyecto= repositoryPreoyecto;
    }

    public List<DocumentoEntity> getAll() {
        return repository.findAll();
    }
    
    
    public List<DocumentoEntity> getPorActivar(Long idProyecto) {
        return repository.findNoAprobadosByProyectoId(idProyecto);
    }
    
    
    public List<DocumentoDTO> getPorActivarAll() {
        List<DocumentoDTO> resultado = new ArrayList();
        List<DocumentoEntity> tempral = repository.findNoAprobadosByProyectoIdFetch();        
        for(DocumentoEntity row: tempral){
            DocumentoDTO regis = new DocumentoDTO();            
            regis.setId(row.getId());
            regis.setProyectoId(row.getProyecto().getId());
            regis.setProyectoName(row.getProyecto().getNombres());
            regis.setDescripcion(row.getDescripcion());
            regis.setActivo(row.getActivo());
            regis.setFechaCreacion(row.getFechaCreacion());
            regis.setFechaModificacion(row.getFechaModificacion());
            resultado.add(regis);
        }
        return resultado;
    }

    
    public Optional<DocumentoEntity> getById(Long id) {
        return repository.findById(id);
    }

    public DocumentoEntity save(DocumentoEntity documento) {
        return repository.save(documento);
    }

    public DocumentoEntity update(Long id, DocumentoEntity documento) {
        return repository.findById(id).map(existing -> {
            existing.setDescripcion(documento.getDescripcion());
            existing.setTexto(documento.getTexto());
            existing.setTipo(documento.getTipo());
            existing.setProyecto(documento.getProyecto());
            existing.setActivo(documento.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Documento no encontrado"));
    }
/*
    public void delete(Long id) {
        repository.deleteById(id);
    }*/
}
