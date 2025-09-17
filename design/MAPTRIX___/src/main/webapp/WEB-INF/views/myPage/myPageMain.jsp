<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <%@ include file="/WEB-INF/views/include/topBar.jsp" %>
    <title>마이페이지 - 사용자 정보</title>
    <style>
        body {
            font-family: 'Malgun Gothic', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f7f6;
            color: #333;
        }
        .container {
            display: flex;
            max-width: 1200px;
            margin: 20px auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            overflow: hidden;
        }
        .sidebar {
            width: 250px;
            background-color: #2c3e50; /* Darker sidebar for contrast */
            color: #ecf0f1;
            padding: 30px 0;
            box-shadow: 2px 0 8px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            align-items: center;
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
        /* <a> 태그를 버튼처럼 보이게 하는 스타일 */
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
            display: flex; /* Flexbox로 아이콘과 텍스트 정렬 */
            align-items: center;
            gap: 10px;
            text-decoration: none; /* 밑줄 제거 */
            box-sizing: border-box; /* 패딩 포함 너비 계산 */
        }
        .sidebar-menu a:hover,
        .sidebar-menu a.active {
            background-color: #34495e; /* Slightly lighter on hover/active */
            color: #ffeaa7; /* Accent color for active state */
        }
        .sidebar-menu a i { /* 폰트 어썸 아이콘 스타일 */
            font-size: 1.2em;
        }

        main {
            flex-grow: 1;
            padding: 40px;
        }
        .mypage-header {
            text-align: center;
            margin-bottom: 40px;
            border-bottom: 1px solid #eee;
            padding-bottom: 20px;
        }
        .mypage-header h2 {
            font-size: 2.5em;
            color: #2c3e50;
            margin-bottom: 10px;
        }
        .mypage-header p {
            font-size: 1.1em;
            color: #7f8c8d;
        }
        .user-info-section {
            background-color: #fcfcfc;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.03);
        }
        .user-info-section h3 {
            font-size: 1.8em;
            color: #34495e;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid #3498db; /* Accent color */
            display: inline-block;
        }
        .info-item {
            display: flex;
            align-items: center;
            margin-bottom: 18px;
            font-size: 1.1em;
        }
        .info-item label {
            font-weight: bold;
            color: #555;
            width: 150px;
            min-width: 150px;
            margin-right: 20px;
        }
        .info-item span {
            color: #444;
            flex-grow: 1;
        }
        .action-buttons {
            text-align: right;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        .action-buttons button {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            font-size: 1.1em;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
            margin-left: 15px;
        }
        .btn-edit {
            background-color: #3498db;
            color: white;
        }
        .btn-edit:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }
        /* 참고: 회원 탈퇴 버튼은 이 페이지에 직접 사용되지 않아 삭제되었음을 가정함 */
        /* .btn-withdraw { ... } */
        .btn-secondary {
            background-color: #95a5a6;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #7f8c8d;
            transform: translateY(-2px);
        }

        /* FontAwesome for icons */
        @import url('https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css');
    </style>
</head>
<body>

<div class="container">
    	<aside class="sidebar">
            <h2>마이페이지</h2>
            <nav class="sidebar-menu">
                <%-- JSTL c:url을 사용하여 컨텍스트 패스 문제를 해결하고, 실제 컨트롤러 매핑 경로에 맞게 URL을 수정해주세요. --%>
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

    <main>
        <div class="mypage-header">
            <h2>회원님의 소중한 정보를 관리하세요. 🛠️</h2>
        </div>

        <div class="user-info-section">
            <h3>기본 정보</h3>
            <div class="info-item">
                <label>이름</label>
                <span>김철수</span>
            </div>
            <div class="info-item">
                <label>생년월일</label>
                <span>1990년 01월 01일</span>
            </div>
            <div class="info-item">
                <label>아이디</label>
                <span>jgy0728</span>
            </div>
            <div class="info-item">
                <label>휴대전화 번호</label>
                <span>010-1234-5678</span>
            </div>
            <div class="info-item">
                <label>이메일</label>
                <span>jgy0726@gmail.com</span>
            </div>
        </div>

        <div class="user-info-section">
            <h3>추가 정보</h3>
            <div class="info-item">
                <label>관심 지역</label>
                <span>대전광역시 유성구 궁동</span>
            </div>
            <div class="info-item">
                <label>관심 업종</label>
                <span>I. 숙박 및 음식점업 - 한식</span>
            </div>
        </div>

        <div class="action-buttons">
            <button type="button" class="btn-edit">정보 수정</button>
        </div>
    </main>
</div>

</body>
</html>