<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>지도 기반 서비스 - 분석 리포트</title>
    <style>
        /* 기본 스타일 초기화 */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            height: 100%;
            overflow: hidden; /* 스크롤바 제거 */
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        ul {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        /* 전체 컨테이너 */
        .container {
            display: flex;
            height: 100vh; /* 화면 전체 높이 사용 */
        }

        /* 사이드바 */
        .sidebar {
            background-color: white;
            width: 380px; /* 너비 조정 */
            padding: 20px;
            box-sizing: border-box;
            border-right: 1px solid #e0e0e0;
            display: flex;
            flex-direction: column;
            flex-shrink: 0; /* 사이드바 너비 고정 */
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #333;
        }

        .sidebar-header h2 {
            margin: 0;
            font-size: 22px;
            color: #111;
        }

        .search-box {
            display: flex;
            margin-bottom: 20px;
        }

        .search-box input {
            flex-grow: 1;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px 0 0 5px;
            box-sizing: border-box;
            font-size: 14px;
        }

        .search-box button {
            background-color: #19a538; /* 초록색 */
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 0 5px 5px 0;
            cursor: pointer;
            font-size: 16px;
        }

        .options-section {
             flex-grow: 1; /* 남은 공간을 모두 차지 */
             overflow-y: auto; /* 내용이 많을 경우 스크롤 */
        }

        .location-options,
        .business-type-options {
            margin-bottom: 25px;
        }

        .location-options h3,
        .business-type-options h3 {
            color: #333;
            margin-top: 0;
            margin-bottom: 15px;
            font-size: 16px;
            font-weight: bold;
        }

        .location-options ul li {
            margin-bottom: 8px;
        }

        .location-options ul li a {
            display: block;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background-color: #f8f9fa;
            font-size: 14px;
            transition: all 0.2s ease-in-out;
        }
        
        .location-options ul li a:hover,
        .location-options ul li a.active { /* 활성화된 메뉴 스타일 */
            background-color: #19a538;
            color: white;
            border-color: #19a538;
        }

        .business-type-options ul {
            display: grid;
            grid-template-columns: repeat(3, 1fr); /* 3열 그리드 */
            gap: 8px;
        }

        .business-type-options ul li a {
            text-align: center;
            padding: 12px 5px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background-color: #f8f9fa;
            display: block;
            transition: all 0.2s ease-in-out;
        }
        
        .business-type-options ul li a:hover,
        .business-type-options ul li a.active {
            background-color: #19a538;
            color: white;
            border-color: #19a538;
        }

        .bottom-buttons {
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }

        .bottom-buttons button {
            border: none;
            padding: 14px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            width: 100%;
            box-sizing: border-box;
            margin-top: 10px;
        }

        .btn-submit {
            background-color: #19a538; /* 초록색 */
            color: white;
        }

        .btn-reset {
            background-color: #6c757d; /* 회색 */
            color: white;
        }

        /* 메인 콘텐츠 (지도 영역) */
        .main-content {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            position: relative;
        }

        /* 상단 메뉴 바 */
        .top-menu-bar {
            background-color: white;
            padding: 15px 30px;
            border-bottom: 1px solid #e0e0e0;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            flex-shrink: 0;
        }

        .top-menu {
            display: flex;
            align-items: center;
            gap: 25px; /* 메뉴 간격 */
        }

        .top-menu li a {
            color: #555;
            font-weight: bold;
            font-size: 16px;
            padding: 5px 0;
            transition: color 0.2s ease-in-out;
            position: relative;
        }

        .top-menu li a:hover,
        .top-menu li a.active {
            color: #19a538; /* 초록색 */
        }
        
        .top-menu li a:hover::after,
        .top-menu li a.active::after { /* 활성화 시 밑줄 효과 */
            content: '';
            position: absolute;
            left: 0;
            bottom: -16px;
            width: 100%;
            height: 3px;
            background-color: #19a538;
        }

        .map-area {
            flex-grow: 1;
            background-color: #e9ecef; /* 임시 지도 배경 */
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 24px;
            color: #adb5bd;
            font-weight: bold;
        }

        /* ---------- 모달 스타일 시작 ---------- */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
            display: none; /* 평소에는 숨김 */
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        .modal-content {
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            width: 90%;
            max-width: 550px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            display: flex;
            flex-direction: column;
            max-height: 80vh; /* 모달 최대 높이 */
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eee;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 20px;
            color: #333;
        }

        .close-button {
            background: none;
            border: none;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
            color: #888;
        }

        .modal-body {
            overflow-y: auto; /* 내용이 길어지면 스크롤 */
            padding-right: 15px; /* 스크롤바 공간 */
        }
        
        .report-section {
            margin-bottom: 25px;
        }

        .report-section h4 {
            font-size: 16px;
            color: #19a538;
            margin: 0 0 10px 0;
            border-left: 4px solid #19a538;
            padding-left: 8px;
        }

        .summary-list li {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            font-size: 14px;
            border-bottom: 1px dashed #eee;
        }
        .summary-list li .label {
            color: #666;
        }
        .summary-list li .value {
            font-weight: bold;
            color: #333;
        }

        .report-warning {
            background-color: #fff4f4;
            border: 1px solid #ffd0d0;
            padding: 15px;
            border-radius: 5px;
            font-size: 13px;
            color: #d8000c;
        }

        .sales-analysis .amount {
            font-size: 36px;
            font-weight: bold;
            color: #19a538;
            text-align: center;
            margin: 10px 0;
        }

        .sales-analysis .comparison {
            display: flex;
            justify-content: center;
            gap: 20px;
            text-align: center;
            margin-top: 20px;
        }
        .sales-analysis .comparison .item span {
            display: block;
            font-size: 13px;
            color: #777;
        }
        .sales-analysis .comparison .item .percent {
            font-size: 16px;
            font-weight: bold;
            color: #d9534f;
        }
         .sales-analysis .comparison .item .percent.positive {
            color: #5cb85c;
        }

        .chart-area {
            display: flex;
            justify-content: space-around;
            align-items: flex-end;
            height: 150px;
            padding: 20px 10px;
            border-top: 1px solid #eee;
            margin-top: 20px;
        }
        .bar-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 20%;
        }
        .bar {
            width: 30px;
            background-color: #ccc;
            border-radius: 3px 3px 0 0;
        }
        .bar.main {
            background-color: #19a538;
        }
        .bar-label {
            margin-top: 8px;
            font-size: 12px;
            color: #555;
        }


        .modal-footer {
            padding-top: 20px;
            margin-top: auto; /* 푸터를 항상 아래에 고정 */
            border-top: 1px solid #eee;
            display: flex;
            gap: 10px;
        }
        
        .modal-footer button {
            flex-grow: 1;
            padding: 12px;
            border-radius: 5px;
            border: none;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-print {
            background-color: #f0f0f0;
            color: #333;
            border: 1px solid #ccc;
        }
        
        .btn-save {
            background-color: #19a538;
            color: white;
        }
        /* ---------- 모달 스타일 끝 ---------- */

    </style>
</head>
<body>
    <div class="container">
        <aside class="sidebar">
            <div class="sidebar-header">
                <h2>간단분석</h2>
            </div>
            
            <div class="search-box">
                <input type="text" placeholder="주소, 건물명 또는 위치 검색">
                <button>🔍</button>
            </div>
            
            <div class="options-section">
                <div class="location-options">
                    <h3>위치선택</h3>
                    <ul>
                        <li><a href="#" class="active">대전광역시 전체</a></li>
                        <li><a href="#">서구</a></li>
                        <li><a href="#">유성구</a></li>
                        <li><a href="#">중구</a></li>
                        <li><a href="#">동구</a></li>
                        <li><a href="#">대덕구</a></li>
                    </ul>
                </div>

                <div class="business-type-options">
                    <h3>업종선택</h3>
                    <ul>
                        <li><a href="#" class="active">음식</a></li>
                        <li><a href="#">소매</a></li>
                        <li><a href="#">생활서비스</a></li>
                        <li><a href="#">숙박</a></li>
                        <li><a href="#">교육</a></li>
                        <li><a href="#">의료</a></li>
                        <li><a href="#">금융</a></li>
                        <li><a href="#">부동산</a></li>
                        <li><a href="#">운송</a></li>
                        <li><a href="#">제조</a></li>
                        <li><a href="#">정보통신</a></li>
                        <li><a href="#">문화/여가</a></li>
                    </ul>
                </div>
            </div>

            <div class="bottom-buttons">
                <button class="btn-submit" id="analyzeButton">분석 하기</button>
                <button class="btn-reset">초기화</button>
            </div>
        </aside>

        <main class="main-content">
            <nav class="top-menu-bar">
                <ul class="top-menu">
                    <li><a href="#" class="active">상권분석</a></li>
                    <li><a href="#">장소</a></li>
                    <li><a href="#">업종</a></li>
                </ul>
            </nav>
            <div class="map-area">
                <span>지도 영역 (Map Area)</span>
            </div>
        </main>
    </div>

    <div class="modal-overlay" id="reportModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>간단분석 리포트</h3>
                <button class="close-button" id="closeModalButton">&times;</button>
            </div>
            <div class="modal-body">
                <div class="report-section">
                    <h4>✔️ 간단분석 정보요약</h4>
                    <ul class="summary-list">
                        <li>
                            <span class="label">분석 상권</span>
                            <span class="value">대전광역시 서구 둔산동</span>
                        </li>
                        <li>
                            <span class="label">선택 업종</span>
                            <span class="value">한식/백반/한정식</span>
                        </li>
                        <li>
                            <span class="label">목표 고객</span>
                            <span class="value">30대 직장인</span>
                        </li>
                    </ul>
                </div>
                
                <div class="report-section">
                     <div class="report-warning">
                        <strong>주의!</strong> 선택하신 지역의 데이터는 표본이 적어 실제와 차이가 있을 수 있으니 참고용으로만 활용해 주세요.
                    </div>
                </div>

                <div class="report-section sales-analysis">
                    <h4>📈 매출분석</h4>
                    <div class="amount">566 만원</div>
                    <div class="chart-area">
                        <div class="bar-item">
                            <div class="bar" style="height: 60%;"></div>
                            <span class="bar-label">선택업종</span>
                        </div>
                        <div class="bar-item">
                            <div class="bar main" style="height: 100%;"></div>
                            <span class="bar-label">선택상권</span>
                        </div>
                        <div class="bar-item">
                            <div class="bar" style="height: 75%;"></div>
                            <span class="bar-label">인접상권</span>
                        </div>
                    </div>
                    <div class="comparison">
                        <div class="item">
                            <span>전월 대비</span>
                            <span class="percent positive">+ 9.7%</span>
                        </div>
                         <div class="item">
                            <span>전년 대비</span>
                            <span class="percent positive">+ 13.8%</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn-print">출력하기</button>
                <button class="btn-save">마이페이지 저장</button>
            </div>
        </div>
    </div>
    <script>
        // ========== 모달 스크립트 시작 ==========
        const analyzeButton = document.getElementById('analyzeButton');
        const reportModal = document.getElementById('reportModal');
        const closeModalButton = document.getElementById('closeModalButton');

        // '분석 하기' 버튼 클릭 시 모달 열기
        analyzeButton.addEventListener('click', () => {
            reportModal.style.display = 'flex';
        });

        // 'X' 버튼 클릭 시 모달 닫기
        closeModalButton.addEventListener('click', () => {
            reportModal.style.display = 'none';
        });

        // 모달 바깥 영역 클릭 시 모달 닫기
        reportModal.addEventListener('click', (event) => {
            if (event.target === reportModal) {
                reportModal.style.display = 'none';
            }
        });
        // ========== 모달 스크립트 끝 ==========
    </script>
</body>
</html>