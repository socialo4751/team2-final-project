<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Spring Security 태그 라이브러리 추가 --%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>홈 페이지</title>
</head>
<body>
<%@ include file="/WEB-INF/views/include/topBar.jsp" %>
<h2>Hello Spring!!</h2>
<h1>환영합니다!</h1>

<%-- sec:authorize 태그를 사용하여 로그인 여부에 따라 다른 내용 표시 --%>
<sec:authorize access="isAuthenticated()"> <%-- 로그인한 사용자에게만 보임 --%>
    <p>환영합니다,
            <%-- sec:authentication 태그를 사용하여 사용자 이름 (이메일) 표시 --%>
        <sec:authentication property="principal.username"/>님!
    </p>
    <p>당신의 이메일: <sec:authentication property="principal.username"/></p>
    <%-- CustomUser (또는 UsersVO)에 name 필드가 있다면 다음과 같이 접근 가능 --%>
    <%-- <p>당신의 이름: <sec:authentication property="principal.name"/></p> --%>

    <%-- 권한에 따라 다른 내용 표시 --%>
    <sec:authorize access="hasRole('ADMIN')"> <%-- 'ADMIN' 권한을 가진 사용자에게만 보임 --%>
        <p style="color: red;">당신은 관리자입니다. 관리자 메뉴에 접근할 수 있습니다.</p>
        <a href="/admin/dashboard">관리자 대시보드</a>
    </sec:authorize>
    <sec:authorize access="hasAnyRole('ROLE_MEMBER', 'ROLE_USER')"> <%-- 'ROLE_MEMBER' 또는 'ROLE_USER' 권한을 가진 사용자에게만 보임 --%>
        <p style="color: blue;">일반 사용자 메뉴에 접근할 수 있습니다.</p>
        <a href="/user/profile">내 프로필</a>
    </sec:authorize>


    <%-- 로그아웃 버튼 (POST 요청으로 /logout 엔드포인트 호출) --%>
    <form action="/logout" method="post">
        <button type="submit">로그아웃</button>
    </form>
</sec:authorize>

<sec:authorize access="isAnonymous()"> <%-- 로그인하지 않은 사용자에게만 보임 --%>
    <p>로그인이 필요합니다.</p>
    <a href="/login">로그인하기</a>
    <a href="/signup">회원가입</a>
</sec:authorize>

<hr/>

<script>
    // 기존 localStorage 관련 JavaScript 코드 제거
    // document.addEventListener('DOMContentLoaded', () => { ... });
</script>
</body>
</html>