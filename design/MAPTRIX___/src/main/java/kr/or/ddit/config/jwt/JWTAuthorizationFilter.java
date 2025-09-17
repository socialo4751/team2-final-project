package kr.or.ddit.config.jwt;

import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.filter.OncePerRequestFilter;

import jakarta.servlet.FilterChain;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@Slf4j
public class JWTAuthorizationFilter extends OncePerRequestFilter {
    private final TokenProvider tokenProvider;

    public JWTAuthorizationFilter(TokenProvider tokenProvider) {
        this.tokenProvider = tokenProvider;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest req,
                                    HttpServletResponse res,
                                    FilterChain chain)
        throws IOException, jakarta.servlet.ServletException {

        // ✨ 로그인 페이지는 토큰 검사 로직을 실행하지 않고 건너뜁니다.
        if ("/login".equals(req.getRequestURI())) {
            log.debug("Login page request, skipping JWT filter.");
            chain.doFilter(req, res);
            return;
        }

        String accessToken = null;
        Cookie[] cookies = req.getCookies();

        System.out.println("DEBUG JWTAuthFilter: Request Path: " + req.getRequestURI()); // 요청 URI 확인
        System.out.println("DEBUG JWTAuthFilter: Total cookies found: " + (cookies != null ? cookies.length : 0)); // 총 쿠키 개수

        if (cookies != null) {
            for (Cookie cookie : cookies) {
                System.out.println("DEBUG JWTAuthFilter: Cookie Name: " + cookie.getName() + ", Value: " + cookie.getValue() + ", HttpOnly: " + cookie.isHttpOnly() + ", Secure: " + cookie.getSecure()); // 각 쿠키 정보 출력
                if ("accessToken".equals(cookie.getName())) {
                    accessToken = cookie.getValue();
                    System.out.println("DEBUG JWTAuthFilter: accessToken cookie found.");
                }
            }
        }

        if (accessToken != null) {
            log.debug("Access Token Found. Validating...");
            if (tokenProvider.validate(accessToken)) {
                log.info("Access Token is VALID. Setting authentication."); // 중요 정보는 INFO 레벨로
                Authentication auth = tokenProvider.getAuthentication(accessToken);
                SecurityContextHolder.getContext().setAuthentication(auth);
            } else {
                log.warn("Access Token is INVALID or expired."); // 경고 상황은 WARN 레벨로
            }
        } else {
            log.debug("No accessToken cookie found.");
        }

        chain.doFilter(req, res);
    }
}