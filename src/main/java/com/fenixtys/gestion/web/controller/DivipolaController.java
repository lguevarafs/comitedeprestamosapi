package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import com.fenixtys.gestion.persistence.service.DivipolaService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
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

    @GetMapping("/departamentos")
    @Operation(summary = "Lista departamentos", description = "Retorna los departamentos únicos ordenados por nombre.")
    public List<DepartamentoDTO> listarDepartamentos() {
        return divipolaService.listarDepartamentos();
    }

    /**
     * Endpoint flexible:
     * - /api/divipola/municipios                 -> todos
     * - /api/divipola/municipios?departamento=05 -> por dpto
     * - /api/divipola/municipios?departamento=05&filtro=rio -> por dpto + filtro (nombre o código)
     * - /api/divipola/municipios?filtro=rio      -> filtro global
     */
    @GetMapping("/municipios")
    @Operation(
        summary = "Lista/busca municipios",
        description = "Permite filtrar por departamento (código DANE) y por texto (nombre o código)."
    )
    public List<MunicipioDTO> listarMunicipios(
            @RequestParam(name = "departamento", required = false) String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        if (filtro != null && !filtro.trim().isEmpty()) {
            return divipolaService.buscarMunicipios(codigoDepartamento, filtro);
        }
        return divipolaService.listarMunicipiosPorDepartamento(codigoDepartamento);
    }

    /**
     * Variante “restful” anidada:
     * - /api/divipola/departamentos/{codigo}/municipios
     * - /api/divipola/departamentos/{codigo}/municipios?filtro=rio
     */
    @GetMapping("/departamentos/{codigo}/municipios")
    @Operation(summary = "Municipios por departamento", description = "Versión anidada opcional.")
    public List<MunicipioDTO> listarMunicipiosPorDeptoPath(
            @PathVariable("codigo") String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        if (filtro != null && !filtro.trim().isEmpty()) {
            return divipolaService.buscarMunicipios(codigoDepartamento, filtro);
        }
        return divipolaService.listarMunicipiosPorDepartamento(codigoDepartamento);
    }
}

