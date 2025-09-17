<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- JSTL Core 태그 사용 -->
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- JSTL 포맷 태그 사용 -->
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- JSTL 함수 태그 사용 -->
<!DOCTYPE html>
<html lang="ko"> <!-- 문서 언어 설정 -->
<head>
    <meta charset="UTF-8"> <!-- 문자 인코딩 -->
    <meta http-equiv="X-UA-Compatible" content="IE=edge"> <!-- IE 호환 모드 -->
    <meta name="viewport" content="width=device-width, initial-scale=1"> <!-- 반응형 웹을 위한 뷰포트 설정 -->
    <title>Q&A</title> <!-- 페이지 제목 -->
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Material Icons -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="/css/style.css">
</head>
<%@ include file="/WEB-INF/views/include/top.jsp" %> <!-- 상단바 포함 -->
<body>

<!-- 메인 콘텐츠 -->
<div class="content">
    <!-- 사이드바 -->
    <c:set var="activeMenu" value="qna"/>
    <%@ include file="/WEB-INF/views/include/csSideBar.jsp" %>
    <div class="content-wrapper">
        <div>
            <div class="card-header bg-white border-bottom px-4 py-4 d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="m-0 fw-bold fs-2">반갑다</h4>
                    <div class="text-muted mt-2">
                        <span>카테고리: [기술문의]</span> |
                        <span>작성자: 최**</span> |
                        <span>2025.07.18</span>
                    </div>
                </div>

                <!-- 상태 뱃지 표시 -->
                <c:choose>
                    <c:when test="${empty qna.answer}">
                        <span class="badge bg-warning text-white fw-semibold status-badge">답변대기</span>
                    </c:when>
                    <c:otherwise>
                        <span class="badge bg-success fw-semibold status-badge">답변완료</span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="card-body px-4 py-4" style="font-size: 16px; line-height: 1.8;">
                안녕하십니까 반갑습니다.안녕하십니까 반갑습니다...안녕하십니까 반갑습니다.안녕하십니까 반갑습니다...안녕하십니까 반갑습니다.안녕하십니까 반갑습니다...안녕하십니까 반갑습니다.안녕하십니까
                반갑습니다...안녕하십니까 반갑습니다.안녕하십니까 반갑습니다...
            </div>

            <c:if test="${not empty qna.attachment}">
                <div class="card-footer bg-light">
                    <strong>첨부파일:</strong>
                    <a href="/download?file=${qna.attachment}" class="text-primary">
                            ${qna.attachmentName}
                    </a>
                </div>
            </c:if>

            <%--     <c:if test="${not empty qna.answer}">--%>
            <div class="card-body border-top bg-light px-4 py-4">
                <h5 class="text-black fw-bold">관리자 답변 인데 어디감?</h5>
                <%--                    <div class="mt-3">${qna.answer}</div>--%>
                <div class="card-body py-4" style="font-size: 16px; line-height: 1.8;">
                    내용은 여기있다.
                </div>
            </div>
            <%--            </c:if>--%>

            <!-- 버튼 -->
            <div class="card-footer d-flex justify-content-end gap-2 bg-white px-4 py-3">
                <a href="/qnaList" class="btn btn-secondary btn-sm">목록</a>
                <a href="/qnaEdit?id=${qna.id}" class="btn btn-outline-primary btn-sm">수정</a>
                <form action="/qnaDelete" method="post" onsubmit="return confirm('삭제하시겠습니까?')">
                    <input type="hidden" name="id" value="${qna.id}">
                    <button type="submit" class="btn btn-outline-danger btn-sm">삭제</button>
                </form>
            </div>
        </div>
    </div>
</div>


<!-- Bootstrap JS 번들 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>