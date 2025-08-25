package com.fenixtys.gestion.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;

import java.security.Key;
import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;
import javax.crypto.SecretKey;

@Component
public class JwtUtil {

    
    // ======== Claim keys (convención) ========
    public static final String CLAIM_ROLES = "roles";   // List<String>
    public static final String CLAIM_UID   = "uid";     // Long/String
    public static final String CLAIM_EMAIL = "email";   // String
    public static final String CLAIM_NAME  = "name";    // String
    public static final String CLAIM_PHOTHO  = "photo";    // String
    public static final String CLAIM_PHOTHOBASE64  = "base64";    // String
    
    
    private final String secretBase64;
    private final long   expirationMs;
    private final String issuer;
    private final String audience;

    public JwtUtil(
        @Value("${jwt.secret}") String secretBase64,
        @Value("${jwt.expiration:3600000}") long expirationMs,
        @Value("${jwt.issuer:fenixtys-gestion}") String issuer,
        @Value("${jwt.audience:}") String audience) {
      this.secretBase64 = secretBase64;
      this.expirationMs = expirationMs;
      this.issuer = issuer;
      this.audience = audience;
    }
    

    // ======== Core ========
    private SecretKey getKey() {
        byte[] keyBytes = io.jsonwebtoken.io.Decoders.BASE64.decode(secretBase64);
        return io.jsonwebtoken.security.Keys.hmacShaKeyFor(keyBytes); // devuelve SecretKey
    }
    private Date now() {
        return new Date();
    }

    private Date expiryFromNow() {
        return new Date(System.currentTimeMillis() + expirationMs);
    }

    // ======== Generate (sobrecargas) ========

    /** Token simple: sólo subject */
    public String generateToken(String subject) {
        return baseBuilder(new HashMap<>(), subject).compact();
    }

    /** Token desde UserDetails: añade roles como claim "roles" */
    public String generateToken(UserDetails user) {
        Map<String, Object> claims = new HashMap<>();
        claims.put(CLAIM_ROLES, authoritiesToRoles(user.getAuthorities()));
        claims.put(CLAIM_EMAIL, user.getUsername()); // si el username es email
        return baseBuilder(claims, user.getUsername()).compact();
    }

    /** Token con claims extra arbitrarios */
    public String generateToken(String subject, Map<String, Object> extraClaims) {
        return baseBuilder(new HashMap<>(extraClaims), subject).compact();
    }

    /** Token con claims extra + roles explícitos */
    public String generateToken(String subject,
                                Collection<? extends GrantedAuthority> authorities,
                                Map<String, Object> extraClaims) {
        Map<String, Object> claims = new HashMap<>(Optional.ofNullable(extraClaims).orElseGet(HashMap::new));
        claims.put(CLAIM_ROLES, authoritiesToRoles(authorities));
        return baseBuilder(claims, subject).compact();
    }

    /** Builder común (header, issuer, audience opcional, iat/exp) */
    private io.jsonwebtoken.JwtBuilder baseBuilder(Map<String, Object> claims, String subject) {
        var builder = Jwts.builder()
                .header().type("JWT").and()
                .claims(claims)
                .subject(subject)
                .issuer(issuer)
                .issuedAt(now())
                .expiration(expiryFromNow());

        if (audience != null && !audience.isBlank()) {
            builder = builder.audience().add(audience).and();
        }

        // 0.12.x: deja que JJWT seleccione HSxxx según la clave HMAC
        return builder.signWith(getKey());
    }

    private List<String> authoritiesToRoles(Collection<? extends GrantedAuthority> authorities) {
        if (authorities == null) return List.of();
        return authorities.stream()
                .map(GrantedAuthority::getAuthority)
                .filter(Objects::nonNull)
                .distinct()
                .sorted(String.CASE_INSENSITIVE_ORDER)
                .collect(Collectors.toList());
    }

    // ======== Extract ========

    public String extractUsername(String token) {
        return extractClaim(token, Claims::getSubject);
    }

    public Date extractExpiration(String token) {
        return extractClaim(token, Claims::getExpiration);
    }

    public String extractIssuer(String token) {
        return extractClaim(token, Claims::getIssuer);
    }

    @SuppressWarnings("unchecked")
    public List<String> extractRoles(String token) {
        Object val = extractAllClaims(token).get(CLAIM_ROLES);
        if (val instanceof List<?> list) {
            return list.stream().map(String::valueOf).collect(Collectors.toList());
        }
        return List.of();
    }

    public <T> T extractClaim(String token, Function<Claims, T> resolver) {
        return resolver.apply(extractAllClaims(token));
    }

    public Claims extractAllClaims(String token) {
        // 0.12.x: parser nuevo
        return Jwts.parser()
                .verifyWith(getKey())
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

    // ======== Validate ========

    public boolean isTokenValid(String token, UserDetails user) {
        try {
            String username = extractUsername(token);
            return username.equals(user.getUsername())
                    && !isExpired(token)
                    && issuerOk(token)
                    && audienceOk(token);
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isExpired(String token) {
        return extractExpiration(token).before(now());
    }

    private boolean issuerOk(String token) {
        String tokIssuer = extractIssuer(token);
        return tokIssuer == null || tokIssuer.equals(issuer);
    }

    private boolean audienceOk(String token) {
        if (audience == null || audience.isBlank()) return true; // no se exige
        Set<String> tokAud = extractClaim(token, Claims::getAudience); // 0.12.x devuelve Set<String>
        return tokAud != null && tokAud.contains(audience);
    }

    
    
}
