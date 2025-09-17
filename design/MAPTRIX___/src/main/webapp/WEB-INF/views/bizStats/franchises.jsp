<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>프랜차이즈 상권 지도</title>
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

        a, button {
            text-decoration: none;
            color: inherit;
            cursor: pointer;
        }

        ul {
            list-style: none;
            margin: 0;
            padding: 0;
        }
        * {
            box-sizing: border-box;
        }

        /* 전체 레이아웃 */
        .container {
            display: flex;
            position: relative; /* 서브 사이드바의 기준점 */
            height: 100vh;
        }

        /* 메인 사이드바 */
        .sidebar {
            background-color: white;
            width: 350px;
            padding: 25px;
            border-right: 1px solid #e0e0e0;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
            z-index: 20;
        }

        .sidebar-header {
            padding-bottom: 15px;
            margin-bottom: 20px;
            border-bottom: 2px solid #333;
        }

        .sidebar-header h2 {
            margin: 0;
            font-size: 22px;
            color: #111;
        }
        
        .franchise-filter {
            flex-grow: 1;
            overflow-y: auto;
        }

        .franchise-filter h3 {
            font-size: 16px;
            color: #333;
            margin: 0 0 15px 0;
        }
        
        .franchise-list button {
            width: 100%;
            display: flex;
            align-items: center;
            padding: 12px 15px;
            margin-bottom: 8px;
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.2s ease-in-out;
        }
        .franchise-list button:hover {
            border-color: #19a538;
            color: #19a538;
        }
        .franchise-list button.active {
            background-color: #19a538;
            color: white;
            border-color: #19a538;
        }
        
        /* 서브 사이드바 (모달) */
        .sub-sidebar-modal {
            position: absolute;
            top: 0;
            left: 350px;
            width: 350px;
            height: 100%;
            background-color: white;
            box-shadow: 4px 0 15px rgba(0,0,0,0.1);
            z-index: 10;
            display: flex;
            flex-direction: column;
            
            /* 숨김/표시 애니메이션 */
            transform: translateX(-100%);
            opacity: 0;
            visibility: hidden;
            transition: transform 0.3s ease-in-out, opacity 0.3s ease-in-out, visibility 0.3s;
        }
        .sub-sidebar-modal.visible {
            transform: translateX(0);
            opacity: 1;
            visibility: visible;
        }

        .sub-sidebar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            border-bottom: 1px solid #eee;
            flex-shrink: 0;
        }
        .sub-sidebar-header h3 {
            font-size: 18px;
            margin: 0;
        }
        .close-sub-sidebar {
            background: none;
            border: none;
            font-size: 28px;
            font-weight: bold;
            color: #aaa;
        }

        .sub-sidebar-body {
            padding: 0 20px 20px 20px;
            overflow-y: auto;
            flex-grow: 1;
        }
        
        .results-list li {
            padding: 15px 10px;
            border-bottom: 1px solid #f0f0f0;
        }
        .results-list .store-name { font-weight: bold; font-size: 15px; margin-bottom: 5px; }
        .results-list .store-address { font-size: 13px; color: #666; }
        .results-list .store-phone { font-size: 13px; color: #888; margin-top: 3px; }
        

        /* 메인 콘텐츠 (지도) */
        .main-content {
            flex-grow: 1;
            background-color: #e9ecef; /* 지도 배경색 예시 */
            display: flex;
            justify-content: center;
            align-items: center;
            color: #adb5bd;
            font-size: 24px;
            font-weight: bold;
        }

    </style>
</head>
<body>
    <div class="container">
        <aside class="sidebar">
            <div class="sidebar-header">
                <h2>매장찾기</h2>
            </div>
            
            <div class="franchise-filter">
                <h3>프랜차이즈 선택</h3>
                <ul class="franchise-list">
                    <li><button class="franchise-btn" data-franchise="스타벅스">스타벅스</button></li>
                    <li><button class="franchise-btn" data-franchise="빽다방">빽다방</button></li>
                    <li><button class="franchise-btn" data-franchise="버거킹">버거킹</button></li>
                    <li><button class="franchise-btn" data-franchise="맥도날드">맥도날드</button></li>
                    <li><button class="franchise-btn" data-franchise="도미노피자">도미노피자</button></li>
                    <li><button class="franchise-btn" data-franchise="서브웨이">서브웨이</button></li>
                </ul>
            </div>
        </aside>
        
        <div class="sub-sidebar-modal" id="subSidebar">
            <div class="sub-sidebar-header">
                <h3 id="subSidebarTitle"></h3>
                <button class="close-sub-sidebar" id="closeSubSidebar">&times;</button>
            </div>
            <div class="sub-sidebar-body">
                <ul class="results-list" id="resultsList">
                    </ul>
            </div>
        </div>

        <main class="main-content">
            <p>지도 영역</p>
        </main>
    </div>
    
    <script>
        // 프랜차이즈 예시 데이터
        const franchiseData = {
            '스타벅스': [
                { name: '스타벅스 대전시청DT점', address: '대전 서구 둔산중로 50', phone: '1522-3232' },
                { name: '스타벅스 대전유성온천점', address: '대전 유성구 계룡로 132', phone: '1522-3232' },
                { name: '스타벅스 대전은행동점', address: '대전 중구 중앙로 164', phone: '1522-3232' },
                { name: '스타벅스 대전가오점', address: '대전 동구 은어송로 62', phone: '1522-3232' }
            ],
            '빽다방': [
                { name: '빽다방 대전시청법원점', address: '대전 서구 둔산남로9번길 75', phone: '042-488-6988' },
                { name: '빽다방 대전충남대점', address: '대전 유성구 대학로 82', phone: '042-825-1001' }
            ],
            '버거킹': [
                { name: '버거킹 대전시청역점', address: '대전 서구 둔산로 133', phone: '042-488-0332' }
            ],
            '맥도날드': [
                { name: '맥도날드 대전가장DT점', address: '대전 서구 동서대로 1081', phone: '070-7017-0621' }
            ],
            '도미노피자': [
                { name: '도미노피자 유성점', address: '대전 유성구 온천로 59', phone: '042-825-3082' }
            ],
            '서브웨이': [
                { name: '서브웨이 대전시청점', address: '대전 서구 둔산중로40번길 28', phone: '042-482-6222' }
            ]
        };

        const franchiseButtons = document.querySelectorAll('.franchise-btn');
        const subSidebar = document.getElementById('subSidebar');
        const subSidebarTitle = document.getElementById('subSidebarTitle');
        const resultsList = document.getElementById('resultsList');
        const closeSubSidebarBtn = document.getElementById('closeSubSidebar');

        // 프랜차이즈 버튼 클릭 이벤트
        franchiseButtons.forEach(button => {
            button.addEventListener('click', () => {
                // 버튼 활성화 스타일 처리
                franchiseButtons.forEach(btn => btn.classList.remove('active'));
                button.classList.add('active');
                
                const franchiseName = button.getAttribute('data-franchise');
                const stores = franchiseData[franchiseName] || [];

                // 서브 사이드바 제목 및 내용 업데이트
                subSidebarTitle.textContent = `${franchiseName} 검색 결과 (${stores.length}개)`;
                
                resultsList.innerHTML = ''; // 기존 목록 초기화
                if (stores.length > 0) {
                    stores.forEach(store => {
                        const li = document.createElement('li');
                        li.innerHTML = `
                            <div class="store-name">${store.name}</div>
                            <div class="store-address">${store.address}</div>
                            <div class="store-phone">${store.phone}</div>
                        `;
                        resultsList.appendChild(li);
                    });
                } else {
                    resultsList.innerHTML = '<li>검색 결과가 없습니다.</li>';
                }

                // 서브 사이드바 보이기
                subSidebar.classList.add('visible');
            });
        });

        // 서브 사이드바 닫기 버튼 이벤트
        closeSubSidebarBtn.addEventListener('click', () => {
            subSidebar.classList.remove('visible');
            franchiseButtons.forEach(btn => btn.classList.remove('active')); // 닫을 때 버튼 활성화도 해제
        });

    </script>
</body>
</html>