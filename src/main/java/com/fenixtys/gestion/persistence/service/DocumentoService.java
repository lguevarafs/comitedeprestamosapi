package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DocumentoCrudRepository;
import com.fenixtys.gestion.persistence.entity.Documento;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DocumentoService {

    private final DocumentoCrudRepository repository;

    public DocumentoService(DocumentoCrudRepository repository) {
        this.repository = repository;
    }

    public List<Documento> getAll() {
        return repository.findAll();
    }

    public Optional<Documento> getById(Long id) {
        return repository.findById(id);
    }

    public Documento save(Documento documento) {
        return repository.save(documento);
    }

    public Documento update(Long id, Documento documento) {
        return repository.findById(id).map(existing -> {
            existing.setDescripcion(documento.getDescripcion());
            existing.setTexto(documento.getTexto());
            existing.setTipo(documento.getTipo());
            existing.setProyecto(documento.getProyecto());
            existing.setActivo(documento.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Documento no encontrado"));
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }
}
