// src/main/java/com/fenixtys/gestion/persistence/service/DivipolaService.java
package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DivipolaCrudRepository;
import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class DivipolaService {

    private final DivipolaCrudRepository divipolaRepository;

    public DivipolaService(DivipolaCrudRepository divipolaRepository) {
        this.divipolaRepository = divipolaRepository;
    }

    /** Departamentos únicos ordenados por nombre. */
    public List<DepartamentoDTO> listarDepartamentos() {
        return divipolaRepository.findDistinctDepartamentos();
    }

    /** Municipios únicos por departamento (si es null/vacío, trae de todos). */
    public List<MunicipioDTO> listarMunicipiosPorDepartamento(String codigoDepartamento) {
        return divipolaRepository.findDistinctMunicipiosByDepartamento(normalizar(codigoDepartamento));
    }

    /** Búsqueda por dpto + filtro (en nombre o código). */
    public List<MunicipioDTO> buscarMunicipios(String codigoDepartamento, String filtro) {
        String cd = normalizar(codigoDepartamento);
        String f  = filtro == null ? "" : filtro.trim();
        return divipolaRepository.findFilteredMunicipiosByDepartamentoNombreCodigo(cd, f);
    }

    private String normalizar(String v) {
        if (v == null) return null;
        String t = v.trim();
        return t.isEmpty() ? null : t;
    }
}
