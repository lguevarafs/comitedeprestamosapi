package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.service.OcrPdfService;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/ocr")
public class OcrPdfController {

    private final OcrPdfService service;
    public OcrPdfController(OcrPdfService service) { this.service = service; }

    /** Devuelve JSON con: filename, length y txt (todo el texto) */
    @PostMapping(
        value = "/pdf-to-text",
        consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<Map<String, Object>> pdfToText(@RequestParam("file") MultipartFile file) throws Exception {
        String text = service.ocrToText(file);
        Map<String, Object> body = new HashMap<>();
        body.put("filename", file.getOriginalFilename());
        body.put("length", text.length());
        body.put("txt", text);
        return ResponseEntity.ok(body);
    }

    /** Descarga un .txt con el contenido OCR (opcional) */
    @PostMapping(
        value = "/pdf-to-txt",
        consumes = MediaType.MULTIPART_FORM_DATA_VALUE
    )
    public ResponseEntity<ByteArrayResource> pdfToTxt(@RequestParam("file") MultipartFile file) throws Exception {
        String text = service.ocrToText(file);
        byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
        ByteArrayResource res = new ByteArrayResource(bytes);
        String outName = (file.getOriginalFilename() == null ? "ocr" : file.getOriginalFilename()) + ".txt";
        return ResponseEntity.ok()
                .contentType(MediaType.TEXT_PLAIN)
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + outName + "\"")
                .contentLength(bytes.length)
                .body(res);
    }
}
