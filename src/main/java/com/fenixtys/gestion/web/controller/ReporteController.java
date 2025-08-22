package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.repository.DominioRepository;
import com.fenixtys.gestion.persistence.service.DivipolaService;
import com.fenixtys.gestion.persistence.service.ProyectoService;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 *
 * @author luisc
 */

@RestController
@RequestMapping("/api/documentos")
public class ReporteController {
    private final ProyectoService proyectoService;
    private final DivipolaService divipolaService;
    private final DominioRepository dominioRepository;

    public ReporteController(ProyectoService proyectoService,
                              DivipolaService divipolaService,
                              DominioRepository dominioRepository) {
        this.proyectoService = proyectoService;
        this.divipolaService = divipolaService;
        this.dominioRepository = dominioRepository;
    }

   
    
}
