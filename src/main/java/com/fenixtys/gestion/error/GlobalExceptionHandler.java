package com.fenixtys.gestion.error;

import com.fenixtys.gestion.web.api.ErrorResponse;
import jakarta.persistence.EntityNotFoundException;
import jakarta.validation.ConstraintViolationException; // Bean Validation
import org.postgresql.util.PSQLException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.dao.InvalidDataAccessApiUsageException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.sql.SQLException;
import java.time.Instant;
import java.util.stream.Collectors;

@RestControllerAdvice
public class GlobalExceptionHandler {

    // 400 - Validaciones de Bean Validation en @RequestBody (@Valid)
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorResponse> handleValidation(MethodArgumentNotValidException ex) {
        String details = ex.getBindingResult()
                .getFieldErrors()
                .stream()
                .map(fe -> fe.getField() + ": " + fe.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return build(HttpStatus.BAD_REQUEST, "Bad Request", details);
    }

    // 400 - Validaciones en params/path (ConstraintViolation en @Validated)
    @ExceptionHandler(ConstraintViolationException.class) // jakarta.validation
    public ResponseEntity<ErrorResponse> handleConstraint(ConstraintViolationException ex) {
        return build(HttpStatus.BAD_REQUEST, "Bad Request", ex.getMessage());
    }

    // 400 - Errores de uso de repositorios (id nulo, etc.)
    @ExceptionHandler(InvalidDataAccessApiUsageException.class)
    public ResponseEntity<ErrorResponse> handleInvalidData(InvalidDataAccessApiUsageException ex) {
        return build(HttpStatus.BAD_REQUEST, "Bad Request", sanitize(ex.getMessage()));
    }

    // 401 - Auth
    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ErrorResponse> handleBadCredentials(BadCredentialsException ex) {
        return build(HttpStatus.UNAUTHORIZED, "Unauthorized", "Credenciales inválidas");
    }

    // 403 - AccessDenied
    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ErrorResponse> handleDenied(AccessDeniedException ex) {
        return build(HttpStatus.FORBIDDEN, "Forbidden", "Acceso denegado");
    }

    // 404 - Entidad no encontrada
    @ExceptionHandler(EntityNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleNotFound(EntityNotFoundException ex) {
        return build(HttpStatus.NOT_FOUND, "Not Found", ex.getMessage());
    }

    // 409 - Violaciones de integridad (NOT NULL, FK, UNIQUE, etc.) desde Spring/Hibernate
    @ExceptionHandler({
        DataIntegrityViolationException.class,
        org.hibernate.exception.ConstraintViolationException.class // uso de nombre completamente calificado
    })
    public ResponseEntity<ErrorResponse> handleDataIntegrity(Exception ex) {
        String msg = rootSqlMessage(ex);
        return build(HttpStatus.CONFLICT, "Conflict", msg);
    }

    // 400 - JSON malformado
    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ErrorResponse> handleUnreadable(HttpMessageNotReadableException ex) {
        return build(HttpStatus.BAD_REQUEST, "Bad Request", "JSON inválido o campos con tipo incorrecto");
    }

    // 500 - Otros errores (incluye PSQLException: permission denied)
    @ExceptionHandler({PSQLException.class, SQLException.class, Exception.class})
    public ResponseEntity<ErrorResponse> handleGeneric(Exception ex) {
        String msg = rootSqlMessage(ex); // Sanitiza y toma la causa raíz
        return build(HttpStatus.INTERNAL_SERVER_ERROR, "Error interno", msg);
    }

    private ResponseEntity<ErrorResponse> build(HttpStatus status, String error, String message) {
        return ResponseEntity.status(status).body(new ErrorResponse(error, message, status.value(), Instant.now()));
    }

    // Extrae un mensaje útil sin stacktrace
    private String rootSqlMessage(Throwable t) {
        Throwable cur = t;
        while (cur.getCause() != null) cur = cur.getCause();
        return sanitize(cur.getMessage() != null ? cur.getMessage() : t.getMessage());
    }

    // Evita mensajes largos/ruidosos
    private String sanitize(String s) {
        if (s == null) return null;
        String trimmed = s.replaceAll("\\s+", " ").trim();
        return trimmed.length() > 800 ? trimmed.substring(0, 800) + "..." : trimmed;
    }
}
