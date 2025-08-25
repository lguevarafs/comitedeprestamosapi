package com.fenixtys.gestion.persistence.dto;


import com.fenixtys.gestion.persistence.entity.PersonaEntity;
import com.fenixtys.gestion.persistence.entity.PersonaRolEntity;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;
import java.util.Comparator;
import java.util.Objects;
import java.util.Optional;
import java.util.TreeSet;
import java.util.stream.Collectors;


public class LoginResponseDTO {
    private String token;
    
    
    private Long id;

    
    private String nombres;

    
    private String apellidos;

           
    private String email;

    private String foto;
    
    private String foto64;
    
    private List<PersonaRolDTO> RolesPersoana;
    
    
    private List<String> RolesPersoanaList;
    
    
    private String getDocumentoEntityFileAsBase64Json(String fichero) {
        if(fichero!=null){
            if(fichero.isEmpty() || fichero.trim().length()<=0){
              return null;
            }    
        }
        Path baseDir = Paths.get("/home/lguevara/amazon/uploads/fotos").toAbsolutePath().normalize();
        Path target = baseDir.resolve(fichero).normalize();

        // Evita que accedan fuera del directorio base
        if (!target.startsWith(baseDir)) {
            return  "";
        }

        if (!Files.exists(target) || !Files.isRegularFile(target)) {
            return "";
        }

        try {
            byte[] fileContent = Files.readAllBytes(target);
            String base64 = Base64.getEncoder().encodeToString(fileContent);
            return base64;
        } catch (IOException e) {
            e.printStackTrace();
            return "";
        }
    }
    
    
    private static String sinTildes(String s) {
        if (s == null) return null;
        String nfd = Normalizer.normalize(s, Normalizer.Form.NFD);
        // \p{M} = marcas diacríticas. También limpiamos espacios extra.
        return nfd.replaceAll("\\p{M}+", "");
    }

    public LoginResponseDTO(String token,PersonaEntity people,List<PersonaRolEntity>  listaRoles) {
        this.token = token;
        this.id = people.getId();
        this.nombres = people.getNombres();
        this.apellidos = people.getApellidos();
        this.email = people.getEmail();
        this.foto  = people.getFoto();
        this.foto64 = getDocumentoEntityFileAsBase64Json(this.foto);        
        PersonaRolDTO auxi= new PersonaRolDTO();
        List<PersonaRolDTO>  rolesAsignados =  new ArrayList();
        List<String> RolesPersoanaList =  new ArrayList();;
        for (PersonaRolEntity personaRol : listaRoles) {
            auxi.setId(personaRol.getId());
            auxi.setIdPersona(personaRol.getPersona().getId());
            auxi.setIdRol(personaRol.getRol().getId());
            auxi.setNombreRol(personaRol.getRol().getValor());
            RolesPersoanaList.add(sinTildes(personaRol.getRol().getValor()).toUpperCase());
            rolesAsignados.add(auxi);
            auxi= new PersonaRolDTO();
        }
        this.RolesPersoana = ordenarYQuitarDuplicadosPorNombreRol(rolesAsignados);
        this.RolesPersoanaList=ordenarYQuitarDuplicados(RolesPersoanaList);
    }
    
    
    public void setRoles(List<PersonaRolEntity>  listaRoles) {
        PersonaRolDTO auxi= new PersonaRolDTO();
        List<PersonaRolDTO>  rolesAsignados =  new ArrayList();
        List<String> RolesPersoanaList =  new ArrayList();;
        for (PersonaRolEntity personaRol : listaRoles) {
            auxi.setId(personaRol.getId());
            auxi.setIdPersona(personaRol.getPersona().getId());
            auxi.setIdRol(personaRol.getRol().getId());
            auxi.setNombreRol(personaRol.getRol().getValor());
            RolesPersoanaList.add(sinTildes(personaRol.getRol().getValor()).toUpperCase());
            rolesAsignados.add(auxi);
            auxi= new PersonaRolDTO();
        }
        this.RolesPersoana = ordenarYQuitarDuplicadosPorNombreRol(rolesAsignados);
        this.RolesPersoanaList=ordenarYQuitarDuplicados(RolesPersoanaList);
    }
    
    public  List<String> ordenarYQuitarDuplicados(List<String> lista) {
        if (lista == null) return List.of();
        return lista.stream()
                .filter(Objects::nonNull)
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .collect(Collectors.collectingAndThen(
                        Collectors.toCollection(TreeSet::new), // quita repetidos y ordena A-Z
                        ArrayList::new
                ));
    }
    
    private  List<PersonaRolDTO> ordenarYQuitarDuplicadosPorNombreRol(List<PersonaRolDTO> lista) {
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
        this.RolesPersoana = null;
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

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }

    public String getFoto64() {
        return foto64;
    }

    public void setFoto64(String foto64) {
        this.foto64 = foto64;
    }

    public List<PersonaRolDTO> getRolesPersoana() {
        return RolesPersoana;
    }

    public List<String> getRolesPersoanaList() {
        return RolesPersoanaList;
    }

    public void setRolesPersoanaList(List<String> RolesPersoanaList) {
        this.RolesPersoanaList = RolesPersoanaList;
    }

    
    
    
    public LoginResponseDTO(String token, Long id, String nombres, String apellidos, String email, List<PersonaRolDTO> RolesPersoana) {
        this.token = token;
        this.id = id;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.email = email;
        this.RolesPersoana = RolesPersoana;
        this.foto = null;
        this.foto64 = null;
    }

    
    public LoginResponseDTO() {
        this.token = null;
        this.id = null;
        this.nombres = null;
        this.apellidos = null;
        this.email = null;
        this.RolesPersoana = null;
        this.foto = null;
        this.foto64 = null;
    }    
    
    
}
