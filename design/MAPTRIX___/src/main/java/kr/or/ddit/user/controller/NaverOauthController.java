package kr.or.ddit.user.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.user.mapper.RefreshTokenMapper;
import kr.or.ddit.config.jwt.TokenProvider;
import kr.or.ddit.vo.RefreshTokenVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.*;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.stereotype.Controller;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;

import java.time.Instant;
import java.util.Date;

@Controller
public class NaverOauthController {

    private static final String NAVER_CLIENT_ID     = "osgXD67hSi8oHmLUm6fq";
    private static final String NAVER_CLIENT_SECRET = "NOzw85_kbB";
    private static final String REDIRECT_URI        = "http://localhost/oauth/naver/callback";
    // 카카오와 동일한 하드코딩 이메일
    private static final String EMAIL = "kakao@test.com";

    @Autowired private RestTemplate        restTemplate;
    @Autowired private ObjectMapper        objectMapper;
    @Autowired private UserDetailsService  userDetailsService;
    @Autowired private TokenProvider tokenProvider;
    @Autowired
    private RefreshTokenMapper refreshTokenMapper;

    // 1) 네이버 인증 요청
    @GetMapping("/oauth/naver")
    public String redirectToNaver() throws Exception {
        String state = "xyz"; // 간단하게 고정해도 무방
        String authorizeUrl = "https://nid.naver.com/oauth2.0/authorize"
            + "?response_type=code"
            + "&client_id="    + NAVER_CLIENT_ID
            + "&redirect_uri=" + REDIRECT_URI
            + "&state="        + state
            + "&scope=email";  // 이메일 scope 추가
        return "redirect:" + authorizeUrl;
    }

    // 2) 콜백 처리: 이메일은 무조건 하드코딩
    @GetMapping("/oauth/naver/callback")
    public void naverCallback(
        @RequestParam String code,
        @RequestParam String state,
        HttpServletResponse response
    ) throws Exception {
        // 토큰 교환
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
        MultiValueMap<String,String> body = new LinkedMultiValueMap<>();
        body.add("grant_type",    "authorization_code");
        body.add("client_id",     NAVER_CLIENT_ID);
        body.add("client_secret", NAVER_CLIENT_SECRET);
        body.add("redirect_uri",  REDIRECT_URI);
        body.add("code",          code);
        body.add("state",         state);

        ResponseEntity<String> tokenRes = restTemplate.postForEntity(
            "https://nid.naver.com/oauth2.0/token",
            new HttpEntity<>(body, headers),
            String.class
        );
        String accessToken = objectMapper.readTree(tokenRes.getBody())
            .get("access_token").asText();

        // social 저장 없이, 바로 인증 처리
        Authentication auth = new UsernamePasswordAuthenticationToken(
            userDetailsService.loadUserByUsername(EMAIL),
            null,
            userDetailsService.loadUserByUsername(EMAIL).getAuthorities()
        );
        SecurityContextHolder.getContext().setAuthentication(auth);

        // JWT 발급
        String jwt = tokenProvider.createAccessToken(auth);

        // JWT 발급 뒤에
        String refreshToken = tokenProvider.createRefreshToken(auth);

        RefreshTokenVO vo = new RefreshTokenVO();
        vo.setEmail(EMAIL);
        vo.setToken(refreshToken);
        vo.setExpiresAt(Date.from(
            Instant.now().plusMillis(tokenProvider.getRefreshExpire())
        ));
        refreshTokenMapper.insert(vo);

        // 로컬스토리지에 심고 홈으로
        response.setContentType("text/html; charset=UTF-8");
        try (var out = response.getWriter()) {
            out.write("""
                <script>
                  localStorage.setItem('accessToken','%s');
                  window.location.href = '/';
                </script>
                """.formatted(jwt));
        }
    }
}
