package com.fenixtys.gestion.security;

import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    private final SeguridadPersonaRepository seguridadPersonaRepository;

    public UserDetailsServiceImpl(SeguridadPersonaRepository seguridadPersonaRepository) {
        this.seguridadPersonaRepository = seguridadPersonaRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        return seguridadPersonaRepository.findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(email)
                .map(seguridadPersona -> new org.springframework.security.core.userdetails.User(
                        seguridadPersona.getPersona().getEmail(),
                        seguridadPersona.getPassword(), // asegúrate que este campo está encriptado
                        true, true, true, true,
                        new java.util.ArrayList<>()
                ))
                .orElseThrow(() -> new UsernameNotFoundException("Usuario no encontrado con email: " + email));
    }
}
