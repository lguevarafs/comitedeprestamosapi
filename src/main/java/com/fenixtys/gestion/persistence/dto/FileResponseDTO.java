/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.dto;

/**
 *
 * @author luisc
 */
public class FileResponseDTO {
    private Long idFichero;
    private String filename;
    private String mimeType;
    private String base64;

    public String getFilename() {
        return filename;
    }

    public void setFilename(String filename) {
        this.filename = filename;
    }

    public String getMimeType() {
        return mimeType;
    }

    public void setMimeType(String mimeType) {
        this.mimeType = mimeType;
    }

    public String getBase64() {
        return base64;
    }

    public void setBase64(String base64) {
        this.base64 = base64;
    }

    public FileResponseDTO(Long idFichero, String filename, String mimeType, String base64) {
        this.idFichero = idFichero;
        this.filename = filename;
        this.mimeType = mimeType;
        this.base64 = base64;
    }

    public FileResponseDTO() {
        this.idFichero = null;
        this.filename = null;
        this.mimeType = null;
        this.base64 = null;
    }
    
    
    
}
