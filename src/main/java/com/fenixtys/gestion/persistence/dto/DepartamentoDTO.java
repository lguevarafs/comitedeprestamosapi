package com.fenixtys.gestion.persistence.dto;

public class DepartamentoDTO {
    private final String codigoDepartamento;
    private final String nombreDepartamento;

    public DepartamentoDTO(String codigoDepartamento, String nombreDepartamento) {
        this.codigoDepartamento = codigoDepartamento;
        this.nombreDepartamento = nombreDepartamento;
    }

    public String getCodigoDepartamento() { return codigoDepartamento; }
    public String getNombreDepartamento() { return nombreDepartamento; }
        
    
}
