package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class ProyectoPersonaDTO {
    private Long id;
    private Long perId;
    private String  perNombre;
    private Long pryId;
    private String  pryNombre;
    private Boolean pryActivo;
    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getPerId() {
        return perId;
    }

    public void setPerId(Long perId) {
        this.perId = perId;
    }

    public Long getPryId() {
        return pryId;
    }

    public void setPryId(Long pryId) {
        this.pryId = pryId;
    }

    public Boolean getPryActivo() {
        return pryActivo;
    }

    public void setPryActivo(Boolean pryActivo) {
        this.pryActivo = pryActivo;
    }

    public String getPerNombre() {
        return perNombre;
    }

    public void setPerNombre(String perNombre) {
        this.perNombre = perNombre;
    }

    public String getPryNombre() {
        return pryNombre;
    }

    public void setPryNombre(String pryNombre) {
        this.pryNombre = pryNombre;
    }

    public ProyectoPersonaDTO(Long id, Long perId, String perNombre, Long pryId, String pryNombre, Boolean pryActivo) {
        this.id = id;
        this.perId = perId;
        this.perNombre = perNombre;
        this.pryId = pryId;
        this.pryNombre = pryNombre;
        this.pryActivo = pryActivo;
    }

    
    
    
    public ProyectoPersonaDTO(Long id, Long perId, Long pryId, Boolean pryActivo) {
        this.id = id;
        this.perId = perId;
        this.pryId = pryId;
        this.pryActivo = pryActivo;
    }

    
    public ProyectoPersonaDTO(Long id, Long perId, Long pryId) {
        this.id = id;
        this.perId = perId;
        this.pryId = pryId;
    }
    
    public ProyectoPersonaDTO() {
        this.id = null;
        this.perId = null;
        this.pryId = null;
        this.pryActivo = null;
    }

               
    
}
