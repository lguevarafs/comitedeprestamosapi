package com.fenixtys.gestion.persistence.service;

import org.apache.poi.ss.usermodel.*;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.InputStream;
import java.util.*;

@Service
public class ExcelService {

    public List<Map<String, String>> readSheet(MultipartFile file, int sheetIndex) throws Exception {
        try (InputStream in = file.getInputStream();
             Workbook wb = WorkbookFactory.create(in)) {

            Sheet sheet = wb.getSheetAt(sheetIndex);
            if (sheet == null) throw new IllegalArgumentException("La hoja " + sheetIndex + " no existe");

            DataFormatter fmt = new DataFormatter(Locale.getDefault());
            FormulaEvaluator evaluator = wb.getCreationHelper().createFormulaEvaluator();

            // 1) Cabeceras (primera fila)
            Row headerRow = sheet.getRow(sheet.getFirstRowNum());
            if (headerRow == null) throw new IllegalArgumentException("No hay fila de cabeceras");

            List<String> headers = new ArrayList<>();
            for (int c = headerRow.getFirstCellNum(); c < headerRow.getLastCellNum(); c++) {
                headers.add(fmt.formatCellValue(headerRow.getCell(c)));
            }

            // 2) Filas de datos
            List<Map<String, String>> rows = new ArrayList<>();
            for (int r = sheet.getFirstRowNum() + 1; r <= sheet.getLastRowNum(); r++) {
                Row row = sheet.getRow(r);
                if (row == null) continue;

                Map<String, String> map = new LinkedHashMap<>();
                for (int c = 0; c < headers.size(); c++) {
                    Cell cell = row.getCell(c);
                    String value = (cell == null) ? "" : fmt.formatCellValue(cell, evaluator);
                    map.put(headers.get(c), value);
                }
                // puedes filtrar filas vacías si quieres
                rows.add(map);
            }
            return rows;
        }
    }

    /** Leer todas las hojas: nombreHoja -> filas */
    public Map<String, List<Map<String, String>>> readAllSheets(MultipartFile file) throws Exception {
        try (InputStream in = file.getInputStream();
             Workbook wb = WorkbookFactory.create(in)) {

            Map<String, List<Map<String, String>>> result = new LinkedHashMap<>();
            for (int i = 0; i < wb.getNumberOfSheets(); i++) {
                Sheet sheet = wb.getSheetAt(i);
                if (sheet == null) continue;
                result.put(sheet.getSheetName(), readSheetInternal(wb, sheet));
            }
            return result;
        }
    }

    private List<Map<String, String>> readSheetInternal(Workbook wb, Sheet sheet) {
        DataFormatter fmt = new DataFormatter(Locale.getDefault());
        FormulaEvaluator evaluator = wb.getCreationHelper().createFormulaEvaluator();

        Row headerRow = sheet.getRow(sheet.getFirstRowNum());
        if (headerRow == null) return List.of();

        List<String> headers = new ArrayList<>();
        for (int c = headerRow.getFirstCellNum(); c < headerRow.getLastCellNum(); c++) {
            headers.add(fmt.formatCellValue(headerRow.getCell(c)));
        }

        List<Map<String, String>> rows = new ArrayList<>();
        for (int r = sheet.getFirstRowNum() + 1; r <= sheet.getLastRowNum(); r++) {
            Row row = sheet.getRow(r);
            if (row == null) continue;

            Map<String, String> map = new LinkedHashMap<>();
            for (int c = 0; c < headers.size(); c++) {
                Cell cell = row.getCell(c);
                String value = (cell == null) ? "" : fmt.formatCellValue(cell, evaluator);
                map.put(headers.get(c), value);
            }
            rows.add(map);
        }
        return rows;
    }
}
