package kr.or.ddit.config.jwt;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.FilterChain;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.user.mapper.RefreshTokenMapper;
import kr.or.ddit.vo.RefreshTokenVO;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import java.io.IOException;
import java.util.Date;
import java.util.Map;

public class JWTAuthenticationFilter extends UsernamePasswordAuthenticationFilter {
    private final TokenProvider tokenProvider;
    private final RefreshTokenMapper refreshTokenMapper;
    private final ObjectMapper objectMapper = new ObjectMapper();

    public JWTAuthenticationFilter(AuthenticationManager authManager,
                                   TokenProvider tokenProvider,
                                   RefreshTokenMapper refreshTokenMapper) {
        super(authManager); // super() 생성자 호출
        this.tokenProvider = tokenProvider;
        this.refreshTokenMapper = refreshTokenMapper;
        setFilterProcessesUrl("/auth/login"); // 처리할 URL 지정
    }

    @Override
    public Authentication attemptAuthentication(HttpServletRequest req,
                                                HttpServletResponse res)
        throws AuthenticationException {
        // ✨ 이 부분을 JSON 읽는 로직으로 완전히 교체합니다. ✨
        try {
            // JSON 바디에서 email/password 꺼내기
            Map<String, String> creds = objectMapper
                .readValue(req.getInputStream(), Map.class);

            UsernamePasswordAuthenticationToken authToken =
                new UsernamePasswordAuthenticationToken(
                    creds.get("email"),
                    creds.get("password"),
                    null // authorities
                );


            // ✨ this.authManager.authenticate(authToken) 대신
            // 부모 클래스의 getAuthenticationManager()를 사용합니다. ✨
            return getAuthenticationManager().authenticate(authToken);
        } catch (IOException e) {
            // JSON 파싱 실패 시 예외 처리
            throw new RuntimeException("Error reading authentication credentials from request", e);
        }
    }

    @Override
    protected void successfulAuthentication(HttpServletRequest req,
                                            HttpServletResponse res,
                                            FilterChain chain,
                                            Authentication auth) throws IOException {
        // ... (이전 코드와 동일)
        // 1. 토큰 생성
        String accessToken  = tokenProvider.createAccessToken(auth);
        String refreshToken = tokenProvider.createRefreshToken(auth);

        // 2. Refresh Token을 DB에 저장 (기존 로직 유지)
        refreshTokenMapper.deleteByEmail(auth.getName()); // 기존 토큰 삭제(선택)
        refreshTokenMapper.insert(
            new RefreshTokenVO(
                refreshToken,
                auth.getName(),
                new Date(System.currentTimeMillis() + tokenProvider.getRefreshExpire())
            )
        );

        // 3. Access Token을 HTTP Only 쿠키로 설정
        Cookie accessTokenCookie = new Cookie("accessToken", accessToken);
        accessTokenCookie.setHttpOnly(true);
        accessTokenCookie.setPath("/");
        accessTokenCookie.setMaxAge((int) (tokenProvider.getRefreshExpire() / 1000));
        res.addCookie(accessTokenCookie);

        // 4. Refresh Token을 HTTP Only 쿠키로 설정
        Cookie refreshTokenCookie = new Cookie("refreshToken", refreshToken);
        refreshTokenCookie.setHttpOnly(true);
        refreshTokenCookie.setPath("/");
        refreshTokenCookie.setMaxAge((int) (tokenProvider.getRefreshExpire() / 1000));
        res.addCookie(refreshTokenCookie);

        // 5. 클라이언트에게 응답
        res.setContentType("application/json;charset=UTF-8");
        res.getWriter().write(
            objectMapper.writeValueAsString(
                Map.of("message", "Login successful, tokens issued in cookies")
            )
        );
    }

    @Override
    protected void unsuccessfulAuthentication(HttpServletRequest request,
                                              HttpServletResponse response,
                                              AuthenticationException failed) throws IOException, jakarta.servlet.ServletException {
        // 기존과 동일
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.setContentType("application/json;charset=UTF-8");

        // 보여주고 싶은 메시지를 직접 지정.
        String errorMessage = "이메일 또는 비밀번호가 올바르지 않습니다.";


        response.getWriter().write(objectMapper.writeValueAsString(
            Map.of("error", "Authentication Failed", "message", errorMessage)));
    }
}