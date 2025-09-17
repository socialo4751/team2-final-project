package kr.or.ddit.user.controller;

import kr.or.ddit.user.service.impl.CustomUser;
import kr.or.ddit.vo.UsersVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j // 로깅을 사용한다면 유지
@Controller
public class UsersViewController {

    @GetMapping("/login")
    public String login() {
        // "/WEB-INF/views/login.jsp"를 반환합니다.
        return "login";
    }

    // @RestController를 사용하면 메서드의 반환값이 자동으로 JSON으로 변환됩니다.
    @RestController
    @RequestMapping("/api/user") // API 경로를 명확히 분리
    public class UserApiController {

        @GetMapping("/me")
        public ResponseEntity<UsersVO> getMyInfo(@AuthenticationPrincipal CustomUser customUser) {
            // @AuthenticationPrincipal 어노테이션이 SecurityContextHolder에서
            // 현재 사용자의 Principal(CustomUser)을 직접 가져와 줍니다.

            if (customUser == null) {
                // 로그인하지 않은 사용자가 이 API를 호출한 경우
                return ResponseEntity.noContent().build(); // 내용 없음(204) 응답
            }

            // CustomUser 객체에서 실제 사용자 정보가 담긴 UsersVO를 꺼냅니다.
            UsersVO userInfo = customUser.getUsersVO();

            // UsersVO 객체를 JSON으로 변환하여 응답합니다.
            // (주의: UsersVO의 password 필드는 JSON으로 변환되지 않도록 @JsonIgnore 처리하는 것이 좋습니다)
            return ResponseEntity.ok(userInfo);
        }
    }
}