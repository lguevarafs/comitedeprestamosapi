package com.fenixtys.gestion.persistence.dto;




public class MunicipioDTO{
      private  long   idDivipola;
      private  String codigoMunicipio;
      private  String nombreMunicipio;
      private  String codigoDepartamento;
      private  String nombreDepartamento;
      private  String tipo;
      private  Double  longitud;
      private  Double  latitud;

    public long getIdDivipola() {
        return idDivipola;
    }

    public void setIdDivipola(long idDivipola) {
        this.idDivipola = idDivipola;
    }

      
      
    public String getCodigoMunicipio() {
        return codigoMunicipio;
    }

    public void setCodigoMunicipio(String codigoMunicipio) {
        this.codigoMunicipio = codigoMunicipio;
    }

    public String getNombreMunicipio() {
        return nombreMunicipio;
    }

    public void setNombreMunicipio(String nombreMunicipio) {
        this.nombreMunicipio = nombreMunicipio;
    }

    public String getCodigoDepartamento() {
        return codigoDepartamento;
    }

    public void setCodigoDepartamento(String codigoDepartamento) {
        this.codigoDepartamento = codigoDepartamento;
    }

    public String getNombreDepartamento() {
        return nombreDepartamento;
    }

    public void setNombreDepartamento(String nombreDepartamento) {
        this.nombreDepartamento = nombreDepartamento;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public Double  getLongitud() {
        return longitud;
    }

    public void setLongitud(Double  longitud) {
        this.longitud = longitud;
    }

    public Double  getLatitud() {
        return latitud;
    }

    public void setLatitud(Double  latitud) {
        this.latitud = latitud;
    }

    public MunicipioDTO(String codigoMunicipio, String nombreMunicipio, String codigoDepartamento, String nombreDepartamento, String tipo, Double  longitud, Double  latitud) {
        this.codigoMunicipio = codigoMunicipio;
        this.nombreMunicipio = nombreMunicipio;
        this.codigoDepartamento = codigoDepartamento;
        this.nombreDepartamento = nombreDepartamento;
        this.tipo = tipo;
        this.longitud = longitud;
        this.latitud = latitud;
    }

    public MunicipioDTO(long idDivipola, String codigoMunicipio, String nombreMunicipio, String codigoDepartamento, String nombreDepartamento, String tipo, Double  longitud, Double  latitud) {
        this.idDivipola = idDivipola;
        this.codigoMunicipio = codigoMunicipio;
        this.nombreMunicipio = nombreMunicipio;
        this.codigoDepartamento = codigoDepartamento;
        this.nombreDepartamento = nombreDepartamento;
        this.tipo = tipo;
        this.longitud = longitud;
        this.latitud = latitud;
    }

    
    
    public MunicipioDTO() {
        this.codigoMunicipio = null;
        this.nombreMunicipio = null;
        this.codigoDepartamento = null;
        this.nombreDepartamento = null;
        this.tipo = null;
        this.longitud = null;
        this.latitud = null;
        this.idDivipola =0;
    }

    public MunicipioDTO(Long id, String codigoMunicipio, String nombreMunicipio,
                    String tipo, Double longitud, Double latitud) {
        this.idDivipola = id;
        this.codigoMunicipio = codigoMunicipio;
        this.nombreMunicipio = nombreMunicipio;
        this.tipo = tipo;
        this.longitud = longitud;
        this.latitud = latitud;        
    }
}
