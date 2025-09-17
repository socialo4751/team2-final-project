<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8"/>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Material Icons -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="/css/style.css">
    <title>조직도 검색</title>
</head>
<%@ include file="/WEB-INF/views/include/top.jsp" %>
<body>

<div class="content">
    <c:set var="activeMenu" value="org"/>
    <%@ include file="/WEB-INF/views/include/csSideBar.jsp" %>
    <div class="content-wrapper">
        <div class="page-header">
            공지사항
        </div>
        <div class="search-bar">
            <!-- 왼쪽: 총 게시글 수 -->
            <div class="fw-semibold" style="min-width: 120px; padding-left: 10px;">
                총 직원 <span class="text-success fw-bold">15</span>명
            </div>
                    <div class="ms-auto d-flex align-items-center gap-2">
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
                </div>
                <div class="row g-4">
                    <div class="col-md-6">
                        <div class="card p-3">
                            <div class="d-flex justify-content-between ">
                                <div class="card-content">
                                    <div class="badge bg-success text-white mb-2">직원 프로필</div>
                                    <h3>홍길동</h3>
                                    <p style="margin: 0px;"><strong>직책:</strong> 팀장</p>
                                    <p style="margin: 0px;"><strong>부서:</strong> 개발팀</p>
                                    <p style="margin: 0px;"><strong>이메일:</strong> hong@example.com</p>
                                    <p style="margin: 0px;"><strong>내선:</strong> 1234</p>
                                </div>
                                <div class="profile-box text-center" style="min-width: 130px;">
                                    <div class="profile-img mb-2">이미지 삽입 예정</div>
                                    <button class="btn btn-sm btn-success" style="width: 125px;">칭찬하기</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card p-3">
                            <div class="d-flex justify-content-between ">
                                <div class="card-content">
                                    <div class="badge bg-success text-white mb-2">직원 프로필</div>
                                    <h3>홍길동</h3>
                                    <p style="margin: 0px;"><strong>직책:</strong> 팀장</p>
                                    <p style="margin: 0px;"><strong>부서:</strong> 개발팀</p>
                                    <p style="margin: 0px;"><strong>이메일:</strong> hong@example.com</p>
                                    <p style="margin: 0px;"><strong>내선:</strong> 1234</p>
                                </div>
                                <div class="profile-box text-center" style="min-width: 130px;">
                                    <div class="face-img mb-2">이미지 삽입 예정</div>
                                    <button class="btn btn-sm btn-success" style="width: 125px;">칭찬하기</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
