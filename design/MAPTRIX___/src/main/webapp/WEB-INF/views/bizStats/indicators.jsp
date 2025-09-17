<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상권 지표 모아보기 - 차트 연동</title>
    <style>
        /* 기본 스타일 초기화 */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            background-color: #f8f9fa;
        }
        * { box-sizing: border-box; }

        /* 페이지 컨테이너 */
        .page-container {
            width: 100%;
            max-width: 1300px;
            margin: 0 auto;
            padding: 30px;
        }

        /* 페이지 헤더 */
        .page-header { margin-bottom: 20px; }
        .page-header h1 { font-size: 28px; margin: 0 0 10px 0; }
        .breadcrumb { font-size: 14px; color: #888; margin-bottom: 20px; }
        .breadcrumb a { color: #888; text-decoration: none; }
        .breadcrumb a:hover { text-decoration: underline; }

        /* 상단 패널 (필터 영역) */
        .top-panel {
            background-color: white; border: 1px solid #e0e0e0;
            border-radius: 8px; padding: 20px; margin-bottom: 25px;
        }
        .filter-group { display: flex; align-items: center; gap: 20px; }
        .filter-group .title { font-weight: bold; font-size: 16px; color: #333; flex-shrink: 0; }
        .filter-group select, .filter-group input {
            border: 1px solid #ccc; border-radius: 5px; padding: 8px 12px; font-size: 14px;
        }
        .filter-group .buttons { margin-left: auto; display: flex; gap: 10px; }
        .filter-group button {
            border: none; padding: 8px 20px; font-size: 14px;
            font-weight: bold; border-radius: 5px; cursor: pointer;
        }
        .btn-primary { background-color: #19a538; color: white; }
        .btn-reset { background-color: #f8f9fa; color: #333; border: 1px solid #ccc; }

        /* 메인 컨텐츠 영역 */
        .content-wrapper { display: flex; gap: 25px; }
        
        /* 좌측 사이드바 메뉴 */
        .sidebar-menu {
            flex: 1; min-width: 250px; background-color: white;
            border: 1px solid #e0e0e0; border-radius: 8px; padding: 20px;
        }
        .sidebar-menu h2 {
            font-size: 18px; padding-bottom: 15px; margin: 0 0 15px 0;
            border-bottom: 2px solid #333;
        }
        .model-list { list-style: none; padding: 0; margin: 0; }
        .model-list li button {
            width: 100%; text-align: left; background: none; border: none;
            padding: 12px 15px; font-size: 15px; border-radius: 6px;
            cursor: pointer; transition: all 0.2s ease-in-out;
        }
        .model-list li button:hover { background-color: #f0f0f0; }
        .model-list li button.active { background-color: #19a538; color: white; font-weight: bold; }

        /* 우측 메인 컨텐츠 */
        .main-content {
            flex: 3; background-color: white; border: 1px solid #e0e0e0;
            border-radius: 8px; padding: 25px;
        }
        .analysis-table-container { display: none; }
        .analysis-table-container.active { display: block; }
        .analysis-table-container h3 { margin-top: 0; font-size: 20px; color: #19a538; }
        
        .indicator-table { width: 100%; border-collapse: collapse; font-size: 14px; margin-top: 20px; }
        .indicator-table th, .indicator-table td {
            padding: 12px 15px; text-align: left; border-bottom: 1px solid #eee;
        }
        .indicator-table thead th {
            background-color: #f8f9fa; border-top: 2px solid #ddd;
            border-bottom: 2px solid #ddd; font-weight: bold;
        }
        .indicator-table td:first-child { font-weight: bold; }
        .indicator-table .variable-name { color: #007bff; text-decoration: underline; cursor: pointer; } /* 변수명 스타일 */
        .indicator-table .variable-name:hover { color: #0056b3; }
        .indicator-table tbody tr:hover { background-color: #f8f9fa; }

        /* 하단 액션 버튼 */
        .page-actions { display: flex; justify-content: flex-end; margin-top: 25px; gap: 10px; }
        .page-actions button {
            border: 1px solid #ccc; background-color: #fff; padding: 10px 25px;
            font-size: 15px; font-weight: bold; border-radius: 5px; cursor: pointer;
        }
        .page-actions .btn-primary { border-color: #19a538; }

        /* --- 모달 스타일 시작 --- */
        .modal-overlay {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.6); display: none; /* 평소엔 숨김 */
            justify-content: center; align-items: center; z-index: 1000;
        }
        .modal-content {
            background: white; padding: 20px; border-radius: 8px;
            width: 90%; max-width: 700px; box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        .modal-header {
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 20px;
        }
        .modal-header h3 { margin: 0; font-size: 18px; color: #333; }
        .close-button {
            background: none; border: none; font-size: 28px;
            font-weight: bold; cursor: pointer; color: #aaa;
        }
        .chart-container { display: flex; align-items: flex-end; justify-content: space-around; height: 300px; border-left: 2px solid #ccc; border-bottom: 2px solid #ccc; padding: 10px; }
        .chart-bar { width: 50px; background-color: #19a538; transition: height 0.3s ease-out; }
        /* --- 모달 스타일 끝 --- */

    </style>
</head>
<body>

    <div class="page-container">
        <header class="page-header">
            <div class="breadcrumb"><a href="#">홈</a> &gt; <a href="#">지표 활용</a> &gt; <strong>지표 모아보기</strong></div>
            <h1>상권 지표 모아보기</h1>
        </header>

        <div class="top-panel">
             <div class="filter-group">
                <div class="title">지표체계</div>
                <select><option>상권분석 지표체계</option></select>
                <div class="buttons"><button class="btn-primary">조회</button><button class="btn-reset">초기화</button></div>
            </div>
        </div>

        <div class="content-wrapper">
            <aside class="sidebar-menu">
                <h2>분석 모델</h2>
                <ul class="model-list">
                    <li><button class="model-select-btn active" data-target="regression">다중회귀모형 분석</button></li>
                    <li><button class="model-select-btn" data-target="gravity">중력모델 분석</button></li>
                    <li><button class="model-select-btn" data-target="cluster">군집분석</button></li>
                    <li><button class="model-select-btn" data-target="logistic">다항로지스틱 분석</button></li>
                </ul>
            </aside>

            <main class="main-content">
                <div id="regression" class="analysis-table-container active">
                    <h3>다중회귀모형 분석 지표</h3>
                    <table class="indicator-table">
                        <thead><tr><th style="width:20%;">구분</th><th style="width:30%;">변수명</th><th style="width:50%;">설명</th></tr></thead>
                        <tbody>
                            <tr><td>종속변수</td><td class="variable-name">월 평균 매출</td><td>상권 내 점포들의 월 평균 매출액</td></tr>
                            <tr><td rowspan="3">독립변수</td><td class="variable-name">유동인구 수</td><td>일 평균 유동인구 수</td></tr>
                            <tr><td class="variable-name">점포 수</td><td>반경 500m 내 동일 업종 점포 수</td></tr>
                            <tr><td class="variable-name">평균 소득</td><td>상권 배후지 가구의 월 평균 소득</td></tr>
                        </tbody>
                    </table>
                </div>

                <div id="gravity" class="analysis-table-container">
                    <h3>중력모델 분석 지표</h3>
                    <table class="indicator-table">
                         <thead><tr><th>구분</th><th>변수명</th><th>설명</th></tr></thead>
                        <tbody>
                            <tr><td>종속변수</td><td class="variable-name">고객 유인력</td><td>상권이 고객을 끌어들이는 힘의 크기</td></tr>
                            <tr><td rowspan="2">독립변수</td><td class="variable-name">상권 매력도</td><td>상권의 크기, 점포 다양성 등을 종합한 지수</td></tr>
                            <tr><td class="variable-name">거리 저항</td><td>고객 거주지와 상권 간의 거리</td></tr>
                        </tbody>
                    </table>
                </div>

                <div id="cluster" class="analysis-table-container">
                    <h3>군집분석 지표</h3>
                     <table class="indicator-table">
                         <thead><tr><th>구분</th><th>변수명</th><th>설명</th></tr></thead>
                        <tbody>
                            <tr><td rowspan="4">분석변수</td><td class="variable-name">소비 수준</td><td>주요 소비층의 1회 평균 결제 금액</td></tr>
                            <tr><td class="variable-name">인구 밀도</td><td>상주 및 직장 인구 밀도</td></tr>
                            <tr><td class="variable-name">교통 편의성</td><td>대중교통 접근성 및 주차 가능 대수</td></tr>
                            <tr><td class="variable-name">업종 다양성</td><td>상권 내 입점한 업종의 다양성 지수</td></tr>
                        </tbody>
                    </table>
                </div>

                <div id="logistic" class="analysis-table-container">
                    <h3>다항로지스틱 분석 지표</h3>
                     <table class="indicator-table">
                         <thead><tr><th>구분</th><th>변수명</th><th>설명</th></tr></thead>
                        <tbody>
                            <tr><td>종속변수</td><td class="variable-name">상권 등급</td><td>성장/성숙/쇠퇴/위험 4단계로 구분된 상권 등급</td></tr>
                            <tr><td rowspan="3">독립변수</td><td class="variable-name">매출 변동성</td><td>최근 1년간의 월별 매출 변동률</td></tr>
                            <tr><td class="variable-name">공실률</td><td>상권 내 점포의 공실 비율</td></tr>
                            <tr><td class="variable-name">신규 점포 비율</td><td>최근 6개월 내 개업한 점포의 비율</td></tr>
                        </tbody>
                    </table>
                </div>
            </main>
        </div>

        <div class="page-actions">
            <button>선택 지표 엑셀 다운로드</button>
        </div>
    </div>
    
    <div id="chartModal" class="modal-overlay">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="modalTitle"></h3>
                <button id="closeModalBtn" class="close-button">&times;</button>
            </div>
            <div class="modal-body">
                <div class="chart-container">
                    <div class="chart-bar" style="height: 60%;"></div>
                    <div class="chart-bar" style="height: 80%;"></div>
                    <div class="chart-bar" style="height: 40%;"></div>
                    <div class="chart-bar" style="height: 90%;"></div>
                    <div class="chart-bar" style="height: 75%;"></div>
                </div>
            </div>
        </div>
    </div>


    <script>
        // 분석 모델 선택 메뉴 스크립트
        const modelSelectButtons = document.querySelectorAll('.model-select-btn');
        const tableContainers = document.querySelectorAll('.analysis-table-container');

        modelSelectButtons.forEach(button => {
            button.addEventListener('click', () => {
                const targetId = button.getAttribute('data-target');
                modelSelectButtons.forEach(btn => btn.classList.remove('active'));
                tableContainers.forEach(container => container.classList.remove('active'));
                button.classList.add('active');
                document.getElementById(targetId).classList.add('active');
            });
        });

        // --- 모달 관련 스크립트 시작 ---
        const chartModal = document.getElementById('chartModal');
        const modalTitle = document.getElementById('modalTitle');
        const closeModalBtn = document.getElementById('closeModalBtn');
        const variableNameCells = document.querySelectorAll('.variable-name');

        // 변수명 셀 클릭 시 모달 열기
        variableNameCells.forEach(cell => {
            cell.addEventListener('click', () => {
                const variableName = cell.textContent;
                modalTitle.textContent = `'${variableName}' 데이터 시각화`;
                chartModal.style.display = 'flex';
            });
        });

        // 닫기 버튼 클릭 시 모달 닫기
        closeModalBtn.addEventListener('click', () => {
            chartModal.style.display = 'none';
        });

        // 모달 바깥 영역 클릭 시 모달 닫기
        chartModal.addEventListener('click', (event) => {
            if (event.target === chartModal) {
                chartModal.style.display = 'none';
            }
        });
        // --- 모달 관련 스크립트 끝 ---
    </script>
</body>
</html>