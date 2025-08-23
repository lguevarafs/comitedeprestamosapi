package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.dto.UploadDTO;
import com.fenixtys.gestion.persistence.entity.DocumentoEntity;
import com.fenixtys.gestion.persistence.entity.DominioEntity;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.ProyectoEntity;
import com.fenixtys.gestion.persistence.repository.DominioRepository;
import com.fenixtys.gestion.persistence.service.DocumentoService;
import com.fenixtys.gestion.persistence.service.ExcelService;
import com.fenixtys.gestion.persistence.service.OcrPdfService;
import com.fenixtys.gestion.persistence.service.PdfTextService;
import com.fenixtys.gestion.persistence.service.PersonaService;
import com.fenixtys.gestion.persistence.service.ProyectoService;
import com.fenixtys.gestion.persistence.service.WordTextService;
import com.fenixtys.gestion.web.api.ApiResponse;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.file.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * Controlador de carga de archivos con respuestas JSON uniformes (ApiResponse<>)
 */
@RestController
@RequestMapping("/api/files")
public class FileUploadController {

    private final ExcelService excelService;
    private final OcrPdfService ocrPdfService;
    private final WordTextService wordTextService;
    private final PersonaService personaService;
    private final DocumentoService documentoService;
    private final ProyectoService proyectoService;
    private final DominioRepository dominioRepository;

    // Usa Path en lugar de String
    private static final Path UPLOAD_DIR_FOTOS = Paths.get("/home/lguevara/amazon/uploads/fotos");
    private static final Path UPLOAD_DIR_DOCS  = Paths.get("/home/lguevara/amazon/uploads/docs");
    
    
    public FileUploadController(
            PdfTextService pdfTextService,
            ExcelService excelService,
            OcrPdfService ocrPdfService,
            WordTextService wordTextService,
            PersonaService personaService,
            DocumentoService documentoService,
            ProyectoService proyectoService,
            DominioRepository dominioRepository) {
        this.excelService = excelService;
        this.ocrPdfService = ocrPdfService;
        this.wordTextService = wordTextService;
        this.personaService = personaService;
        this.documentoService = documentoService;
        this.proyectoService = proyectoService;
        this.dominioRepository = dominioRepository;
    }

    // =========================== Helpers JSON uniformes ===========================

    private <T> ResponseEntity<ApiResponse<T>> ok(String message, T data) {
        return ResponseEntity.ok(new ApiResponse<>(true, message, data, HttpStatus.OK.value()));
    }

    private <T> ResponseEntity<ApiResponse<T>> created(String location, String message, T data) {
        return ResponseEntity.created(URI.create(location))
                .body(new ApiResponse<>(true, message, data, HttpStatus.CREATED.value()));
    }

    private <T> ResponseEntity<ApiResponse<T>> badRequest(String message) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(new ApiResponse<>(false, message, null, HttpStatus.BAD_REQUEST.value()));
    }

    private <T> ResponseEntity<ApiResponse<T>> serverError(String message) {
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(new ApiResponse<>(false, message, null, HttpStatus.INTERNAL_SERVER_ERROR.value()));
    }

    // =========================== Persistencia de metadatos ===========================

    private void registrarDocumento(Long idProyecto, Long idTipoFichero, UploadDTO fichero) {
        ProyectoEntity proyecto = proyectoService.getById(idProyecto)
                .orElseThrow(() -> new IllegalArgumentException("Proyecto no encontrado: " + idProyecto));

        DominioEntity tipo = dominioRepository.findById(idTipoFichero)
                .orElseThrow(() -> new IllegalArgumentException("Tipo de fichero no encontrado: " + idTipoFichero));

        LocalDateTime ahora = LocalDateTime.now();
        DocumentoEntity doc = new DocumentoEntity();
        doc.setActivo(Boolean.TRUE);
        doc.setAprobado(Boolean.FALSE);
        doc.setDescripcion(fichero.getFileNAme()); // ojo con el getter del DTO
        doc.setTexto(fichero.getTexto());
        doc.setFechaCreacion(ahora);
        doc.setFechaModificacion(ahora);
        doc.setProyecto(proyecto);
        doc.setTipo(tipo);
        documentoService.save(doc);
    }

    // =========================== Endpoints ===========================

    @PostMapping(
            value = "/uploadfotos",
            consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<ApiResponse<Map<String, Object>>> handleFileUploadFotos(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idpersona") Long idpersona) {

        try {
            if (file == null || file.isEmpty()) {
                return badRequest("Archivo vacío o no enviado.");
            }

            String originalName = file.getOriginalFilename();
            if (originalName == null || originalName.isBlank()) {
                return badRequest("Nombre de archivo vacío.");
            }

            // extensión
            String base = Paths.get(originalName).getFileName().toString();
            String ext = "";
            int dot = base.lastIndexOf('.');
            if (dot >= 0) {
                ext = base.substring(dot);      // con punto
                base = base.substring(0, dot);
            }

            String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
            String newFilename = base.replaceAll("\\s+", "_").trim() + "_" + timestamp + ext;

            Path target = UPLOAD_DIR_FOTOS.resolve(newFilename).normalize();
            Files.createDirectories(target.getParent());

            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }

            PersonaEntity persona = personaService.getById(idpersona)
                    .orElseThrow(() -> new IllegalArgumentException("Persona no encontrada con id: " + idpersona));
            persona.setFoto(target.toString());
            personaService.save(persona);

            Map<String, Object> payload = new HashMap<>();
            payload.put("filename", newFilename);
            payload.put("path", target.toString());
            payload.put("personaId", idpersona);

            // 201 + Location al recurso lógico
            return created("/api/files/uploadfotos/" + newFilename, "Foto subida y asociada a la persona.", payload);

        } catch (IllegalArgumentException iae) {
            return badRequest(iae.getMessage());
        } catch (IOException ioe) {
            return serverError("Error al guardar archivo: " + ioe.getMessage());
        } catch (Exception ex) {
            return serverError("Error procesando la solicitud: " + ex.getMessage());
        }
    }

    @PostMapping(
            value = {"/uploaddocs", "/uploaddocumen"},
            consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
            produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<ApiResponse<UploadDTO>> handleFileUploadDocs(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idproyecto") Long idproyecto,
            @RequestParam(name = "idTipoFichero") Long idTipoFichero) {

        UploadDTO fichero = new UploadDTO();
        fichero.setIdProyecto(idproyecto);

        try {
            if (file == null || file.isEmpty()) {
                return badRequest("Archivo vacío o no enviado.");
            }

            String original = file.getOriginalFilename();
            if (original == null || original.isBlank()) {
                return badRequest("Nombre de archivo vacío.");
            }

            String baseName = Paths.get(original).getFileName().toString();
            String extension = "";
            int dotIndex = baseName.lastIndexOf(".");
            if (dotIndex >= 0) {
                extension = baseName.substring(dotIndex);    // con punto
                baseName = baseName.substring(0, dotIndex);
            }

            String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
            String filename = baseName.replaceAll("\\s+", "_").trim() + "_" + timestamp + extension;

            Path baseDir = UPLOAD_DIR_DOCS.resolve(idproyecto.toString());
            Path target = baseDir.resolve(filename).normalize();

            Files.createDirectories(baseDir);
            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }

            fichero.setFileNAme(filename);

            // Detecta tipo (por contentType o extensión)
            String contentType = file.getContentType();
            String ext = extension.replace(".", "").toLowerCase(Locale.ROOT);
            int control = 0;
            if ("application/msword".equals(contentType)
                    || "application/vnd.openxmlformats-officedocument.wordprocessingml.document".equals(contentType)
                    || ext.equals("doc") || ext.equals("docx")) {
                control = 1;
            } else if ("application/vnd.ms-excel".equals(contentType)
                    || "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet".equals(contentType)
                    || ext.equals("xls") || ext.equals("xlsx")) {
                control = 2;
            } else if ("application/pdf".equals(contentType) || ext.equals("pdf")) {
                control = 3;
            }

            String sTexto;
            switch (control) {
                case 1 -> sTexto = wordTextService.anyWordToText(file);
                case 2 -> {
                    Map<String, List<Map<String, String>>> dato = excelService.readAllSheets(file);
                    StringBuilder sb = new StringBuilder();
                    for (Map.Entry<String, List<Map<String, String>>> entry : dato.entrySet()) {
                        String hoja = entry.getKey();
                        List<Map<String, String>> filas = entry.getValue();
                        for (Map<String, String> fila : filas) {
                            sb.append("********* ").append(hoja).append(" ****************\n");
                            fila.forEach((k, v) -> sb.append("   ").append(k).append(" = ").append(v).append("\n"));
                        }
                    }
                    sTexto = sb.toString();
                }
                case 3 -> sTexto = ocrPdfService.ocrToText(file);
                default -> sTexto = ""; // tipo no reconocido
            }

            fichero.setTexto(sTexto);
            fichero.setEstado(Boolean.TRUE);
            fichero.setMensaje("Archivo subido correctamente y registrado como: " + filename);

            if (Files.exists(target)) {
                registrarDocumento(idproyecto, idTipoFichero, fichero);
            }

            // 201 + Location con ruta lógica
            return created("/api/files/uploaddocs/" + filename, "Documento procesado y registrado.", fichero);

        } catch (IllegalArgumentException iae) {
            fichero.setEstado(Boolean.FALSE);
            fichero.setMensaje(iae.getMessage());
            return badRequest(iae.getMessage());
        } catch (IOException ioe) {
            fichero.setEstado(Boolean.FALSE);
            fichero.setMensaje("Error al guardar archivo: " + ioe.getMessage());
            return serverError("Error al guardar archivo: " + ioe.getMessage());
        } catch (Exception ex) {
            fichero.setEstado(Boolean.FALSE);
            fichero.setMensaje("Error procesando archivo: " + ex.getMessage());
            return serverError("Error procesando archivo: " + ex.getMessage());
        }
    }
}
