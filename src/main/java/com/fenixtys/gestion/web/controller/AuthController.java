package com.fenixtys.gestion.web.controller;

import com.fenixtys.gestion.persistence.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;


@RestController
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private AuthService authService;

    
//    @CrossOrigin(origins = "http://localhost:4200", allowCredentials = "true")  
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestParam String email, @RequestParam String password) {
        return authService.login(email, password);        
    }
}


/*
public class AuthController {

    @Autowired
    private AuthService authService;
    
    @Autowired
    private JwtUtil jwtUtil;
    
/*
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestParam String email, @RequestParam String password) {
        boolean success = authService.login(email, password);
        return ResponseEntity.ok(Map.of("login", success));
    }
  */  
/*     @PostMapping("/login")
    public ResponseEntity<?> login(@RequestParam String email, @RequestParam String password) {
        boolean success = authService.login(email, password);

        if (!success) {
            return ResponseEntity.status(401).body(Map.of("error", "Credenciales inválidas"));
        }

        // Cargar UserDetails desde el servicio
        
        UserDetails userDetails = authService.loadUserByUsername(loginRequestDTO.getEmail());

        // Generar token
        String token = jwtUtil.generateToken(userDetails);

        return ResponseEntity.ok(new LoginResponseDTO(token));
    }
}*/
