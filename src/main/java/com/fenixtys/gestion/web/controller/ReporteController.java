package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.ReporteDTO;
import com.fenixtys.gestion.persistence.service.ReposrteService;
import com.fenixtys.gestion.web.api.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/reporte")
public class ReporteController {
    private final ReposrteService reporteService;

    public ReporteController(ReposrteService reporteService) {
        this.reporteService = reporteService;        
    }

    @GetMapping("/reporteproyectoSinbase64")
    public ResponseEntity<ApiResponse<ReporteDTO>> getReporteProyectoSinBase64(
            @RequestParam("proyectoId") Long proyectoId) {
        
        try {
            ReporteDTO reporte = reporteService.getFileAsSinBase64Json(proyectoId);            
            if (reporte != null && reporte.getProyecto() != null) {
                ApiResponse<ReporteDTO> response = new ApiResponse<>(
                    true,
                    "Relación persona–proyecto encontrada.",
                    reporte,
                    HttpStatus.OK.value()
                );
                return ResponseEntity.ok(response);
            } else {
                ApiResponse<ReporteDTO> response = new ApiResponse<>(
                    false,
                    "No existe relación entre la persona y el proyecto.",
                    null,
                    HttpStatus.NOT_FOUND.value()
                );
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            ApiResponse<ReporteDTO> response = new ApiResponse<>(
                false,
                "Error al procesar la solicitud: " + e.getMessage(),
                null,
                HttpStatus.INTERNAL_SERVER_ERROR.value()
            );
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    
    @GetMapping("/reporteproyeconbase64")
    public ResponseEntity<ApiResponse<ReporteDTO>> getReporteProyectoConBase64(
            @RequestParam("proyectoId") Long proyectoId) {
        
        try {
            ReporteDTO reporte = reporteService.getFileAsConBase64Json(proyectoId);
            
            if (reporte != null && reporte.getProyecto() != null) {
                ApiResponse<ReporteDTO> response = new ApiResponse<>(
                    true,
                    "Relación persona–proyecto encontrada.",
                    reporte,
                    HttpStatus.OK.value()
                );
                return ResponseEntity.ok(response);
            } else {
                ApiResponse<ReporteDTO> response = new ApiResponse<>(
                    false,
                    "No existe relación entre la persona y el proyecto.",
                    null,
                    HttpStatus.NOT_FOUND.value()
                );
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            ApiResponse<ReporteDTO> response = new ApiResponse<>(
                false,
                "Error al procesar la solicitud: " + e.getMessage(),
                null,
                HttpStatus.INTERNAL_SERVER_ERROR.value()
            );
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    
}