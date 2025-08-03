/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    @Autowired
    private PersonaRepository personaRepository;

    @Autowired
    private SeguridadPersonaRepository seguridadPersonaRepository;

    @Autowired
    private PasswordEncoder passwordEncoder; // BCrypt recomendado

    public boolean login(String email, String rawPassword) {
        long totalUsuarios = personaRepository.count();

        // --- LOGIN QUEMADO SOLO SI NO HAY USUARIOS ---
        if (totalUsuarios == 0) {
            String hardcodedEmail = "admin@fenixtys.com";
            String hardcodedPassword = "7963905619731221"; // clave en texto plano

            // Comparar email y password plano
            return email.equals(hardcodedEmail) && rawPassword.equals(hardcodedPassword);
        }

        // --- LOGIN NORMAL CON BASE DE DATOS ---
        PersonaEntity persona = personaRepository.findByEmailAndActivoTrue(email)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado o inactivo"));

        SeguridadPersonaEntity seguridad = seguridadPersonaRepository.findByPersonaAndActivoTrue(persona)
                .orElseThrow(() -> new RuntimeException("No hay credenciales activas para este usuario"));

        if (!passwordEncoder.matches(rawPassword, seguridad.getPassword())) {
            throw new RuntimeException("Contraseña incorrecta");
        }

        return true;
    }

}
