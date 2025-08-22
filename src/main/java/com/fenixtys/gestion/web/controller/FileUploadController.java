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
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;
import java.util.List;
import java.util.Optional;



import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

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

    public FileUploadController(PdfTextService pdfTextService, ExcelService excelService, OcrPdfService ocrPdfService, WordTextService wordTextService, PersonaService personaService, DocumentoService documentoService,ProyectoService proyectoService, DominioRepository dominioRepository) {
        this.excelService = excelService;
        this.ocrPdfService = ocrPdfService;
        this.wordTextService = wordTextService;
        this.personaService = personaService; 
        this.documentoService = documentoService;
        this.proyectoService = proyectoService;
        this.dominioRepository = dominioRepository;
    }

    
    
    private void FechaDelSistema(Long idProyecto, Long idTipoFichero, UploadDTO fichero) {
        ProyectoEntity pryReg = proyectoService.getById(idProyecto)
                .orElseThrow(() -> new IllegalArgumentException("Proyecto no encontrado: " + idProyecto));

        DominioEntity dom = dominioRepository.findById(idTipoFichero)
                .orElseThrow(() -> new IllegalArgumentException("Tipo de fichero no encontrado: " + idTipoFichero));

        LocalDateTime ahora = LocalDateTime.now();
        DocumentoEntity doc = new DocumentoEntity();
        doc.setActivo(Boolean.TRUE);
        doc.setAprobado(Boolean.FALSE);
        doc.setDescripcion(fichero.getFileNAme()); // ojo a la ortografía del getter en tu DTO
        doc.setTexto(fichero.getTexto());
        doc.setFechaCreacion(ahora);
        doc.setFechaModificacion(ahora);
        doc.setProyecto(pryReg);
        doc.setTipo(dom);
        documentoService.save(doc);
    } 
    
                  
    @PostMapping(
        value = "/uploadfotos",
        consumes = org.springframework.http.MediaType.MULTIPART_FORM_DATA_VALUE
     )
     public ResponseEntity<String> handleFileUploadFotos(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idpersona") Long idpersona) {

        try {
            // Directorio base según tipo
            Path baseDir = UPLOAD_DIR_FOTOS;

            // Nombre original seguro
            String originalName = file.getOriginalFilename();
            if (originalName == null || originalName.isBlank()) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                        .body("Nombre de archivo vacío.");
            }

            // Extraer extensión (si existe)
            String extension = "";
            int dotIndex = originalName.lastIndexOf(".");
            if (dotIndex >= 0) {
                extension = originalName.substring(dotIndex); // incluye el "."
                originalName = originalName.substring(0, dotIndex);
            }

            // Generar timestamp limpio
            String timestamp = java.time.LocalDateTime.now()
                    .format(java.time.format.DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));

            // Nuevo nombre → original + "_" + timestamp + extensión
            String newFilename = originalName.replaceAll(" ", "_").trim() + "_" + timestamp + extension;

            // Construye la ruta destino
            Path target = baseDir.resolve(newFilename).normalize();

            // Crea carpeta si no existe
            Files.createDirectories(target.getParent());

            // Copiar archivo
            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }

            // Actualizar persona
            
            PersonaEntity persona = personaService.getById(idpersona)
                    .orElseThrow(() -> new RuntimeException("Persona no encontrada con id: " + idpersona));
            persona.setFoto(target.toString());
            personaService.save(persona);

            return ResponseEntity.ok("Archivo subido y registrado: " + target);

        } catch (IOException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error al guardar archivo: " + e.getMessage());
        }
    }
    
    
 
    @PostMapping(
        value = {"/uploaddocs", "/uploaddocumen"}, // acepta ambos
        consumes = org.springframework.http.MediaType.MULTIPART_FORM_DATA_VALUE,
        produces = org.springframework.http.MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<UploadDTO> handleFileUploadDocs(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idproyecto") Long idproyecto,
            @RequestParam(name = "idTipoFichero") Long idTipoFichero) {

        UploadDTO fichero = new UploadDTO();
        fichero.setIdProyecto(idproyecto);
        Path target = null;

        try {
            // Validación nombre
            String original = file.getOriginalFilename();
            if (original == null || original.isBlank()) {
                fichero.setMensaje("Nombre de archivo vacío.");
                fichero.setEstado(Boolean.FALSE);
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(fichero);
            }

            // Normaliza nombre + extensión
            String baseName = Paths.get(original).getFileName().toString();
            String extension = "";
            int dotIndex = baseName.lastIndexOf(".");
            if (dotIndex >= 0) {
                extension = baseName.substring(dotIndex);
                baseName = baseName.substring(0, dotIndex);
            }

            String timestamp = LocalDateTime.now()
                    .format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
            String filename = baseName.replaceAll(" ", "_").trim() + "_" + timestamp + extension;

            // Carpeta: /docs/<idproyecto>
            Path baseDir = UPLOAD_DIR_DOCS.resolve(idproyecto.toString());
            target = baseDir.resolve(filename).normalize();

            Files.createDirectories(baseDir);
            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }

            fichero.setFileNAme(filename);

            // Detecta tipo (por contentType o extensión)
            String contentType = file.getContentType();
            String ext = extension.replace(".", "").toLowerCase();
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

            // Extrae texto según tipo
            String sTexto = "";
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

            // Guarda metadatos SOLO si existe el archivo
            if (Files.exists(target)) {
                FechaDelSistema(idproyecto, idTipoFichero, fichero);
            }

            return ResponseEntity.ok(fichero);

        } catch (IOException e) {
            fichero.setMensaje("Error al guardar archivo: " + e.getMessage());
            fichero.setEstado(Boolean.FALSE);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(fichero);
        } catch (Exception ex) {
            fichero.setMensaje("Error procesando archivo: " + ex.getMessage());
            fichero.setEstado(Boolean.FALSE);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(fichero);
        }
    }


    
}
