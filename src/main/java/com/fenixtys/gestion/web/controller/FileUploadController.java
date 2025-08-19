package com.fenixtys.gestion.web.controller;


import com.fenixtys.gestion.persistence.dto.UploadDTO;
import com.fenixtys.gestion.persistence.service.ExcelService;
import com.fenixtys.gestion.persistence.service.OcrPdfService;
import com.fenixtys.gestion.persistence.service.PdfTextService;
import com.fenixtys.gestion.persistence.service.WordTextService;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.io.File;
import java.util.Map;
import java.util.List;
import java.util.HashMap;
import java.util.ArrayList;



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

    private final PdfTextService pdfTextService;
    private final ExcelService excelService;
    private final OcrPdfService ocrPdfService;
    private final WordTextService wordTextService;
    
    
    
    // Usa Path en lugar de String
    private static final Path UPLOAD_DIR_FOTOS = Paths.get("/home/lguevara/amazon/uploads/fotos");
    private static final Path UPLOAD_DIR_DOCS  = Paths.get("/home/lguevara/amazon/uploads/docs");

    public FileUploadController(PdfTextService pdfTextService, ExcelService excelService, OcrPdfService ocrPdfService, WordTextService wordTextService) {
        this.pdfTextService = pdfTextService;
        this.excelService = excelService;
        this.ocrPdfService = ocrPdfService;
        this.wordTextService = wordTextService;
    }

   
                
    @PostMapping(
        value = "/uploadfotos",
        consumes = org.springframework.http.MediaType.MULTIPART_FORM_DATA_VALUE
     )
 
    public ResponseEntity<String> handleFileUploadFotos(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idporyecto") String idporyecto) {

        try {
            // Directorio base según tipo
            Path baseDir =  UPLOAD_DIR_FOTOS ;

            // Nombre de archivo seguro (si quieres, normaliza/quita rutas)
            String filename = file.getOriginalFilename();
            if (filename == null || filename.isBlank()) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                        .body("Nombre de archivo vacío.");
            }

            // Construye la ruta destino
            Path target = baseDir.resolve(filename).normalize();

            // Crea la carpeta si no existe
            Files.createDirectories(target.getParent());

            // Copia el contenido
            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }

            return ResponseEntity.ok("Archivo subido correctamente: " + target);
        } catch (IOException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error al guardar archivo: " + e.getMessage());
        }
    }
    
    
 
    @PostMapping(
        value = "/uploaddocs",
        consumes = org.springframework.http.MediaType.MULTIPART_FORM_DATA_VALUE
     )
    public ResponseEntity<UploadDTO> handleFileUploadDocs(
            @RequestParam("file") MultipartFile file,
            @RequestParam(name = "idproyecto") String idproyecto) {
        UploadDTO fichero = new UploadDTO();
        String contentType = file.getContentType();
        String filename = file.getOriginalFilename();
        int control=0;
        
        // Normaliza
        String ext = filename.substring(filename.lastIndexOf(".") + 1).toLowerCase();

        // Word
        if (contentType.equals("application/msword") || 
            contentType.equals("application/vnd.openxmlformats-officedocument.wordprocessingml.document") ||
            ext.equals("doc") || ext.equals("docx")) {
            control=1;
        }

        // Excel
        if (contentType.equals("application/vnd.ms-excel") || 
            contentType.equals("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet") ||
            ext.equals("xls") || ext.equals("xlsx")) {
            control=2;
        }
          // Es un PDF
        if ("application/pdf".equals(contentType) ||
            ext.equals("pdf") ){
            control=3;
        } 
        
        try {
            // /home/lguevara/amazon/uploads/docs/<idproyecto>
            Path baseDir = UPLOAD_DIR_DOCS.resolve(idproyecto);

            // Nombre de archivo seguro (evita path traversal)
            String original = file.getOriginalFilename();
            if (original == null || original.isBlank()) {
                fichero.setMensaje("Nombre de archivo vacío.");
                fichero.setEstado(Boolean.FALSE);
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(fichero);
            }
            filename = Paths.get(original).getFileName().toString();
            
            fichero.setFileNAme(filename);
            // Destino final
            Path target = baseDir.resolve(filename).normalize();

            // Crea la carpeta si no existe
            Files.createDirectories(baseDir);

            // Guarda/copia el archivo
            try (InputStream in = file.getInputStream()) {
                Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
            }
 
            String sTexto="";
            switch(control){
                case 1:sTexto=wordTextService.anyWordToText(file);
                       break;
                case 2:Map<String, List<Map<String, String>>> dato = excelService.readAllSheets(file);
                       // Usa StringBuilder para eficiencia si concatenas mucho texto
                       StringBuilder sb = new StringBuilder();
                       for (Map.Entry<String, List<Map<String, String>>> entry : dato.entrySet()) {
                            String key = entry.getKey();
                            List<Map<String, String>> listaDeMapas = entry.getValue();
                            for (Map<String, String> mapa : listaDeMapas) {
                                sb.append("********* ").append(key).append(" ****************\n");
                                for (Map.Entry<String, String> inner : mapa.entrySet()) {
                                    sb.append("   ").append(inner.getKey())
                                      .append(" = ")
                                      .append(inner.getValue())
                                      .append("\n");
                                }
                            }
                       }
                       // Al final conviertes a String
                       sTexto = sb.toString();
                       break;
                case 3:sTexto=ocrPdfService.ocrToText(file);
                       break;
                        
            }
            fichero.setTexto(sTexto);
            return ResponseEntity.ok(fichero);
        } catch (IOException e) {
             fichero.setMensaje("Error al guardar archivo: "+ e.getMessage());
             fichero.setEstado(Boolean.FALSE);
            return (ResponseEntity<UploadDTO>) ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(fichero );
        } catch (Exception ex) {
            return (ResponseEntity<UploadDTO>) ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(fichero );
        }
    }

    
}
