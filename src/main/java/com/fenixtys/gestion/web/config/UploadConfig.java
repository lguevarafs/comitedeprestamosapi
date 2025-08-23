import jakarta.annotation.PostConstruct;  // ✅ Correcto para Spring Boot 3+
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.Files;
import java.io.IOException;

@Configuration
@ConfigurationProperties(prefix = "app.upload")
public class UploadConfig {

    private Directorio directorio = new Directorio();

    public static class Directorio {
        private String fotos;
        private String docs;
        private boolean fotosCrearSiNoExiste = true;
        private boolean docsCrearSiNoExiste = true;

        // Getters y Setters
        public String getFotos() { return fotos; }
        public void setFotos(String fotos) { this.fotos = fotos; }
        
        public String getDocs() { return docs; }
        public void setDocs(String docs) { this.docs = docs; }
        
        public boolean isFotosCrearSiNoExiste() { return fotosCrearSiNoExiste; }
        public void setFotosCrearSiNoExiste(boolean fotosCrearSiNoExiste) { this.fotosCrearSiNoExiste = fotosCrearSiNoExiste; }
        
        public boolean isDocsCrearSiNoExiste() { return docsCrearSiNoExiste; }
        public void setDocsCrearSiNoExiste(boolean docsCrearSiNoExiste) { this.docsCrearSiNoExiste = docsCrearSiNoExiste; }
    }

    @PostConstruct  // ✅ Ahora de jakarta.annotation
    public void init() {
        crearDirectorioSiNoExiste(getFotosPath(), directorio.isFotosCrearSiNoExiste());
        crearDirectorioSiNoExiste(getDocsPath(), directorio.isDocsCrearSiNoExiste());
    }

    private void crearDirectorioSiNoExiste(Path path, boolean crear) {
        if (!Files.exists(path) && crear) {
            try {
                Files.createDirectories(path);
                System.out.println("Directorio creado: " + path);
            } catch (IOException e) {
                throw new RuntimeException("No se pudo crear el directorio: " + path, e);
            }
        }
    }

    public Path getFotosPath() {
        return Paths.get(directorio.getFotos());
    }

    public Path getDocsPath() {
        return Paths.get(directorio.getDocs());
    }

    public Directorio getDirectorio() { return directorio; }
    public void setDirectorio(Directorio directorio) { this.directorio = directorio; }
}