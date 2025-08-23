package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DocumentoCrudRepository;
import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DocumentoService {

    private final DocumentoCrudRepository repository;

    public DocumentoService(DocumentoCrudRepository repository) {
        this.repository = repository;
    }

    public List<DocumentoEntity> getAll() {
        return repository.findAll();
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
