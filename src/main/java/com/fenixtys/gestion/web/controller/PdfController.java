package com.fenixtys.gestion.web.controller;


import com.fenixtys.gestion.persistence.service.ExcelService;
import com.fenixtys.gestion.persistence.service.PdfTextService;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/pdf")
public class PdfController {

    private final PdfTextService pdfTextService;
    

    public PdfController(PdfTextService pdfTextService) {
        this.pdfTextService = pdfTextService;
    }

    /** Devuelve el texto en JSON */
    @PostMapping(value = "/to-text", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<String> toText(@RequestParam("file") MultipartFile file) throws Exception {
        String text = pdfTextService.extractText(file);
        return ResponseEntity.ok(text);
    }

    /** Devuelve un .txt descargable */
    @PostMapping(value = "/to-txt-file", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<ByteArrayResource> toTxtFile(@RequestParam("file") MultipartFile file) throws Exception {
        String text = pdfTextService.extractText(file);
        byte[] bytes = text.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        ByteArrayResource res = new ByteArrayResource(bytes);
        return ResponseEntity.ok()
            .contentType(MediaType.TEXT_PLAIN)
            .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"resultado.txt\"")
            .contentLength(bytes.length)
            .body(res);
    }
}
