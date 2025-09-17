package kr.or.ddit.config;// package kr.or.ddit.config; 와 같이 적절한 패키지에 위치시키세요.

import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.logout.LogoutSuccessHandler;
import org.springframework.stereotype.Component;

import java.io.IOException;

@Component // 이 클래스를 스프링 빈으로 등록합니다.
public class CustomLogoutSuccessHandler implements LogoutSuccessHandler {

    @Override
    public void onLogoutSuccess(HttpServletRequest request,
                                HttpServletResponse response,
                                Authentication authentication) throws IOException, ServletException {
        
        // 1. accessToken 쿠키 삭제
        Cookie accessTokenCookie = new Cookie("accessToken", null); // value를 null로 설정
        accessTokenCookie.setMaxAge(0); // 만료 시간을 0으로 설정하여 즉시 삭제
        accessTokenCookie.setPath("/");
        response.addCookie(accessTokenCookie);

        // 2. refreshToken 쿠키 삭제
        Cookie refreshTokenCookie = new Cookie("refreshToken", null);
        refreshTokenCookie.setMaxAge(0);
        refreshTokenCookie.setPath("/");
        response.addCookie(refreshTokenCookie);

        // 3. 로그아웃 성공 메시지를 띄우기 위해 기존처럼 리다이렉트
        // 이 URL로 이동해야 login.jsp의 <c:if test="${not empty param.logout}"> 부분이 동작합니다.
        response.sendRedirect("/login?logout");
    }
}