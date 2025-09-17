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
    <!-- 사용자 정의 스타일 -->
</head>
<%@ include file="/WEB-INF/views/include/top.jsp" %> <!-- 상단바 포함 -->
<body>

<!-- 메인 콘텐츠 -->
<div class="content">
    <!-- 사이드바 -->
    <c:set var="activeMenu" value="qna"/>
    <%@ include file="/WEB-INF/views/include/csSideBar.jsp" %>
    <div class="content-wrapper">
        <div class="page-header">
            질의응답(QNA)
        </div>
        <div class="search-bar">
            <!-- 필터 영역 -->
            <div class="fw-semibold" style="min-width: 120px; padding-left: 10px;">
                총 게시글 <span class="text-success fw-bold">15</span>건
            </div>
            <!-- 오른쪽: 카테고리 + 검색창 -->
            <div class="search-tools">
                <select class="form-select form-select-sm" style="width: 150px;">
                    <option value="">전체</option>
                    <option value="general">일반</option>
                    <option value="tech">이벤트</option>
                    <option value="account">공지</option>
                </select>
                <div class="position-relative flex-grow-1" style="min-width: 0;">
                    <input type="text" class="form-control form-control-sm pe-5" placeholder="검색어를 입력해 주세요">
                    <span class="material-icons position-absolute top-50 end-0 translate-middle-y me-2"
                          style="color: #666; cursor: pointer;">
      search
    </span>
                </div>
            </div>
        </div>


        <!-- Q&A 테이블 -->
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                <tr style="text-align: center;">
                    <th>번호</th>
                    <th>카테고리</th>
                    <th>제목</th>
                    <th>문의상태</th>
                    <th>작성자</th>
                    <th>작성일</th>
                </tr>
                </thead>
                <tbody style="text-align: center;">
                <tr>
                    <td>1</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="/qnaDetail"
                                                                       class="text-decoration-none text-black">사업자정보
                        등록을 잘못한거같습니다.</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>이**</td>
                    <td>2025.07.15</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">상권분석
                        리포트 관련</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span>
                    </td>
                    <td>김**</td>
                    <td>2025.07.15</td>
                </tr>
                <tr>
                    <td>3</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">이용방법을
                        알려주시면 감사합니다</a></td>
                    <td><span class="badge-status badge-pending  style=" style="font-weight: 700;">답변대기</span>
                    </td>
                    <td>박**</td>
                    <td>2025.07.14</td>
                </tr>
                <tr>
                    <td>4</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">상권분석
                        리포트 결과물이 이상합니다</a></td>
                    <td><span class="badge-status badge-complete  style=" style="font-weight: 700;">답변완료</span>
                    </td>
                    <td>최**</td>
                    <td>2025.07.13</td>
                </tr>
                <tr>
                    <td>5</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">회원탈퇴는
                        어떻게 하나요?</a></td>
                    <td><span class="badge-status badge-complete " style="font-weight: 700;">답변완료</span></td>
                    <td>이**</td>
                    <td>2025.07.12</td>
                </tr>
                <tr>
                    <td>6</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">비밀번호
                        변경이 안됩니다</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>박**</td>
                    <td>2025.07.11</td>
                </tr>
                <tr>
                    <td>7</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">로그인
                        오류 해결 방법 문의</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span></td>
                    <td>정**</td>
                    <td>2025.07.10</td>
                </tr>
                <tr>
                    <td>8</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">회원정보
                        수정이 안 돼요</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>한**</td>
                    <td>2025.07.09</td>
                </tr>
                <tr>
                    <td>9</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">아이디
                        찾기 문의</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span></td>
                    <td>신**</td>
                    <td>2025.07.08</td>
                </tr>
                <tr>
                    <td>10</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">이메일
                        인증이 오지 않아요</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>윤**</td>
                    <td>2025.07.07</td>
                </tr>
                <tr>
                    <td>11</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">쿠폰
                        사용 방법 문의</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span></td>
                    <td>강**</td>
                    <td>2025.07.06</td>
                </tr>
                <tr>
                    <td>12</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">배송조회가
                        안 돼요</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>조**</td>
                    <td>2025.07.05</td>
                </tr>
                <tr>
                    <td>13</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">주문
                        취소 방법 문의</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span></td>
                    <td>남**</td>
                    <td>2025.07.04</td>
                </tr>
                <tr>
                    <td>14</td>
                    <td>[일반문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">상품
                        교환 문의</a></td>
                    <td><span class="badge-status badge-pending" style="font-weight: 700;">답변대기</span></td>
                    <td>백**</td>
                    <td>2025.07.03</td>
                </tr>
                <tr>
                    <td>15</td>
                    <td>[기술문의]</td>
                    <td style="text-align: left; font-weight: 500;"><a href="#"
                                                                       class="text-decoration-none text-black">탈퇴사유
                        입력 방법 문의</a></td>
                    <td><span class="badge-status badge-complete" style="font-weight: 700;">답변완료</span></td>
                    <td>황**</td>
                    <td>2025.07.02</td>
                </tr>
                </tbody>
            </table>
        </div>

        <!-- ✅ 페이징: 별도 div로 빼서 중앙 정렬 -->
        <div class="d-flex justify-content-center mt-4">
            <nav>
                <ul class="pagination pagination-sm mb-0">
                    <li class="page-item active"><span class="page-link">1</span></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item"><a class="page-link" href="#">다음</a></li>
                    <li class="page-item"><a class="page-link" href="#">맨뒤</a></li>
                </ul>
            </nav>
        </div>

        <!-- ✅ 작성하기 버튼은 오른쪽 아래에 고정 -->
        <div class="d-flex justify-content-end mt-2">
            <a href="/qnaInsert" class="btn btn-success btn-sm">작성하기</a>
        </div>
    </div>

</div>
</div>
</div>


<!-- Bootstrap JS 번들 -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>