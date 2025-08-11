package com.fenixtys.gestion.persistence.service;

import com.fenixtys.gestion.persistence.crud.SeguridadPersonaCrudRepository;
import com.fenixtys.gestion.persistence.dto.SeguridadPersonaDTO;
import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.SeguridadPersonaEntity;
import com.fenixtys.gestion.persistence.repository.PersonaRepository;
import com.fenixtys.gestion.persistence.repository.SeguridadPersonaRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;

@Service
public class SeguridadPersonaService {

    private final SeguridadPersonaCrudRepository repository;
    
    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Autowired
    private SeguridadPersonaRepository seguridadPersona;
    
    @Autowired
    private PersonaRepository personaRepository;
    
    

    public SeguridadPersonaService(SeguridadPersonaCrudRepository repository) {
        this.repository = repository;
    }

    public List<SeguridadPersonaEntity> getAll() {
        return repository.findAll();
    }

    public Optional<SeguridadPersonaEntity> getById(Long id) {
        return repository.findById(id);
    }

    public SeguridadPersonaEntity save(SeguridadPersonaEntity seguridadPersona) {
        return repository.save(seguridadPersona);
    }

   public SeguridadPersonaEntity update(Long id, SeguridadPersonaEntity seguridadPersona) {
        return repository.findById(id).map(existing -> {
            existing.setPassword(seguridadPersona.getPassword());  // Cambiado de setPassword a setClave
            existing.setActivo(seguridadPersona.getActivo());
            return repository.save(existing);
        }).orElseThrow(() -> new RuntimeException("Registro de seguridad no encontrado"));
    }

    public SeguridadPersonaDTO crearUsuarioConPassword(String email, String passwordPlano) {
        Optional<PersonaEntity> personas = personaRepository.findByEmailAndActivoTrue(email);
        PersonaEntity persona = new  PersonaEntity();
        SeguridadPersonaDTO usuario = new SeguridadPersonaDTO();
        if (!personas.isEmpty()) {
            persona  = personas.get();            
            usuario.setPersona(persona);
            // Encriptar la contraseña
            String passwordEncriptada = passwordEncoder.encode(passwordPlano);
            usuario.setPassword(passwordEncriptada);
            SeguridadPersonaEntity registro = new SeguridadPersonaEntity();
            registro.setPersona(persona);
            registro.setPassword(passwordPlano);
            seguridadPersona.save(registro);        
        }
        return usuario;
    }
    
    
    public SeguridadPersonaDTO actualizaUsuarioConPassword(String email, String passwordPlano) {
        Optional<PersonaEntity> personas = personaRepository.findByEmailAndActivoTrue(email);
        PersonaEntity persona = new  PersonaEntity();
        SeguridadPersonaDTO usuario = new SeguridadPersonaDTO();
        if (!personas.isEmpty()) {
            persona  = personas.get();                    
            usuario.setPersona(persona);
            boolean  existe=false;
            // Encriptar la contraseña
            String passwordEncriptada = passwordEncoder.encode(passwordPlano);
            usuario.setPassword(passwordEncriptada);

            SeguridadPersonaEntity  registro = new SeguridadPersonaEntity();        
            Optional<SeguridadPersonaEntity>  registros = seguridadPersona.findByPersona_EmailAndActivoTrueAndPersona_ActivoTrue(usuario.getEmail());;

            if (!registros.isEmpty()) {
                registro  = registros.get();
                existe=true;
                registro.setActivo(false);
                seguridadPersona.save(registro);
                registro = new SeguridadPersonaEntity();
            }else{
                registro = new SeguridadPersonaEntity();
            }           
            registro.setPersona(persona);
            registro.setPassword(passwordPlano);
            seguridadPersona.save(registro);        
        }
        return usuario;
    }
   
/*    public void delete(Long id) {
        repository.deleteById(id);
    }*/
}
