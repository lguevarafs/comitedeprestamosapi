package com.fenixtys.gestion.web.controller;


import com.fenixtys.gestion.persistence.service.WordTextService;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/word")
public class WordController {

    private final WordTextService service;
    public WordController(WordTextService service) { this.service = service; }

    @PostMapping(value = "/to-text",
                 consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
                 produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<Map<String, Object>> toText(@RequestParam("file") MultipartFile file) throws Exception {
        String text = service.anyWordToText(file);
        Map<String, Object> body = new HashMap<>();
        body.put("filename", file.getOriginalFilename());
        body.put("txt", text);
        return ResponseEntity.ok(body);
    }
}
