package com.fenixtys.gestion.persistence.service;



import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

@Service
public class PdfTextService {

    /** Extraer todo el texto (InputStream) */
    public String extractText(InputStream in) throws IOException {
        try (PDDocument doc = PDDocument.load(in)) {
            return extractFromDocument(doc);
        }
    }

    /** Extraer todo el texto (MultipartFile) */
    public String extractText(MultipartFile file) throws IOException {
        try (InputStream in = file.getInputStream();
             PDDocument doc = PDDocument.load(in)) {
            return extractFromDocument(doc);
        }
    }

    /** Extraer con password (si el PDF está protegido) */
    public String extractText(InputStream in, String password) throws IOException {
        try (PDDocument doc = PDDocument.load(in, password)) {
            return extractFromDocument(doc);
        }
    }

    /** Extraer por páginas (lista: una entrada por página) */
    public List<String> extractTextPerPage(InputStream in) throws IOException {
        try (PDDocument doc = PDDocument.load(in)) {
            List<String> pages = new ArrayList<>();
            PDFTextStripper stripper = new PDFTextStripper();
            stripper.setSortByPosition(true);
            int total = doc.getNumberOfPages();
            for (int i = 1; i <= total; i++) {
                stripper.setStartPage(i);
                stripper.setEndPage(i);
                pages.add(normalize(stripper.getText(doc)));
            }
            return pages;
        }
    }

    /** Guarda el .txt a disco (útil para tareas batch) */
    public File saveAsTxt(InputStream in, File target) throws IOException {
        String text = extractText(in);
        try (Writer w = new OutputStreamWriter(new FileOutputStream(target), StandardCharsets.UTF_8)) {
            w.write(text);
        }
        return target;
    }

    // ---------- helpers ----------
    private String extractFromDocument(PDDocument doc) throws IOException {
        if (doc.isEncrypted()) {
            throw new IOException("El PDF está encriptado; usa el método con password.");
        }
        PDFTextStripper stripper = new PDFTextStripper();
        stripper.setSortByPosition(true); // mejora orden de lectura en columnas/tablas sencillas
        return normalize(stripper.getText(doc));
    }

    private String normalize(String s) {
        // Limpieza ligera: quitar espacios repetidos en extremos y normalizar saltos
        return s == null ? "" : s.replace("\r\n", "\n").trim();
    }
}
