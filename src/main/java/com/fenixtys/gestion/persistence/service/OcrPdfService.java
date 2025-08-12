package com.fenixtys.gestion.persistence.service;

import org.apache.tika.metadata.Metadata;
import org.apache.tika.parser.AutoDetectParser;
import org.apache.tika.parser.ParseContext;
import org.apache.tika.parser.ocr.TesseractOCRConfig;
import org.apache.tika.parser.ocr.TesseractOCRParser;
import org.apache.tika.parser.pdf.PDFParserConfig;
import org.apache.tika.sax.BodyContentHandler;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.apache.tika.parser.pdf.PDFParserConfig;


import java.io.InputStream;

@Service
public class OcrPdfService {

    @Value("${app.ocr.lang:spa+eng}")
    private String lang;

    @Value("${app.ocr.dpi:300}")
    private int dpi;

    @Value("${app.ocr.timeoutSeconds:180}")
    private int timeoutSeconds;

    // Opcional: si no están en PATH
    @Value("${app.ocr.tesseractPath:}")
    private String tesseractPath;

    @Value("${app.ocr.tessdataPath:}")
    private String tessdataPath;

    /** Devuelve TODO el texto del PDF (texto embebido + OCR a imágenes). */
    public String ocrToText(MultipartFile file) throws Exception {
        try (InputStream in = file.getInputStream()) {
            BodyContentHandler handler = new BodyContentHandler(-1); // sin límite
            Metadata md = new Metadata();
            AutoDetectParser parser = new AutoDetectParser();

            // --- Config OCR (Tesseract) ---
            TesseractOCRConfig tcfg = new TesseractOCRConfig();
            tcfg.setLanguage(lang);                    // p.ej. "spa+eng"
            tcfg.setPageSegMode("1");                  // segmentación automática
            tcfg.setPreserveInterwordSpacing(true);    // mantiene espacios
            tcfg.setTimeoutSeconds(timeoutSeconds);    // timeout por página

            // --- Config PDF (estrategia OCR + DPI) ---
            PDFParserConfig pcfg = new PDFParserConfig();            
            pcfg.setOcrStrategy(PDFParserConfig.OCR_STRATEGY.OCR_AND_TEXT_EXTRACTION);
            pcfg.setOcrDPI(600);
            pcfg.setOcrDPI(dpi);

            ParseContext ctx = new ParseContext();
            ctx.set(TesseractOCRConfig.class, tcfg);
            ctx.set(PDFParserConfig.class, pcfg);

            // (Opcional) Rutas explícitas a tesseract y tessdata
            if (!isBlank(tesseractPath) || !isBlank(tessdataPath)) {
                TesseractOCRParser tess = new TesseractOCRParser();
                if (!isBlank(tesseractPath)) tess.setTesseractPath(tesseractPath);
                if (!isBlank(tessdataPath))  tess.setTessdataPath(tessdataPath);
                ctx.set(TesseractOCRParser.class, tess);
            }

            parser.parse(in, handler, md, ctx);
            return normalize(handler.toString());
        }
    }

    private String normalize(String s) {
        return s == null ? "" : s.replace("\r\n", "\n").trim();
    }

    private boolean isBlank(String s) {
        return s == null || s.isBlank();
    }
}
