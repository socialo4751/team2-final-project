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
    <c:set var="activeMenu" value="praise"/>
    <%@ include file="/WEB-INF/views/include/csSideBar.jsp" %>
    <div class="content-wrapper">
        <div class="page-header">
            공지사항
        </div>
        <div class="card-body">
            <!-- 필터 영역 -->
            <div class="filter-bar mb-3" style="margin-top: -25px">
                <div class="d-flex flex-wrap align-items-center gap-2 mb-2">
                    <!-- 직원명 입력창: flex-grow-1로 확장 -->
                    <div class="flex-grow-1" style="min-width: 0;">
                        <input type="text" class="form-control form-control-sm" placeholder="직원명을 입력해주세요."
                               style="height: 38px; width: 100%;">
                    </div>
                    <!-- 저장 버튼 -->
                    <button class="btn btn-success btn-sm" style="height: 38px; width: 80px;">저장</button>
                </div>
                <!-- 칭찬 내용 textarea는 줄바꿈해서 아래에 표시 -->
                <textarea class="form-control" style="height: 200px; resize: none;"
                          placeholder="내용을 입력해주세요."></textarea>
            </div>
            <!-- Q&A 테이블 -->
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                    <tr style="text-align: center;">
                        <th>번호</th>
                        <th>직원명</th>
                        <th>제목</th>
                        <th>작성자</th>
                        <th>작성일</th>
                    </tr>
                    </thead>
                    <tbody style="text-align: center;">
                    <tr>
                        <td>1</td>
                        <td>홍길동 팀장</td>
                        <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                           class="text-decoration-none text-black">직원분이
                            아주 친절하십니다!</a></td>
                        <td>이**</td>
                        <td>2025.07.15</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>[이벤트]</td>
                        <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                           class="text-decoration-none text-black">
                            여름맞이 이벤트
                        </a></td>
                        <td>관리자</td>
                        <td>2025.07.15</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>[기술문의]</td>
                        <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                           class="text-decoration-none text-black">이용방법을
                            알려주시면 감사합니다</a></td>

                        <td>박**</td>
                        <td>2025.07.14</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td>[기술문의]</td>
                        <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                           class="text-decoration-none text-black">상권분석
                            리포트 결과물이 이상합니다</a></td>
                        <td>최**</td>
                        <td>2025.07.13</td>
                    </tr>
                    <tr>
                        <td>5</td>
                        <td>[일반문의]</td>
                        <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                           class="text-decoration-none text-black">회원탈퇴는
                            어떻게 하나요?</a></td>
                        <td>이**</td>
                        <td>2025.07.12</td>
                    </tr>
                    </tbody>
                </table>
            </div>

            <!-- 페이징 및 작성 버튼 -->
            <div class="position-relative mt-4">
                <!-- 페이지 번호 -->
                <nav class="d-flex justify-content-center">
                    <ul class="pagination pagination-sm mb-0">
                        <li class="page-item active"><span class="page-link">1</span></li>
                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                        <li class="page-item"><a class="page-link" href="#">다음</a></li>
                        <li class="page-item"><a class="page-link" href="#">맨뒤</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<!-- Bootstrap JS 번들 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>