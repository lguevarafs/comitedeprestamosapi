package com.fenixtys.gestion.web.controller;

import org.apache.poi.ss.usermodel.*;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/excel")
public class ExcelTextController {

    @PostMapping(
        value = "/to-text",
        consumes = MediaType.MULTIPART_FORM_DATA_VALUE,
        produces = MediaType.APPLICATION_JSON_VALUE
    )
    public ResponseEntity<Map<String, Object>> excelToText(@RequestParam("file") MultipartFile file) throws Exception {
        String text = extractAllSheetsAsTxt(file);
        Map<String, Object> body = new HashMap<>();
        body.put("filename", file.getOriginalFilename());
        body.put("txt", text);                 // <-- todo el texto aquí
        return ResponseEntity.ok(body);
    }

    /** Lee todas las hojas y devuelve un único bloque de texto */
    private String extractAllSheetsAsTxt(MultipartFile file) throws Exception {
        try (InputStream in = file.getInputStream();
             Workbook wb = WorkbookFactory.create(in)) {

            StringBuilder sb = new StringBuilder(64 * 1024);
            DataFormatter fmt = new DataFormatter();
            FormulaEvaluator evaluator = wb.getCreationHelper().createFormulaEvaluator();

            int sheets = wb.getNumberOfSheets();
            for (int s = 0; s < sheets; s++) {
                Sheet sheet = wb.getSheetAt(s);
                if (sheet == null) continue;

                // Encabezado por hoja
                sb.append("=== HOJA: ").append(sheet.getSheetName()).append(" ===\n");

                int firstRow = sheet.getFirstRowNum();
                int lastRow  = sheet.getLastRowNum();
                for (int r = firstRow; r <= lastRow; r++) {
                    Row row = sheet.getRow(r);
                    if (row == null) { sb.append('\n'); continue; }

                    short lastCell = row.getLastCellNum(); // puede ser -1 si está vacía
                    if (lastCell < 0) { sb.append('\n'); continue; }

                    for (int c = 0; c < lastCell; c++) {
                        Cell cell = row.getCell(c, Row.MissingCellPolicy.RETURN_BLANK_AS_NULL);
                        String value = (cell == null) ? "" : fmt.formatCellValue(cell, evaluator);
                        sb.append(value == null ? "" : value);
                        if (c < lastCell - 1) sb.append('\t'); // separador de celdas
                    }
                    sb.append('\n'); // fin de fila
                }
                if (s < sheets - 1) sb.append('\n'); // separador entre hojas
            }
            return sb.toString().trim();
        }
    }
}
