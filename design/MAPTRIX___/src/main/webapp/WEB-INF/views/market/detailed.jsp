<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상세분석 페이지 - 3단 레이아웃</title>
    <style>
        /* 기본 스타일 초기화 */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            height: 100%;
            background-color: #f8f9fa;
            overflow: hidden;
        }

        a, button { text-decoration: none; color: inherit; }
        ul { list-style: none; margin: 0; padding: 0; }
        * { box-sizing: border-box; }

        /* 전체 레이아웃 */
        .page-wrapper { display: flex; flex-direction: column; height: 100vh; }
        
        /* 상단 헤더 */
        header { background-color: white; border-bottom: 1px solid #e0e0e0; flex-shrink: 0; }
        .top-utility-bar { background-color: #f8f9fa; padding: 4px 50px; display: flex; justify-content: space-between; align-items: center; font-size: 12px; color: #555; border-bottom: 1px solid #e9ecef; }
        .main-navigation-bar { display: flex; justify-content: space-between; align-items: center; padding: 15px 50px; }
        .logo { font-size: 24px; font-weight: bold; color: #19a538; }
        .main-menu { display: flex; gap: 25px; }
        .main-menu a { font-weight: bold; font-size: 16px; color: #333; }
        .main-menu a:hover { color: #19a538; }
        
        /* 메인 컨텐츠 영역 */
        .container { display: flex; flex-grow: 1; height: calc(100vh - 105px); }

        /* 첫 번째 사이드바 (상세분석) */
        .sidebar {
            background-color: white;
            width: 350px;
            padding: 25px;
            border-right: 1px solid #e0e0e0;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
        }

        .sidebar-header { padding-bottom: 15px; margin-bottom: 20px; border-bottom: 2px solid #333; }
        .sidebar-header h2 { margin: 0; font-size: 22px; color: #111; }
        .analysis-options { flex-grow: 1; overflow-y: auto; }
        .analysis-options h3 { font-size: 16px; color: #333; margin: 0 0 15px 0; }
        .analysis-options ul li { margin-bottom: 10px; }
        
        .analysis-btn {
            display: block; width: 100%; padding: 15px 20px; background-color: #f8f9fa;
            border: 1px solid #ddd; border-radius: 5px; text-align: left; font-size: 15px;
            font-weight: bold; color: #333; cursor: pointer; transition: all 0.2s ease-in-out;
        }
        .analysis-btn:hover { border-color: #19a538; color: #19a538; }
        .analysis-btn.active { background-color: #19a538; color: white; border-color: #19a538; }

        .sidebar-footer { margin-top: auto; padding-top: 20px; border-top: 1px solid #eee; }
        .btn-submit {
            width: 100%; padding: 15px; font-size: 18px; font-weight: bold; color: white;
            background-color: #19a538; border: none; border-radius: 5px; cursor: pointer;
        }
        
        /* 두 번째 사이드바 (데이터 레이어) */
        .layer-sidebar {
            background-color: #f0f2f5;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
            
            /* 애니메이션을 위한 스타일 */
            width: 0;
            padding: 25px 0;
            border-right: none;
            overflow: hidden;
            transition: width 0.4s ease-in-out, padding 0.4s ease-in-out, border-right 0.4s ease-in-out;
        }
        
        /* 레이어 사이드바가 나타났을 때의 스타일 */
        .layer-sidebar.visible {
            width: 320px;
            padding: 25px;
            border-right: 1px solid #e0e0e0;
        }
        
        /* 레이어 사이드바 내부 콘텐츠가 바로 사라지지 않도록 너비 고정 */
        .layer-sidebar .content-wrapper {
             width: 270px; /* (사이드바 너비) - (양쪽 패딩) */
             height: 100%;
             display: flex;
             flex-direction: column;
        }

        .layer-sidebar-header { display: flex; align-items: center; padding-bottom: 15px; margin-bottom: 20px; border-bottom: 2px solid #ccc; flex-shrink: 0; }
        .btn-back { background: none; border: none; font-size: 24px; font-weight: bold; cursor: pointer; margin-right: 15px; }
        .layer-sidebar-header h2 { margin: 0; font-size: 22px; color: #111; }

        .layer-options { flex-grow: 1; overflow-y: auto; }
        .layer-options h3 { font-size: 16px; margin: 0 0 15px 0; }
        
        .layer-item {
            background-color: white; padding: 12px 15px; margin-bottom: 8px; border-radius: 5px;
            border: 1px solid #ddd; display: flex; align-items: center; justify-content: space-between;
        }
        .layer-item label { font-size: 14px; font-weight: bold; cursor: pointer; }
        .layer-item input[type="checkbox"] { width: 18px; height: 18px; cursor: pointer; }

        /* 메인 콘텐츠 (분석 결과) */
        .main-content {
            flex-grow: 1;
            padding: 30px;
            overflow-y: auto;
            background-color: #f8f9fa;
        }
        
        .analysis-result-placeholder {
            display: flex; justify-content: center; align-items: center; height: 100%;
            background-color: white; border-radius: 8px; border: 1px solid #e0e0e0;
            text-align: center; color: #777;
        }
        .analysis-result-placeholder h3 { font-size: 24px; margin: 0; }
        .analysis-result-placeholder p { font-size: 16px; }

    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="container" id="mainContainer">
            <aside class="sidebar">
                <div class="sidebar-header"><h2>상세분석</h2></div>
                <div class="analysis-options">
                    <h3>분석 모델 선택</h3>
                    <ul>
                        <li><button class="analysis-btn active">다중회귀모형 분석</button></li>
                        <li><button class="analysis-btn">중력모델 분석</button></li>
                        <li><button class="analysis-btn">군집분석</button></li>
                        <li><button class="analysis-btn">다항로지스틱분석</button></li>
                    </ul>
                </div>
                <div class="sidebar-footer">
                    <button class="btn-submit" id="analyzeBtn">분석하기</button>
                </div>
            </aside>

            <aside class="layer-sidebar" id="layerSidebar">
                <div class="content-wrapper">
                    <div class="layer-sidebar-header">
                        <button class="btn-back" id="backBtn">‹</button>
                        <h2>데이터 레이어링</h2>
                    </div>
                    <div class="layer-options">
                        <h3>지도에 표시할 데이터를 선택하세요.</h3>
                        <ul>
                            <li class="layer-item"><label for="layer1">골목상권 경계</label><input type="checkbox" id="layer1"></li>
                            <li class="layer-item"><label for="layer2">법정동 평균 매출</label><input type="checkbox" id="layer2"></li>
                            <li class="layer-item"><label for="layer3">배달현황</label><input type="checkbox" id="layer3"></li>
                            <li class="layer-item"><label for="layer4">정류장</label><input type="checkbox" id="layer4"></li>
                            <li class="layer-item"><label for="layer5">공시지가</label><input type="checkbox" id="layer5"></li>
                            <li class="layer-item"><label for="layer6">유동인구</label><input type="checkbox" id="layer6"></li>
                            <li class="layer-item"><label for="layer7">주요 시설물</label><input type="checkbox" id="layer7"></li>
                        </ul>
                    </div>
                </div>
            </aside>

            <main class="main-content">
                <div class="analysis-result-placeholder">
                    <div>
                        <h3>분석 결과</h3>
                        <p>왼쪽에서 분석 모델을 선택하고 '분석하기' 버튼을 누르면<br>결과가 여기에 표시됩니다.</p>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script>
        // 분석 모델 버튼 클릭 시 active 클래스 전환
        const analysisButtons = document.querySelectorAll('.analysis-btn');
        analysisButtons.forEach(button => {
            button.addEventListener('click', () => {
                analysisButtons.forEach(btn => btn.classList.remove('active'));
                button.classList.add('active');
            });
        });

        // '분석하기' 버튼 클릭 시 레이어 사이드바 표시
        const analyzeBtn = document.getElementById('analyzeBtn');
        const backBtn = document.getElementById('backBtn');
        const layerSidebar = document.getElementById('layerSidebar');

        analyzeBtn.addEventListener('click', () => {
            layerSidebar.classList.add('visible');
        });

        // '뒤로가기' 버튼 클릭 시 레이어 사이드바 숨김
        backBtn.addEventListener('click', () => {
            layerSidebar.classList.remove('visible');
        });
    </script>
</body>
</html>