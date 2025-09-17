<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Spring Security 태그 라이브러리 추가 --%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>로그인</title>

    <link rel="stylesheet" href="<c:url value='/css/sweetalert2.min.css'/>"/>
    <script src="<c:url value='/js/sweetalert2.min.js'/>"></script>

    <script src="https://developers.kakao.com/sdk/js/kakao.min.js"></script>
    <script>
        // JS 키로 초기화
        Kakao.init('fee2c7b0cb94e410bf197ab1032e947');
        // 콜백 URI 준비
        const kakaoRedirectUri = window.location.origin
            + '<c:url value="/oauth/kakao/callback"/>';
    </script>
</head>
<body>
<c:if test="${not empty param.error}">
    <script>
        Swal.fire({
            toast: true,
            position: 'top-end',
            icon: 'error',
            title: '이메일 또는 비밀번호가 올바르지 않습니다.',
            showConfirmButton: false,
            timer: 3000
        });
    </script>
</c:if>

<%-- ✨ test 조건을 param.logout != null 로 변경합니다 ✨ --%>
<c:if test="${param.logout != null}">
    <script>
        Swal.fire({
            toast: true,
            position: 'top-end',
            icon: 'success',
            title: '정상적으로 로그아웃되었습니다.',
            showConfirmButton: false,
            timer: 3000
        });
    </script>
</c:if>

<h2>로그인</h2>
<%-- action URL을 /auth/login으로 변경 --%>
<form id="loginForm" action="/auth/login" method="post">

    <input
            id="email" name="email" type="email"
            placeholder="이메일" required
    />
    <input
            id="password" name="password" type="password"
            placeholder="비밀번호" required
    />
    <button type="submit">로그인</button>
</form>

<hr/>
<div><button onclick="location.href='/signup'">회원 가입</button></div>
<div><button onclick="location.href='/find-id'">아이디 찾기</button></div>
<div><button onclick="location.href='/find-password'">비밀번호 찾기</button></div>

<hr/>
<div>
    <a href="javascript:Kakao.Auth.authorize({ redirectUri: kakaoRedirectUri });">
        <img
                src="<c:url value='/images/kakao_login_btn.png'/>"
                alt="카카오 로그인"
                style="max-width:160px; height:auto;"
        />
    </a>
</div>
<div>
    <a href="<c:url value='/oauth/naver'/>">
        <img
                src="<c:url value='/images/naver_login_btn.png'/>"
                alt="네이버 로그인"
                style="max-width:160px; height:auto;"
        />
    </a>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const form = document.getElementById('loginForm');
        form.addEventListener('submit', async e => {
            e.preventDefault();
            // action URL을 /login으로 변경
            const res = await fetch(form.action /* = "/login" */, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    email: document.getElementById('email').value,
                    password: document.getElementById('password').value
                })
            });

            if (!res.ok) {
                // 로그인 실패 시 JSON 응답 처리 (JWTAuthenticationFilter에서 보낸 응답)
                const errorData = await res.json();
                return Swal.fire({
                    toast: true,
                    position: 'top-end',
                    icon: 'error',
                    title: errorData.message || '로그인 실패',
                    showConfirmButton: false,
                    timer: 3000
                });
            }
            // 토큰을 응답 바디에서 받지 않습니다. HttpOnly 쿠키로 자동 설정됩니다.
            // localStorage.setItem('accessToken', accessToken); // 이 줄 제거
            // localStorage.setItem('refreshToken', refreshToken); // 이 줄 제거

            // 로그인 성공 후 리다이렉트
            window.location.href = '/'; // 홈 페이지로 이동
        });
    });
</script>
</body>
</html>