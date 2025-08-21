package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DivipolaCrudRepository;
import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional(readOnly = true)
public class DivipolaService {

    private final DivipolaCrudRepository divipolaRepository;
     

    public DivipolaService(DivipolaCrudRepository divipolaRepository) {
        this.divipolaRepository = divipolaRepository;
    }

    public Optional<DivipolaEntity> getById(Long id) {
        return divipolaRepository.findById(id);
    }
    
    /** Departamentos únicos ordenados por nombre. */
    public List<DepartamentoDTO> listarDepartamentos() {
        return divipolaRepository.findDistinctDepartamentos();
    }
    
    /** Departamentos únicos ordenados por nombre. */
    public List<MunicipioDTO> listarMunicipio() {
        return divipolaRepository.findDistinctAllMunicipios();
    }

    /** Municipios únicos por departamento (si es null/vacío, trae de todos). */
    public List<MunicipioDTO> listarMunicipiosPorDepartamento(String codigoDepartamento) {
        return divipolaRepository.findFilteredMunicipiosByCodigoDepAsc(codigoDepartamento);
    }

    /** Búsqueda por dpto + filtro (en nombre o código). */
    public List<MunicipioDTO> buscarMunicipios(String codigoDepartamento, String filtro) {
        String cd = normalizar(codigoDepartamento);
        String f  = filtro == null ? "" : filtro.trim();
        return divipolaRepository.findFilteredMunicipiosByDepartamentoCodigoAsc(cd, f);
    }

    private String normalizar(String v) {
        if (v == null) return null;
        String t = v.trim();
        return t.isEmpty() ? null : t;
    }
}
