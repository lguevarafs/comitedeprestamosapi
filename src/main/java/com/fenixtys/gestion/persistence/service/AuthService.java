/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.dto.LoginResponseDTO;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import com.fenixtys.gestion.persistence.repository.PersonaRolRepository;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import com.fenixtys.gestion.security.JwtUtil;
import com.fenixtys.gestion.security.UserDetailsServiceImpl;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestParam;

@Service
public class AuthService {

    @Autowired
    private AuthenticationManager authenticationManager;

    @Autowired
    private UserDetailsServiceImpl userDetailsService;

    @Autowired
    private JwtUtil jwtUtil;
    
    @Autowired
    private PersonaRepository personaRepository;
    
    @Autowired
    private PersonaRolRepository  personaRolRepository;
    
    @Autowired
    private PasswordEncoder passwordEncoder; // BCrypt recomendado
    

    public ResponseEntity<?> login(@RequestParam String email, @RequestParam String password) {
        try {
            long totalUsuarios = personaRepository.count();
            if (totalUsuarios == 0) {
                String hardcodedEmail = "admin@fenixtys.com";
                String hardcodedPassword = "7963905619731221"; // clave en texto plano
                if (email.equals(hardcodedEmail) && password.equals(hardcodedPassword)) {
                    // Generar token manualmente con un UserDetails ficticio
                    UserDetails fakeAdmin = User.builder()
                        .username(hardcodedEmail)
                        .password("") // sin necesidad de validarlo
                        .authorities(List.of()) // sin roles
                        .build();

                    String token = jwtUtil.generateToken(fakeAdmin.getUsername());
                    PersonaEntity  personaaux= new PersonaEntity();
                    personaaux.setActivo(true);
                    personaaux.setApellidos("De Memaoria");
                    personaaux.setEmail(hardcodedEmail);
                    personaaux.setId(Long.parseLong("0"));
                    personaaux.setNombres("Usuario ");
                    return ResponseEntity.ok(new LoginResponseDTO(token,personaaux));
                } else {
                    return ResponseEntity.status(401).body("Credenciales inválidas");
                }
            }            
            authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(email, password)
            );
            UserDetails userDetails = userDetailsService.loadUserByUsername(email);
            Optional<PersonaEntity> perso = personaRepository.findByEmailAndActivoTrue(email);
            List<PersonaRolEntity> roeslesperona = personaRolRepository.findByPersonaIdAndActivoTrue(perso.get().getId());
            
            LoginResponseDTO   auxiliarListaRoles = new LoginResponseDTO();
            auxiliarListaRoles.setRoles(roeslesperona);
            // claims adicionales opcionales
            Map<String, Object> extra = new HashMap<>();
            extra.put(JwtUtil.CLAIM_UID, perso.get().getId());
            extra.put(JwtUtil.CLAIM_EMAIL, perso.get().getEmail());
            extra.put(JwtUtil.CLAIM_NAME, perso.get().getNombres() + " " + perso.get().getApellidos());
            extra.put(JwtUtil.CLAIM_ROLES, auxiliarListaRoles.getRolesPersoanaList());
            

            // Combinar roles (desde authorities) + extra claims:
            String token = jwtUtil.generateToken(userDetails.getUsername(),
                                                 userDetails.getAuthorities(),
                                                 extra);
            
/*            Map<String, Object> claims = Map.of(
                JwtUtil.CLAIM_ROLES, List.of("ROLE_ADMIN"),
                JwtUtil.CLAIM_UID, 0L,
                JwtUtil.CLAIM_EMAIL, email,
                JwtUtil.CLAIM_NAME, "Usuario De Memoria"
            );
            String token = jwtUtil.generateToken(userDetails.getUsername(),claims);*/
            return ResponseEntity.ok(new LoginResponseDTO(token,perso.get(),roeslesperona));
        } catch (Exception e) {
            return ResponseEntity.status(401).body("Credenciales inválidas");
        }
    }
    

}
