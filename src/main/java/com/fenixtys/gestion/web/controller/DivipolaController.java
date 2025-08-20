package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import com.fenixtys.gestion.persistence.service.DivipolaService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/divipola")
@Tag(name = "Divipola", description = "Catálogos de departamentos y municipios")
public class DivipolaController {

    private final DivipolaService divipolaService;

    public DivipolaController(DivipolaService divipolaService) {
        this.divipolaService = divipolaService;
    }

    // ---------------- Departamentos ----------------

    @GetMapping("/departamentos")
    @Operation(summary = "Lista departamentos", description = "Retorna los departamentos únicos ordenados por nombre.")
    public ResponseEntity<List<DepartamentoDTO>> listarDepartamentos() {
        return ResponseEntity.ok(divipolaService.listarDepartamentos());
    }

    // ---------------- Municipios (endpoint flexible con query params) ----------------
    /**
     * Soporta:
     * - /api/divipola/municipios
     * - /api/divipola/municipios?departamento=05
     * - /api/divipola/municipios?filtro=rio
     * - /api/divipola/municipios?departamento=05&filtro=rio
     */
    @GetMapping("/municipios")
    @Operation(
        summary = "Lista/busca municipios",
        description = "Permite filtrar por departamento (código DANE) y/o por texto (nombre o código)."
    )
    public ResponseEntity<List<MunicipioDTO>> listarMunicipios(
            @RequestParam(name = "departamento", required = false) String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        String cd = trimOrNull(codigoDepartamento);
        String f  = trimOrNull(filtro);

        if (cd == null && f == null) {
            return ResponseEntity.ok(divipolaService.listarMunicipio()); // todos
        }
        if (cd != null && f == null) {
            return ResponseEntity.ok(divipolaService.listarMunicipiosPorDepartamento(cd)); // por dpto
        }
        // con filtro (con o sin dpto)
        return ResponseEntity.ok(divipolaService.buscarMunicipios(cd, f == null ? "" : f));
    }

    // ---------------- Variante REST anidada ----------------
    /**
     * - /api/divipola/departamentos/{codigo}/municipios
     * - /api/divipola/departamentos/{codigo}/municipios?filtro=rio
     */
    @GetMapping("/departamentos/{codigo}/municipios")
    @Operation(
        summary = "Municipios por departamento",
        description = "Lista municipios de un departamento. Si se envía 'filtro', busca por nombre o código."
    )
    public ResponseEntity<List<MunicipioDTO>> listarMunicipiosPorDepartamentoPath(
            @PathVariable("codigo") String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        String f = trimOrNull(filtro);
        if (f != null) {
            return ResponseEntity.ok(divipolaService.buscarMunicipios(trimOrNull(codigoDepartamento), f));
        }
        return ResponseEntity.ok(divipolaService.listarMunicipiosPorDepartamento(trimOrNull(codigoDepartamento)));
    }

    // ---------------- Utils ----------------
    private String trimOrNull(String v) {
        if (v == null) return null;
        String t = v.trim();
        return t.isEmpty() ? null : t;
    }
}
