<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
    .sidebar {
        width: 270px;
        height: 100%;
        background: #ffffff;
        border-radius: 0.5rem;
        border: 1px solid rgba(0, 0, 0, 0.125);
        box-shadow: 0 .125rem .25rem rgba(0, 0, 0, .075) !important;
    }

    .sidebar .nav-link {
        color: #495057;
        padding: 12px 20px;
        border-radius: 0.375rem;
        transition: background 0.2s;
    }

    .sidebar .nav-link:hover {
        background-color: #e9ecef;
        color: #343a40 !important;
        font-weight: 600;
    }

    /* ✅ 녹색 그라데이션으로 변경 */
    .sidebar .nav-link.active {
        background: linear-gradient(90deg,  #198754); /* 밝은 초록 → 어두운 초록 */
        color: #ffffff !important;
        font-weight: 600;
    }

    .sidebar .nav-pills .nav-item + .nav-item {
        border-top: 1px solid #e3e6f0;
        padding-top: 7px;
    }
</style>

<nav class="sidebar d-flex flex-column p-3">
    <h5 class="mb-3 text-black"
        style="text-align: center; padding-bottom: 50px; padding-top: 50px; font-size: 30px; font-weight: bold;">
        고객센터
    </h5>
    <ul class="nav nav-pills flex-column">
        <li class="nav-item mb-2">
            <a class="nav-link ${activeMenu eq 'notice' ? 'active' : ''}" href="/noticeList">공지사항</a>
        </li>
        <li class="nav-item mb-2">
            <a class="nav-link ${activeMenu eq 'qna' ? 'active' : ''}" href="/qnaList">질의응답(Q&A)</a>
        </li>
        <li class="nav-item mb-2">
            <a class="nav-link ${activeMenu eq 'org' ? 'active' : ''}" href="/orgChart">조직도</a>
        </li>
        <li class="nav-item mb-2">
            <a class="nav-link ${activeMenu eq 'praise' ? 'active' : ''}" href="/praise">직원 칭찬게시판</a>
        </li>
    </ul>
</nav>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>