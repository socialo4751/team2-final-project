package kr.or.ddit.config;

import jakarta.servlet.DispatcherType;
import kr.or.ddit.config.jwt.JWTAuthenticationFilter;
import kr.or.ddit.config.jwt.JWTAuthorizationFilter;
import kr.or.ddit.config.jwt.TokenProvider;
import kr.or.ddit.user.mapper.RefreshTokenMapper;
import kr.or.ddit.user.service.impl.UserDetailServiceImpl;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.LoginUrlAuthenticationEntryPoint;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;


@Configuration
@EnableWebSecurity
public class SecurityConfig{

    private final UserDetailServiceImpl userDetailServiceImpl;
    private final TokenProvider tokenProvider;
    private final RefreshTokenMapper refreshTokenMapper;
    private final CustomLogoutSuccessHandler customLogoutSuccessHandler;

    public SecurityConfig(
        UserDetailServiceImpl userDetailServiceImpl,
        TokenProvider tokenProvider,
        RefreshTokenMapper refreshTokenMapper,
        CustomLogoutSuccessHandler customLogoutSuccessHandler
    ) {
        this.userDetailServiceImpl  = userDetailServiceImpl;
        this.tokenProvider          = tokenProvider;
        this.refreshTokenMapper     = refreshTokenMapper;
        this.customLogoutSuccessHandler = customLogoutSuccessHandler;
    }

    @Bean
    public SecurityFilterChain securityFilterChain(
        HttpSecurity http,
        AuthenticationConfiguration authConfig
    ) throws Exception {
        AuthenticationManager authManager = authConfig.getAuthenticationManager();

        JWTAuthenticationFilter jwtAuthFilter =
            new JWTAuthenticationFilter(authManager, tokenProvider, refreshTokenMapper);

        http
            .csrf(AbstractHttpConfigurer::disable)
            .sessionManagement(sm ->
                sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS)
                //세션 정책 : STATELESS
            )
            .formLogin(AbstractHttpConfigurer::disable)
            .httpBasic(AbstractHttpConfigurer::disable)
            // ✨ 로그아웃 설정을 추가/수정
            .logout(logout -> logout
                .logoutUrl("/logout") // 로그아웃을 처리할 URL
                .logoutSuccessHandler(customLogoutSuccessHandler) // 우리가 만든 핸들러를 지정
                .invalidateHttpSession(true) // 세션 무효화
            )
            .authorizeHttpRequests(auth -> auth
                // 포워딩 허용
                .dispatcherTypeMatchers(DispatcherType.FORWARD).permitAll()
                .requestMatchers(
                    "/login", "/", "/css/**", "/js/**", "/images/**", "/fonts/**",
                    "/auth/**", "/oauth/**", "/**"
                ).permitAll()

                .anyRequest().authenticated()
            )

            .exceptionHandling(exceptions -> exceptions
                .authenticationEntryPoint(new LoginUrlAuthenticationEntryPoint("/login"))
            )
            .addFilterBefore(new JWTAuthorizationFilter(tokenProvider), UsernamePasswordAuthenticationFilter.class)
            // JWT 필터 가로채기
            .addFilterAt(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class);


        return http.build();
    }

    @Bean // 매니저 작동 => 비밀번호 인증 ✨
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }

    @Bean //필터링 거치지 않는다 ignore
    public WebSecurityCustomizer webSecurityCustomizer() {
        return (web) -> web.ignoring()
            .requestMatchers(
                "/css/**", "/js/**", "/images/**", "/fonts/**"
            );
    }

    @Bean // 매니저 비밀번호 검증 도구
    public BCryptPasswordEncoder passwordEncoder(){
        return new BCryptPasswordEncoder();
    }
}