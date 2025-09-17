<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- <%@ include file="/WEB-INF/views/include/topBar.jsp" %> --%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <title>회원 정보 수정</title>
    <style>
        /* 기본 스타일링 */
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background-color: #f4f7f6; /* 일관성을 위해 배경색 변경 */
            color: #333;
            margin: 0;
            display: flex; /* body를 flex container로 만들어 전체 레이아웃을 잡음 */
            flex-direction: column;
            min-height: 100vh; /* 최소 높이를 뷰포트 높이로 설정 */
        }

        /* ------------------------------------------- */
        /* 마이페이지 레이아웃을 위한 최상위 컨테이너 */
        .mypage-wrapper {
            display: flex; /* 사이드바와 메인 콘텐츠를 가로로 배치 */
            width: 100%; /* 전체 너비 사용 */
            max-width: 1200px; /* 전체 마이페이지 레이아웃의 최대 너비 */
            margin: 20px auto; /* 중앙 정렬 */
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            overflow: hidden; /* 자식 요소의 둥근 모서리를 위해 */
            flex-grow: 1; /* body 내에서 남은 공간을 차지하도록 */
        }
        /* ------------------------------------------- */

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background-color: #2c3e50; /* Darker sidebar for contrast */
            color: #ecf0f1;
            padding: 30px 0;
            box-shadow: 2px 0 8px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            align-items: center;
            flex-shrink: 0; /* 사이드바 크기가 줄어들지 않도록 */
        }
        .sidebar h2 {
            color: #ecf0f1;
            margin-bottom: 30px;
            font-size: 1.8em;
            text-align: center;
        }
        .sidebar-menu {
            width: 100%;
        }
        .sidebar-menu a {
            width: 100%;
            padding: 15px 25px;
            text-align: left;
            background-color: transparent;
            border: none;
            color: #ecf0f1;
            font-size: 1.1em;
            cursor: pointer;
            transition: background-color 0.3s ease, color 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            box-sizing: border-box;
        }
        .sidebar-menu a:hover,
        .sidebar-menu a.active {
            background-color: #34495e; /* Slightly lighter on hover/active */
            color: #ffeaa7; /* Accent color for active state */
        }
        .sidebar-menu a i {
            font-size: 1.2em;
        }

        /* main 태그에 적용될 메인 콘텐츠 스타일 */
        main.main-content {
            flex-grow: 1; /* 사이드바가 차지하고 남은 공간을 모두 차지 */
            padding: 40px; /* 메인 콘텐츠 내부 패딩 */
        }
        
        /* 기존 .container 스타일을 .main-content 내부로 이동 또는 조정 */
        /* .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border: 1px solid #ddd;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        } */
        .mypage-header {
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 1px solid #eee; /* 하단 경계선 추가 */
            padding-bottom: 20px; /* 경계선과의 간격 */
        }
        .mypage-header h2 {
            font-size: 2.5em; /* 크기 조정 */
            margin-bottom: 15px;
            color: #2c3e50; /* 색상 조정 */
        }
        .mypage-header p {
            font-size: 1.1em; /* 크기 조정 */
            color: #7f8c8d; /* 색상 조정 */
        }
        /* 정보 수정 폼 섹션 스타일 */
        .edit-form-section {
            margin-bottom: 30px;
            border: 1px solid #e0e0e0; /* 테두리 색상 조정 */
            padding: 25px; /* 패딩 조정 */
            border-radius: 8px; /* 둥근 모서리 조정 */
            background-color: #fcfcfc; /* 배경색 조정 */
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03); /* 그림자 추가 */
        }
        .edit-form-section h3 {
            font-size: 1.8em; /* 크기 조정 */
            color: #34495e; /* 색상 조정 */
            margin-bottom: 25px; /* 마진 조정 */
            border-bottom: 2px solid #3498db; /* 강조 색상으로 변경 */
            padding-bottom: 10px;
            display: inline-block; /* 텍스트 너비만큼만 선이 보이도록 */
        }
        .form-item {
            display: flex;
            margin-bottom: 15px;
            align-items: center;
        }
        .form-item label {
            flex: 0 0 150px; /* 라벨 너비 약간 증가 */
            font-weight: bold;
            color: #555; /* 색상 조정 */
        }
        .form-item input[type="text"],
        .form-item input[type="email"] {
            flex-grow: 1;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px; /* 둥근 모서리 조정 */
            font-size: 1em; /* 크기 조정 */
            color: #444; /* 색상 조정 */
        }
        .form-item input[readonly] {
            background-color: #eff2f5; /* 읽기 전용 필드 배경색 조정 */
            cursor: not-allowed;
        }
        .action-buttons {
            text-align: center;
            margin-top: 40px;
        }
        .action-buttons button {
            padding: 12px 30px;
            border: none;
            font-size: 1.05em; /* 크기 약간 증가 */
            cursor: pointer;
            margin: 0 10px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .action-buttons .btn-submit {
            background-color: #28a745;
            color: white;
        }
        .action-buttons .btn-submit:hover {
            background-color: #218838;
        }
        .action-buttons .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .action-buttons .btn-cancel:hover {
            background-color: #5a6268;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .mypage-wrapper {
                flex-direction: column; /* 작은 화면에서는 수직으로 쌓이도록 */
                margin: 0; /* 마진 없애고 전체 너비 사용 */
                border-radius: 0; /* 둥근 모서리 없애기 */
                box-shadow: none; /* 그림자 없애기 */
            }
            .sidebar {
                width: 100%; /* 사이드바가 전체 너비 차지 */
                padding: 20px 0;
            }
            .sidebar-menu {
                display: flex; /* 메뉴 항목을 가로로 정렬 */
                flex-wrap: wrap; /* 필요한 경우 줄바꿈 */
                justify-content: center; /* 가운데 정렬 */
                gap: 5px; /* 메뉴 항목 간 간격 */
            }
            .sidebar-menu a {
                padding: 10px 15px; /* 패딩 줄임 */
                font-size: 1em;
                justify-content: center; /* 아이콘과 텍스트 중앙 정렬 */
                width: auto; /* 너비 자동 조정 */
            }
            main.main-content {
                padding: 20px; /* 메인 콘텐츠 패딩 줄임 */
            }
            .mypage-header h2 {
                font-size: 2em;
            }
            .edit-form-section {
                padding: 15px;
            }
            .edit-form-section h3 {
                font-size: 1.5em;
                margin-bottom: 20px;
            }
            .form-item {
                flex-direction: column; /* 작은 화면에서 라벨과 입력 필드 세로로 쌓이도록 */
                align-items: flex-start;
            }
            .form-item label {
                margin-bottom: 5px;
                flex: none; /* 라벨 너비 고정 해제 */
            }
            .form-item input[type="text"],
            .form-item input[type="email"] {
                width: 100%;
            }
            .action-buttons button {
                padding: 10px 20px;
                font-size: 0.95em;
                margin: 0 5px;
            }
        }
    </style>
</head>
<body>
    <%-- topBar.jsp는 body 태그 바로 아래에 포함되어야 합니다. --%>
    <%@ include file="/WEB-INF/views/include/topBar.jsp" %>

    <div class="mypage-wrapper">
        <aside class="sidebar">
            <h2>마이페이지</h2>
            <nav class="sidebar-menu">
                <a href="/editProfile" class="active"><i class="fas fa-user-circle"></i> 회원정보 관리</a>
	            <a href="/myAnalysis"><i class="fas fa-chart-line"></i> 상권분석 내역 조회</a>
	            <a href="/myInterior"><i class="fas fa-hammer"></i> 셀프인테리어</a>
	            <a href="/myActivity"><i class="fas fa-hammer"></i> 활동 기록</a>
	            <a href="/myFavZone"><i class="fas fa-map-marked-alt"></i> 내 관심구역 리스트</a>
	            <a href="/myFavStore"><i class="fas fa-store"></i> 내 관심가게 리스트</a>
	            <a href="/myQna"><i class="fas fa-question-circle"></i> 내 Q&A 내역</a>
	            <a href="/deleteAcc"><i class="fas fa-user-minus"></i> 회원 탈퇴</a>
            </nav>
        </aside>
        <main class="main-content">
            <div class="mypage-header">
                <h2>마이페이지 - 정보 수정</h2>
                <p>회원님의 정보를 수정하고 저장하세요. 💾</p>
            </div>

            <form action="${pageContext.request.contextPath}/mypage/update" method="post">
                <div class="edit-form-section">
                    <h3>기본 정보 수정</h3>
                    <div class="form-item">
                        <label for="name">이름</label>
                        <input type="text" id="name" name="name" value="${user.name}" required>
                    </div>
                    <div class="form-item">
                        <label for="dateOfBirth">생년월일</label>
                        <input type="text" id="dateOfBirth" name="dateOfBirth" value="${user.dateOfBirth}" readonly>
                    </div>
                    <div class="form-item">
                        <label for="userId">아이디</label>
                        <input type="text" id="userId" name="userId" value="${user.userId}" readonly>
                    </div>
                    <div class="form-item">
                        <label for="phoneNumber">휴대전화 번호</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" value="${user.phoneNumber}" required>
                    </div>
                    <div class="form-item">
                        <label for="email">이메일</label>
                        <input type="email" id="email" name="email" value="${user.email}" required>
                    </div>
                </div>

                <div class="edit-form-section">
                    <h3>추가 정보 수정</h3>
                    <div class="form-item">
                        <label for="favoriteRegion">관심 지역</label>
                        <input type="text" id="favoriteRegion" name="favoriteRegion" value="${user.favoriteRegion}">
                    </div>
                    <div class="form-item">
                        <label for="favoriteIndustry">관심 업종</label>
                        <input type="text" id="favoriteIndustry" name="favoriteIndustry" value="${user.favoriteIndustry}">
                    </div>
                </div>

                <div class="action-buttons">
                    <button type="submit" class="btn-submit">저장</button>
                    <button type="button" class="btn-cancel" onclick="history.back()">취소</button>
                </div>
            </form>
        </main>
    </div>

</body>
</html>