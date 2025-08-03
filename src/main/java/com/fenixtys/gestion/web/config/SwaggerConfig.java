package com.fenixtys.gestion.web.config;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.info.Info;
import org.springframework.context.annotation.Configuration;

@Configuration
@OpenAPIDefinition(
    info = @Info(
        title = "API de Gestión",
        version = "1.0.0",
        description = "Documentación de la API de Gestión"
    )
)
public class SwaggerConfig {
}
