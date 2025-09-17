package kr.or.ddit.config.jwt; // TokenProvider의 실제 패키지

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import kr.or.ddit.user.service.impl.CustomUser;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;

import java.security.Key;
import java.util.Collection;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class TokenProvider {
    private final Key key;
    private final JwtProperties jwtProperties;

    private final long accessExpire = 30 * 60_000;
    private final long refreshExpire = 7 * 24 * 60*60_000;

    public TokenProvider(JwtProperties jwtProperties) {
        this.jwtProperties = jwtProperties;
        this.key = Keys.hmacShaKeyFor(jwtProperties.getSecretKey().getBytes());
        System.out.println("DEBUG TokenProvider: Initialized with Secret Key: " + jwtProperties.getSecretKey().substring(0, Math.min(jwtProperties.getSecretKey().length(), 10)) + "...");
    }

    public String createAccessToken(Authentication auth) {
        // 💥 기존 코드 (에러 발생 부분)
        // UsersVO usersVO = (UsersVO) auth.getPrincipal();

        // ✨ 수정 코드 ✨
        // Principal은 CustomUser 타입이므로, CustomUser로 변환합니다.
        CustomUser customUser = (CustomUser) auth.getPrincipal();

        // 디버깅용 로그도 CustomUser를 사용하도록 변경
        System.out.println("DEBUG TokenProvider: Creating Access Token for user: " + customUser.getUsername());
        System.out.println("DEBUG TokenProvider: User Authorities: " + customUser.getAuthorities());

        return Jwts.builder()
            // subject와 email은 customUser.getUsername()으로 얻을 수 있습니다. (username이 이메일이므로)
            .setSubject(customUser.getUsername())
            .claim("roles", customUser.getAuthorities())
            .claim("email", customUser.getUsername())

            // "name" 클레임은 CustomUser가 가지고 있는 사용자 이름 정보를 사용해야 합니다.
            // CustomUser 클래스에 getName()과 같은 메서드가 있다고 가정합니다.
            // 만약 UsersVO를 감싸고 있다면 customUser.getUsersVO().getName() 형태일 수 있습니다.
            // 사용하시는 CustomUser 클래스 구조에 맞게 이 부분을 수정해주세요.

            .setIssuer(jwtProperties.getIssuer())
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + accessExpire))
            .signWith(key, SignatureAlgorithm.HS256)
            .compact();
    }

    public String createRefreshToken(Authentication auth) {
        System.out.println("DEBUG TokenProvider: Creating Refresh Token for user: " + auth.getName());
        return Jwts.builder()
            .setSubject(auth.getName())
            .setIssuer(jwtProperties.getIssuer())
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + refreshExpire))
            .signWith(key, SignatureAlgorithm.HS256)
            .compact();
    }

    private Claims getClaims(String token) {
        try {
            return Jwts.parserBuilder()
                .setSigningKey(key)
                .build()
                .parseClaimsJws(token)
                .getBody();
        } catch (JwtException e) {
            System.err.println("ERROR TokenProvider: Failed to parse JWT claims: " + e.getMessage());
            throw e; // 예외를 다시 던져서 validate()에서 잡히도록 합니다.
        }
    }

    public Authentication getAuthentication(String token) {
        Claims claims = null;
        try {
            claims = getClaims(token);
            System.out.println("DEBUG TokenProvider: Claims parsed successfully for token: " + claims.getSubject());
            System.out.println("DEBUG TokenProvider: Claims roles: " + claims.get("roles"));
            System.out.println("DEBUG TokenProvider: Claims email: " + claims.get("email"));
        } catch (JwtException e) {
            System.err.println("ERROR TokenProvider: getAuthentication failed because token parsing failed.");
            return null; // 파싱 실패 시 Authentication 객체를 만들 수 없으므로 null 반환
        }


        Collection<? extends GrantedAuthority> authorities =
            ((List<?>)claims.get("roles")).stream()
                .map(roleObj -> {
                    if (roleObj instanceof java.util.Map) {
                        return new SimpleGrantedAuthority((String) ((java.util.Map<?, ?>) roleObj).get("authority"));
                    }
                    return new SimpleGrantedAuthority((String) roleObj);
                })
                .collect(Collectors.toList());

        UserDetails userDetails = new User(claims.getSubject(), "", authorities);

        System.out.println("DEBUG TokenProvider: UserDetails created: " + userDetails.getUsername() + ", Authorities: " + userDetails.getAuthorities());

        return new UsernamePasswordAuthenticationToken(userDetails, token, authorities);
    }

    public boolean validate(String token) {
        try {
            Jwts.parserBuilder().setSigningKey(key).build()
                .parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            System.err.println("ERROR TokenProvider: Token validation failed: " + e.getClass().getSimpleName() + " - " + e.getMessage());
            return false;
        }
    }

    public long getRefreshExpire() {
        return refreshExpire;
    }
}