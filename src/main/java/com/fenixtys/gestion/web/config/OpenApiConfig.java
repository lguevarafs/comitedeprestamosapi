package com.fenixtys.gestion.web.config;

import io.swagger.v3.oas.models.ExternalDocumentation;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI gestionOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("API de Gestión")
                        .description("Documentación de la API para el módulo de gestión")
                        .version("v1.0")
                        .contact(new Contact()
                                .name("Fenix Tecnologías y Soluciones S.A.S.")
                                .url("https://fenixtys.com")
                                .email("lguevarafs@gmail.com"))
                        .license(new License().name("Licencia").url("https://fenixtys.com")))
                .externalDocs(new ExternalDocumentation()
                        .description("Documentación adicional")
                        .url("https://github.com/lguevarafs/gestion"));
    }
}
