package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.DocumentoCrudRepository;
import com.fenixtys.gestion.persistence.crud.DominioCrudRepository;
import com.fenixtys.gestion.persistence.crud.ProyectoCrudRepository;
import com.fenixtys.gestion.persistence.crud.ProyectoSeguimientoCrudRepository;
import com.fenixtys.gestion.persistence.dto.FileResponseDTO;
import com.fenixtys.gestion.persistence.dto.ProyectoDTO;
import com.fenixtys.gestion.persistence.dto.ProyectoSeguimientoDTO;
import com.fenixtys.gestion.persistence.dto.ReporteDTO;
import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoSeguimientoEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import java.util.logging.Level;
import java.util.logging.Logger;

@Service
@Transactional(readOnly = true)
public class ReposrteService {
    
    private static final Logger logger = Logger.getLogger(ReposrteService.class.getName());
    
    private final ProyectoCrudRepository proyectoRepository;
    private final DocumentoCrudRepository docRepository;
    private final DominioCrudRepository repositoryDominio;
    private final ProyectoSeguimientoCrudRepository proyectoSeguimientoRepository;
    
    private final Path UPLOAD_DIR_DOCS = Paths.get("/home/lguevara/amazon/uploads/docs");

    public ReposrteService(DocumentoCrudRepository docRepository,
                          ProyectoCrudRepository proyectoRepository,
                          DominioCrudRepository repositoryDominio,
                          ProyectoSeguimientoCrudRepository proyectoSeguimientoRepository) {
        this.repositoryDominio = repositoryDominio;
        this.docRepository = docRepository;
        this.proyectoRepository = proyectoRepository;
        this.proyectoSeguimientoRepository = proyectoSeguimientoRepository;
    }
    
    public List<ReporteDTO> getFileAsSinBase64Json(List<Long> idProyectoList) {
        List<ReporteDTO> reports = new ArrayList<>();
        for(Long id : idProyectoList){
            ReporteDTO temporal = getFileAsSinBase64Json(id);
            reports.add(temporal);
        }
        return reports;
    }
    
    public ReporteDTO getFileAsSinBase64Json(Long idProyecto) {
        Optional<ProyectoEntity> proyectoOpt = proyectoRepository.findById(idProyecto);
        if (proyectoOpt.isEmpty()) {
            return null;
        }
        
        ReporteDTO reporte = new ReporteDTO();
        ProyectoDTO proyectoDTO = toDTOProyecto(proyectoOpt.get());
        
        if (proyectoDTO != null) {
            
            LocalDateTime localDateTime1 =proyectoDTO.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
            LocalDateTime localDateTime2 =proyectoDTO.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
            Date date = Date.from(proyectoOpt.get().getCrea().atZone(ZoneId.systemDefault()).toInstant());        
            
            proyectoDTO.setFechaCrea(date);
            reporte.setProyecto(proyectoDTO);
            reporte.setFechaIniciProyecto(localDateTime1);
            reporte.setFechaFinProyecto(localDateTime2);
            reporte.setValorPresupuestal(proyectoDTO.getValorPresupuestal());
            
            List<ProyectoSeguimientoEntity> seguimientos = proyectoSeguimientoRepository.findByIdPry(idProyecto);
            List<ProyectoSeguimientoDTO> listaSeg = new ArrayList<>();
            BigDecimal usoPresupuestal = BigDecimal.ZERO;
            BigDecimal valorPresupuestal = reporte.getValorPresupuestal() != null ? 
                reporte.getValorPresupuestal() : BigDecimal.ZERO;
            
            for(ProyectoSeguimientoEntity seguimiento : seguimientos){
                ProyectoSeguimientoDTO seguimientoDTO = toProyectoSeguimientoDTO(seguimiento);
                listaSeg.add(seguimientoDTO);
                
                if(Boolean.TRUE.equals(seguimientoDTO.getSeUsaAdiciona())){
                    usoPresupuestal = usoPresupuestal.add(
                        seguimientoDTO.getUsopresupuestal() != null ? 
                        seguimientoDTO.getUsopresupuestal() : BigDecimal.ZERO
                    );
                } else {
                    if(seguimientoDTO.getFechaModificacion() != null){
                        if (seguimientoDTO.getFechaModificacion().isAfter(reporte.getFechaFinProyecto())) {
                            reporte.setFechaFinProyecto(seguimientoDTO.getFechaModificacion());
                        }
                    }
                    if(seguimientoDTO.getUsopresupuestal() != null) {
                        valorPresupuestal = valorPresupuestal.add(seguimientoDTO.getUsopresupuestal());
                    }
                }
            }
            
            reporte.setValorEjecutado(usoPresupuestal);
            reporte.setValorPresupuestal(valorPresupuestal);
            reporte.setSeguimintos(listaSeg);
            
            List<DocumentoEntity> documentos = docRepository.findByProyectoId(idProyecto);
            List<FileResponseDTO> docsDTO = new ArrayList<>();
            
            for(DocumentoEntity documento : documentos){
                try {
                    FileResponseDTO archivo = getDocumentoEntityFileAsBase64Json(documento.getId(), documento);
                    archivo.setBase64(""); // Limpiar base64 para versión sin archivos
                    docsDTO.add(archivo);
                } catch (IOException ex) {
                    logger.log(Level.SEVERE, "Error al procesar documento ID: " + documento.getId(), ex);
                }
            }
            
            reporte.setFileResponse(docsDTO);
        }
        
        return reporte;
    }
    
    
    
    public ReporteDTO getFileAsConBase64Json(Long idProyecto) {
        Optional<ProyectoEntity> proyectoOpt = proyectoRepository.findById(idProyecto);
        if (proyectoOpt.isEmpty()) {
            return null;
        }
        
        ReporteDTO reporte = new ReporteDTO();
        ProyectoDTO proyectoDTO = toDTOProyecto(proyectoOpt.get());
        
        if (proyectoDTO != null) {
            LocalDateTime localDateTime1 =proyectoDTO.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
            LocalDateTime localDateTime2 =proyectoDTO.getFecha().toInstant()
                                         .atZone(ZoneId.systemDefault())
                                         .toLocalDateTime();
            Date date = Date.from(proyectoOpt.get().getCrea().atZone(ZoneId.systemDefault()).toInstant());        
            
            proyectoDTO.setFechaCrea(date);
            reporte.setProyecto(proyectoDTO);
            reporte.setFechaIniciProyecto(localDateTime1);
            reporte.setFechaFinProyecto(localDateTime2);
            reporte.setValorPresupuestal(proyectoDTO.getValorPresupuestal());
            
            List<ProyectoSeguimientoEntity> seguimientos = proyectoSeguimientoRepository.findByIdPry(idProyecto);
            List<ProyectoSeguimientoDTO> listaSeg = new ArrayList<>();
            BigDecimal usoPresupuestal = BigDecimal.ZERO;
            BigDecimal valorPresupuestal = reporte.getValorPresupuestal() != null ? 
                reporte.getValorPresupuestal() : BigDecimal.ZERO;
            
            for(ProyectoSeguimientoEntity seguimiento : seguimientos){
                ProyectoSeguimientoDTO seguimientoDTO = toProyectoSeguimientoDTO(seguimiento);
                listaSeg.add(seguimientoDTO);
                
                if(Boolean.TRUE.equals(seguimientoDTO.getSeUsaAdiciona())){
                    usoPresupuestal = usoPresupuestal.add(
                        seguimientoDTO.getUsopresupuestal() != null ? 
                        seguimientoDTO.getUsopresupuestal() : BigDecimal.ZERO
                    );
                } else {
                    if(seguimientoDTO.getFechaModificacion() != null){
                        if (seguimientoDTO.getFechaModificacion().isAfter(reporte.getFechaFinProyecto())) {
                            reporte.setFechaFinProyecto(seguimientoDTO.getFechaModificacion());
                        }
                    }
                    if(seguimientoDTO.getUsopresupuestal() != null) {
                        valorPresupuestal = valorPresupuestal.add(seguimientoDTO.getUsopresupuestal());
                    }
                }
            }
            
            reporte.setValorEjecutado(usoPresupuestal);
            reporte.setValorPresupuestal(valorPresupuestal);
            reporte.setSeguimintos(listaSeg);
            
            List<DocumentoEntity> documentos = docRepository.findByProyectoId(idProyecto);
            List<FileResponseDTO> docsDTO = new ArrayList<>();
            
            for(DocumentoEntity documento : documentos){
                try {
                    FileResponseDTO archivo = getDocumentoEntityFileAsBase64Json(documento.getId(), documento);                    
                    docsDTO.add(archivo);
                } catch (IOException ex) {
                    logger.log(Level.SEVERE, "Error al procesar documento ID: " + documento.getId(), ex);
                }
            }
            
            reporte.setFileResponse(docsDTO);
        }
        
        return reporte;
    }
    
    
    // Métodos de conversión (mantenidos igual pero corregidos)
    public ProyectoSeguimientoDTO toProyectoSeguimientoDTO(ProyectoSeguimientoEntity entity) {
        if (entity == null) {
            return null;
        }
        
        ProyectoSeguimientoDTO dto = new ProyectoSeguimientoDTO();
        dto.setId(entity.getId());
        dto.setIdPry(entity.getIdPry());
        dto.setIdPer(entity.getIdPer());
        dto.setSeRecogeEnPND(entity.getSeRecogeEnPND());
        dto.setIdEsPertinte(entity.getIdEsPertinte());
        dto.setIndicadores(entity.getIndicadores());
        dto.setObservaciones(entity.getObservaciones());
        dto.setUsopresupuestal(entity.getUsopresupuestal());
        Date date = Date.from(entity.getTiempoProyecto().atZone(ZoneId.systemDefault()).toInstant());
        dto.setTiempoProyecto(date);
        dto.setSeUsaAdiciona(entity.getSeUsaAdiciona());
        dto.setActivo(entity.getActivo());
        dto.setFechaCreacion(entity.getFechaCreacion());
        dto.setFechaModificacion(entity.getFechaModificacion());
        
        return dto;
    }
    
    public ProyectoDTO toDTOProyecto(ProyectoEntity entity) {
        if (entity == null) {
            return null;
        }
        return new ProyectoDTO(
            entity.getId(),
            entity.getPadre(),
            entity.getNombres(),
            entity.getEntidadCompetenteGeneral() != null ? entity.getEntidadCompetenteGeneral().getId() : null,
            entity.getResponsableSeguimiento() != null ? entity.getResponsableSeguimiento().getId() : null,
            entity.getCiudad() != null ? entity.getCiudad().getId() : null,
            entity.getEjeTema(),
            entity.getEntidadCompetenteDetallado(),
            entity.getCoordinacion() != null ? entity.getCoordinacion().getId() : null,
            entity.getValorPresupuestal(),
            entity.getFechaDate(),
            entity.getActivo()
        );
    }
    
    public FileResponseDTO getDocumentoEntityFileAsBase64Json(Long idDoc, DocumentoEntity documento) throws IOException {
        String sProyecto = Long.toString(documento.getProyecto().getId());
        Path baseDir = UPLOAD_DIR_DOCS.resolve(sProyecto);
        Path target = baseDir.resolve(documento.getDescripcion()).normalize();
        
        if (!Files.exists(target)) {
            throw new IOException("Archivo no encontrado: " + target);
        }
        
        byte[] fileContent = Files.readAllBytes(target);
        String mimeType = Files.probeContentType(target);
        String base64 = Base64.getEncoder().encodeToString(fileContent);
        
        return new FileResponseDTO(
            idDoc,
            target.getFileName().toString(),
            mimeType,
            base64
        );
    }
}