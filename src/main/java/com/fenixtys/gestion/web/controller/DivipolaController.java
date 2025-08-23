package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.DepartamentoDTO;
import com.fenixtys.gestion.persistence.dto.MunicipioDTO;
import com.fenixtys.gestion.persistence.entity.DivipolaEntity;
import com.fenixtys.gestion.persistence.service.DivipolaService;
import com.fenixtys.gestion.web.api.ApiResponse;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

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
    @Operation(
        summary = "Lista departamentos",
        description = "Retorna los departamentos únicos ordenados por nombre."
    )
    public ResponseEntity<ApiResponse<List<DepartamentoDTO>>> listarDepartamentos() {
        List<DepartamentoDTO> data = divipolaService.listarDepartamentos();
        return ResponseEntity.ok(new ApiResponse<>(true, "Listado de departamentos.", data, HttpStatus.OK.value()));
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
    public ResponseEntity<ApiResponse<List<MunicipioDTO>>> listarMunicipios(
            @RequestParam(name = "departamento", required = false) String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        String cd = trimOrNull(codigoDepartamento);
        String f  = trimOrNull(filtro);

        List<MunicipioDTO> data;
        String message;

        if (cd == null && f == null) {
            data = divipolaService.listarMunicipio(); // todos
            message = "Listado de municipios.";
        } else if (cd != null && f == null) {
            data = divipolaService.listarMunicipiosPorDepartamento(cd); // por dpto
            message = "Municipios del departamento " + cd + ".";
        } else {
            data = divipolaService.buscarMunicipios(cd, f == null ? "" : f); // con filtro (con o sin dpto)
            message = "Búsqueda de municipios"
                    + (cd != null ? " del departamento " + cd : "")
                    + " por filtro '" + f + "'.";
        }

        return ResponseEntity.ok(new ApiResponse<>(true, message, data, HttpStatus.OK.value()));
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
    public ResponseEntity<ApiResponse<List<MunicipioDTO>>> listarMunicipiosPorDepartamentoPath(
            @PathVariable("codigo") String codigoDepartamento,
            @RequestParam(name = "filtro", required = false) String filtro
    ) {
        String cd = trimOrNull(codigoDepartamento);
        if (cd == null) {
            return badRequest("El código de departamento es obligatorio.");
        }

        String f = trimOrNull(filtro);
        List<MunicipioDTO> data;
        String message;

        if (f != null) {
            data = divipolaService.buscarMunicipios(cd, f);
            message = "Búsqueda de municipios del departamento " + cd + " por filtro '" + f + "'.";
        } else {
            data = divipolaService.listarMunicipiosPorDepartamento(cd);
            message = "Municipios del departamento " + cd + ".";
        }

        return ResponseEntity.ok(new ApiResponse<>(true, message, data, HttpStatus.OK.value()));
    }

    
    // ---------------- Variante REST anidada ----------------
    /**
     * - /api/divipola/departamentos/{codigo}/municipios
     * - /api/divipola/departamentos/{codigo}/municipios?filtro=rio
     */
    @GetMapping("/municipio")
    @Operation(
        summary = "Municipios por departamento",
        description = "Lista municipios de un departamento. Si se envía 'filtro', busca por nombre o código."
    )
    public ResponseEntity<ApiResponse<MunicipioDTO>> MunicipiosPorDepartamentoPath(
           @RequestParam("idMunicipios") Long  idMunicipios            
    ) {
       
        if (idMunicipios == null) {
            return badRequest("El iddel municipio es obligatorio.");
        }        
        Optional<DivipolaEntity> dataw = divipolaService.getById(idMunicipios);
        MunicipioDTO data = new MunicipioDTO();
        data.setIdDivipola(dataw.get().getId());
        data.setCodigoMunicipio(dataw.get().getCodigoMunicipio());
        data.setNombreMunicipio(dataw.get().getNombreMunicipio());
        data.setLatitud(dataw.get().getLatitud());        
        data.setLongitud(dataw.get().getLongitud());
        data.setTipo(dataw.get().getTipo());
        String message = "Se obtubo municio";

        
        return ResponseEntity.ok(new ApiResponse<>(true, message, data, HttpStatus.OK.value()));
    }
    
    
    // ---------------- Utils ----------------
    private String trimOrNull(String v) {
        if (v == null) return null;
        String t = v.trim();
        return t.isEmpty() ? null : t;
    }

    // ---------------- Helpers uniformes (GENÉRICOS) ----------------
    private <T> ResponseEntity<ApiResponse<T>> badRequest(String message) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(new ApiResponse<>(false, message, null, HttpStatus.BAD_REQUEST.value()));
    }

    @SuppressWarnings("unused")
    private <T> ResponseEntity<ApiResponse<T>> notFound(String message) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ApiResponse<>(false, message, null, HttpStatus.NOT_FOUND.value()));
    }
}
