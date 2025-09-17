package kr.or.ddit.user.controller;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.config.jwt.TokenProvider;
import kr.or.ddit.user.mapper.RefreshTokenMapper;
import kr.or.ddit.user.service.UserService;
import kr.or.ddit.vo.RefreshTokenVO;
import kr.or.ddit.vo.UserSocialVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.*;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;


import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.Date;

@Controller
public class KakaoOauthController {

    private static final String REST_API_KEY   = "efb4ae9d464b6b29c8624d3793022e6e";
    private static final String REDIRECT_URI   = "http://localhost/oauth/kakao/callback";

    @Autowired private UserService userService;
    @Autowired private RestTemplate restTemplate;
    @Autowired private ObjectMapper objectMapper;
    @Autowired private UserDetailsService userDetailsService;
    @Autowired private TokenProvider tokenProvider;
    @Autowired private RefreshTokenMapper refreshTokenMapper;

    @GetMapping("/oauth/kakao")
    public String redirectToKakao() throws Exception {
        String authorizeUrl = "https://kauth.kakao.com/oauth/authorize"
            + "?response_type=code"
            + "&client_id=" + REST_API_KEY
            + "&redirect_uri=" + URLEncoder.encode(REDIRECT_URI, StandardCharsets.UTF_8);
        return "redirect:" + authorizeUrl;
    }

    @GetMapping("/oauth/kakao/callback")
    public void kakaoCallback(
        @RequestParam("code") String code,
        HttpServletResponse response
    ) throws Exception {

        // 1) 카카오 토큰 교환
        HttpHeaders tokenHeaders = new HttpHeaders();
        tokenHeaders.setContentType(MediaType.APPLICATION_FORM_URLENCODED);
        String tokenBody = "grant_type=authorization_code"
            + "&client_id="   + REST_API_KEY
            + "&redirect_uri="+ URLEncoder.encode(REDIRECT_URI, StandardCharsets.UTF_8)
            + "&code="        + code;
        HttpEntity<String> tokenReq = new HttpEntity<>(tokenBody, tokenHeaders);
        ResponseEntity<String> tokenRes = restTemplate.exchange(
            "https://kauth.kakao.com/oauth/token",
            HttpMethod.POST,
            tokenReq,
            String.class
        );
        JsonNode tokenNode = objectMapper.readTree(tokenRes.getBody());
        String kakaoAccessToken = tokenNode.get("access_token").asText();

        // 2) 카카오 프로필 조회
        HttpHeaders profHeaders = new HttpHeaders();
        profHeaders.setBearerAuth(kakaoAccessToken);
        HttpEntity<Void> profReq = new HttpEntity<>(profHeaders);
        ResponseEntity<String> profRes = restTemplate.exchange(
            "https://kapi.kakao.com/v2/user/me",
            HttpMethod.GET,
            profReq,
            String.class
        );
        JsonNode profile = objectMapper.readTree(profRes.getBody());
        String kakaoId  = profile.get("id").asText();

        // 3) USER_SOCIAL 테이블 처리
        UserSocialVO social = userService.findSocial("KAKAO", kakaoId);
        String email = "kakao@test.com";  // 이미 USERS 테이블에 존재해야 합니다
        if (social == null) {
            social = new UserSocialVO();
            social.setEmail(email);
            social.setProvider("KAKAO");
            social.setProviderUserId(kakaoId);
            social.setAccessToken(kakaoAccessToken);
            userService.insertSocial(social);
            userService.addAuth(email, "ROLE_USER");
        } else {
            userService.updateSocialToken("KAKAO", kakaoId, kakaoAccessToken);
        }

        // 4) UserDetails 로드 후 Authentication 생성
        UserDetails userDetails = userDetailsService.loadUserByUsername(email);
        Authentication auth = new UsernamePasswordAuthenticationToken(
            userDetails, null, userDetails.getAuthorities()
        );

        // 5) JWT 액세스·리프레시 토큰 생성
        String accessToken  = tokenProvider.createAccessToken(auth);
        String refreshToken = tokenProvider.createRefreshToken(auth);

        // 6) 리프레시 토큰 DB 저장 (만료시간 포함)
        RefreshTokenVO vo = new RefreshTokenVO();
        vo.setEmail(email);
        vo.setToken(refreshToken);
        vo.setExpiresAt(
            Date.from(
                Instant.now()
                    .plusMillis(tokenProvider.getRefreshExpire())
            )
        );
        refreshTokenMapper.insert(vo);

        // 7) 클라이언트에 스크립트 내려서 localStorage에 토큰 심고 홈으로 이동
        response.setContentType("text/html; charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.write("<script>"
                + "localStorage.setItem('accessToken','"  + accessToken  + "');"
                + "localStorage.setItem('refreshToken','" + refreshToken + "');"
                + "window.location.href = '/';"
                + "</script>"
            );
        }
    }
}
