package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.entity.SeguimientoEntity;
import com.fenixtys.gestion.persistence.repository.SeguimientoRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class SeguimientoService {

    private final SeguimientoRepository seguimientoRepository;

    public SeguimientoService(SeguimientoRepository seguimientoRepository) {
        this.seguimientoRepository = seguimientoRepository;
    }

    // Crear o actualizar un seguimiento
    public SeguimientoEntity guardar(SeguimientoEntity seguimiento) {
        return seguimientoRepository.save(seguimiento);
    }

    // Obtener un seguimiento por ID
    @Transactional(readOnly = true)
    public Optional<SeguimientoEntity> obtenerPorId(Long id) {
        return seguimientoRepository.findById(id);
    }

    // Listar todos los seguimientos
    @Transactional(readOnly = true)
    public List<SeguimientoEntity> listarTodos() {
        return seguimientoRepository.findAll();
    }

    // Eliminar un seguimiento
    public void eliminar(Long id) {
        seguimientoRepository.deleteById(id);
    }

    // Buscar seguimientos por persona
    @Transactional(readOnly = true)
    public List<SeguimientoEntity> buscarPorPersona(Long personaId) {
        return seguimientoRepository.findByPersona_Id(personaId);
    }

    // Buscar seguimientos por documento
    @Transactional(readOnly = true)
    public List<SeguimientoEntity> buscarPorDocumento(Long documentoId) {
        return seguimientoRepository.findByDocumento_Id(documentoId);
    }
}
