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
        <div> <!-- 카드 컨테이너 -->
            <div class="card-header bg-white border-bottom"
                 style="padding: 50px; background: linear-gradient(90deg, #198754); border-radius: 5px; margin-bottom: 15px;">
                <h4 class="m-0 text-white" style="font-size: 40px; font-weight: bolder;">질의응답(Q&A) 작성</h4><h5
                    class="m-0 text-white" style="padding-top: 40px;">
                ※ 운영취지에 위반되는 게시물은 관리자에 의해 삭제될 수 있다는 점 유의하여 주십시오.<br><br>
                ※ 많은 분들이 문의하신 질문은 FAQ에 등록하였으니 많은 이용 부탁드립니다.<br><br>
                ※ 보다 정확한 답변을 원하실 경우 첨부파일을 등록해주세요.
            </h5>
            </div>
            <div class="card-body">

                <!-- 필터 영역 -->
                <div class="filter-bar mb-3 d-flex flex-wrap align-items-center gap-2">
                    <select class="form-select form-select-sm" style="width: 150px;">
                        <option value="">전체</option>
                        <option value="general">일반문의</option>
                        <option value="tech">기술문의</option>
                        <option value="account">계정문의</option>
                        <option value="etc">기타</option>
                    </select>
                    <div class="d-flex align-items-center gap-2 flex-grow-1" style="min-width: 0;">
                        <div style="flex: 1 1 auto; min-width: 0;">
                            <input type="text" class="form-control form-control-sm" style="height: 38px; width: 100%;" placeholder="제목을 입력해주세요.">
                        </div>
                    </div>
                </div>
                <textarea id="editor" name="content" placeholder="내용을 입력해주세요."></textarea>
                <div class="mb-3">
                    <label for="fileInput" class="form-label fw-semibold">첨부파일</label>
                    <div class="d-flex align-items-center gap-2">
                        <input class="form-control" type="file" id="fileInput" name="attachment" style="width: 50%;">
                        <div class="ms-auto d-flex gap-2">
                            <button class="btn btn-secondary btn-sm" style="height: 38px; width: 80px;">취소</button>
                            <button class="btn btn-success btn-sm" style="height: 38px; width: 80px;">저장</button>
                        </div>
                    </div>
                    <div class="form-text">파일은 최대 1개까지 업로드 가능합니다. (예: 이미지, PDF 등)</div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ✅ 2. Bootstrap, Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<!-- ✅ CKEditor 5 CDN -->
<script src="https://cdn.ckeditor.com/ckeditor5/31.1.0/classic/ckeditor.js"></script>

<script>
    ClassicEditor
        .create(document.querySelector('#editor'))
        .catch(error => {
            console.error(error);
        });
</script>
</body>
</html>