package com.fenixtys.gestion.persistence.dto;


import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import java.util.ArrayList;
import java.util.List;
import java.util.Comparator;
import java.util.stream.Collectors;


public class LoginResponseDTO {
    private String token;
    
    
    private Long id;

    
    private String nombres;

    
    private String apellidos;

           
    private String email;

         
    
    private List<PersonaRolDTO> RolesPeroana;

    public LoginResponseDTO(String token,PersonaEntity people,List<PersonaRolEntity>  listaRoles) {
        this.token = token;
        this.id = people.getId();
        this.nombres = people.getNombres();
        this.apellidos = people.getApellidos();
        this.email = people.getEmail();
        PersonaRolDTO auxi= new PersonaRolDTO();
        List<PersonaRolDTO>  rolesAsignados =  new ArrayList();
        for (PersonaRolEntity personaRol : listaRoles) {
            auxi.setId(personaRol.getId());
            auxi.setIdPersona(personaRol.getPersona().getId());
            auxi.setIdRol(personaRol.getRol().getId());
            auxi.setNombreRol(personaRol.getRol().getValor());
            rolesAsignados.add(auxi);
            auxi= new PersonaRolDTO();
        }
        this.RolesPeroana = ordenarYQuitarDuplicadosPorNombreRol(rolesAsignados);
    }
    
    public List<PersonaRolDTO> ordenarYQuitarDuplicadosPorNombreRol(List<PersonaRolDTO> lista) {
        return lista.stream()
                // Usamos toMap para eliminar duplicados basados en nombreRol
                .collect(Collectors.toMap(
                        PersonaRolDTO::getNombreRol, // clave para detectar duplicados
                        dto -> dto,                  // valor
                        (dto1, dto2) -> dto1          // si hay duplicado, nos quedamos con el primero
                ))
                .values()
                .stream()
                // Ordenamos alfabéticamente por nombreRol
                .sorted(Comparator.comparing(PersonaRolDTO::getNombreRol, String.CASE_INSENSITIVE_ORDER))
                .collect(Collectors.toList());
    }
    
    public LoginResponseDTO(String token,PersonaEntity people) {
        this.token = token;
        this.id = people.getId();
        this.nombres = people.getNombres();
        this.apellidos = people.getApellidos();
        this.email = people.getEmail();
        this.RolesPeroana = null;
    }

    public String getToken() {
        return token;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    
    public List<PersonaRolDTO> getRolesPeroana() {
        return RolesPeroana;
    }

        
    
    
}
