// src/main/java/com/fenixtys/gestion/web/config/CorsConfig.java
package com.fenixtys.gestion.web.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import java.util.List;

//@Configuration
public class CorsConfig {
/*
    @Bean
    CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration cors = new CorsConfiguration();

        // Front en dev
//        cors.setAllowedOrigins(List.of("http://localhost:4200"));
        // Si prefieres patrón: cors.setAllowedOriginPatterns(List.of("http://localhost:*"));
   //     cors.setAllowedOriginPatterns(List.of("*")); // Acepta cualquier host (potencialmente riesgoso para producción)
        cors.setAllowedOrigins(List.of("http://localhost:4200"));

        cors.setAllowedMethods(List.of("GET","POST","PUT","DELETE","OPTIONS")); // incluye OPTIONS
        cors.setAllowedHeaders(List.of("*"));
        cors.setExposedHeaders(List.of("Authorization")); // opcional
        cors.setAllowCredentials(true);
        cors.setMaxAge(3600L); // cache preflight

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", cors);
        return source;
    }*/
}
