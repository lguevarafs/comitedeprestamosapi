package com.fenixtys.gestion.persistence.entity;


import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.util.List;
import java.util.Objects;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(name = "divipola")
@Getter
@Setter
public class DivipolaEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "dvp_id", nullable = false)
    private Long id;

    @Column(name = "dvp_codigo_departamento", length = 5, nullable = false)
    private String codigoDepartamento;

    @Column(name = "dvp_nombre_departamento", length = 500, nullable = false)
    private String nombreDepartamento;

    @Column(name = "dvp_codigo_municipio", length = 20, nullable = false)
    private String codigoMunicipio;

    @Column(name = "dvp_nombre_municipio", length = 500, nullable = false)
    private String nombreMunicipio;

    @Column(name = "dvp_tipo", length = 500, nullable = false)
    private String tipo;

    // NOT NULL en DB -> usa primitivo
    @Column(name = "dvp_longitud", nullable = false)
    private double longitud;

    @Column(name = "dvp_latitud", nullable = false)
    private double latitud;

    @OneToMany(mappedBy = "ciudad", fetch = FetchType.LAZY)
    @ToString.Exclude
    private List<ProyectoEntity> proyectos = new java.util.ArrayList<>();
    
    public DivipolaEntity() {
    }

    public DivipolaEntity(String codigoDepartamento,
                    String nombreDepartamento,
                    String codigoMunicipio,
                    String nombreMunicipio,
                    String tipo,
                    double longitud,
                    double latitud) {
        this.codigoDepartamento = codigoDepartamento;
        this.nombreDepartamento = nombreDepartamento;
        this.codigoMunicipio = codigoMunicipio;
        this.nombreMunicipio = nombreMunicipio;
        this.tipo = tipo;
        this.longitud = longitud;
        this.latitud = latitud;
    }

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCodigoDepartamento() { return codigoDepartamento; }
    public void setCodigoDepartamento(String codigoDepartamento) { this.codigoDepartamento = codigoDepartamento; }

    public String getNombreDepartamento() { return nombreDepartamento; }
    public void setNombreDepartamento(String nombreDepartamento) { this.nombreDepartamento = nombreDepartamento; }

    public String getCodigoMunicipio() { return codigoMunicipio; }
    public void setCodigoMunicipio(String codigoMunicipio) { this.codigoMunicipio = codigoMunicipio; }

    public String getNombreMunicipio() { return nombreMunicipio; }
    public void setNombreMunicipio(String nombreMunicipio) { this.nombreMunicipio = nombreMunicipio; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public double getLongitud() { return longitud; }
    public void setLongitud(double longitud) { this.longitud = longitud; }

    public double getLatitud() { return latitud; }
    public void setLatitud(double latitud) { this.latitud = latitud; }

    // equals & hashCode por id
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof DivipolaEntity)) return false;
        DivipolaEntity other = (DivipolaEntity) o;
        return id != null && id.equals(other.id);
    }

    @Override
    public int hashCode() { return Objects.hashCode(id); }

    @Override
    public String toString() {
        return "Divipola{" +
                "id=" + id +
                ", codigoDepartamento='" + codigoDepartamento + '\'' +
                ", nombreDepartamento='" + nombreDepartamento + '\'' +
                ", codigoMunicipio='" + codigoMunicipio + '\'' +
                ", nombreMunicipio='" + nombreMunicipio + '\'' +
                ", tipo='" + tipo + '\'' +
                ", longitud=" + longitud +
                ", latitud=" + latitud +
                '}';
    }
}
