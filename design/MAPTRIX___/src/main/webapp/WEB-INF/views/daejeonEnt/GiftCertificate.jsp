<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>온누리상품권</title>
    <style>
        /* CSS 변수 정의: 테마 색상 */
        :root {
            --primary-green: #28a745; /* 메인 그린 색상 */
            --dark-green: #218838;    /* 더 어두운 그린 */
            --light-green: #e6f7ed;   /* 밝은 그린 배경 */
            --text-color: #333;       /* 기본 텍스트 색상 */
            --border-color: #eee;     /* 구분선 색상 */
            --bg-light: #f0f2f5;      /* 밝은 배경 색상 */
            --white: #fff;            /* 흰색 */
            --shadow-color: rgba(0, 0, 0, 0.1); /* 그림자 색상 */
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg-light);
            color: var(--text-color);
            display: flex; /* Flexbox를 사용하여 전체 레이아웃 제어 */
            min-height: 100vh; /* 최소 높이를 뷰포트 높이로 설정 */
        }

        /* 왼쪽 사이드 메뉴 */
        .sidebar {
            width: 250px; /* 사이드바 너비 */
            background-color: var(--white);
            box-shadow: 2px 0 8px var(--shadow-color);
            padding: 20px 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            flex-shrink: 0; /* 내용이 많아도 줄어들지 않음 */
            position: sticky; /* 스크롤 시 고정 */
            top: 0;
            height: 100vh; /* 뷰포트 높이에 맞춤 */
            overflow-y: auto; /* 내용이 길어지면 스크롤 가능 */
        }

        .sidebar h1 {
            color: var(--primary-green);
            margin-bottom: 30px;
            font-size: 1.8em;
            text-align: center;
            padding: 0 15px;
        }

        .sidebar .sub-menu ul {
            list-style: none;
            padding: 0;
            margin: 0;
            width: 100%; /* 사이드바 너비에 맞춤 */
        }

        .sidebar .sub-menu li {
            width: 100%;
        }

        .sidebar .sub-menu li a {
            display: block; /* 링크 전체 영역 클릭 가능 */
            text-decoration: none;
            color: var(--text-color);
            font-weight: bold;
            padding: 15px 25px;
            transition: all 0.3s ease;
            white-space: nowrap;
            text-align: left;
        }

        .sidebar .sub-menu li a:hover {
            background-color: var(--light-green);
            color: var(--primary-green);
        }

        .sidebar .sub-menu li a.active {
            background-color: var(--primary-green);
            color: var(--white);
            box-shadow: 0 2px 5px rgba(40, 167, 69, 0.3); /* 그린 계열 그림자 */
            position: relative; /* 선택 효과를 위한 기준점 */
        }

        /* 사이드바 active 메뉴에 왼쪽 줄 강조 효과 */
        .sidebar .sub-menu li a.active::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 5px;
            background-color: var(--dark-green); /* 더 진한 그린 */
        }

        /* 메인 콘텐츠 영역 */
        .main-content {
            flex-grow: 1; /* 남은 공간을 모두 차지 */
            padding: 20px;
            background-color: var(--bg-light);
            overflow-y: auto; /* 내용이 길어지면 스크롤 가능 */
        }

        .container {
            max-width: 1200px; /* 전체 컨테이너는 유지 */
            margin: 0 auto; /* 좌우 중앙 정렬 */
            background-color: var(--white);
            border-radius: 8px;
            box-shadow: 0 4px 12px var(--shadow-color);
            overflow: hidden;
            padding: 30px; /* 내부 패딩 */
        }

        /* 기존 콘텐츠 스타일 유지 및 색상 변경 */
        .content-section {
            display: none;
            animation: fadeIn 0.5s ease-in-out;
        }

        .content-section.active {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .content-section h2 {
            color: var(--primary-green);
            font-size: 1.8em;
            margin-top: 0;
            margin-bottom: 20px;
            border-bottom: 2px solid var(--light-green); /* 연한 녹색 하단선 */
            padding-bottom: 10px;
        }

        .intro-content, .join-form-content {
            line-height: 1.8;
            font-size: 1.1em;
        }

        .intro-content ul {
            list-style: disc;
            margin-left: 20px;
            padding-left: 0;
        }

        .intro-content li {
            margin-bottom: 8px;
        }

        .intro-content strong {
            color: var(--primary-green); /* 강조 텍스트도 그린으로 */
        }

        .feature-img {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            margin-top: 20px;
            box-shadow: 0 2px 8px var(--shadow-color);
        }

        .button {
            display: inline-block;
            background-color: var(--primary-green); /* 버튼 색상 그린 */
            color: var(--white);
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            margin-top: 20px;
            transition: background-color 0.3s ease;
        }

        .button:hover {
            background-color: var(--dark-green); /* 호버 시 더 어두운 그린 */
        }

        /* 지도 섹션 */
        .map-container {
            position: relative;
            width: 100%;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px var(--shadow-color);
        }

        #kakao-map {
            width: 100%;
            height: 500px;
            border-radius: 8px;
        }

        .map-controls {
            display: flex;
            gap: 10px;
            margin-top: 15px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .map-controls input, .map-controls button, .map-controls select {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
        }

        .map-controls button {
            background-color: var(--primary-green); /* 지도 컨트롤 버튼도 그린 */
            color: var(--white);
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .map-controls button:hover {
            background-color: var(--dark-green);
        }

        .market-list-overlay {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 8px;
            margin-top: 20px;
            padding: 20px;
            box-shadow: 0 2px 8px var(--shadow-color);
            max-height: 300px;
            overflow-y: auto;
        }

        .market-list-overlay h3 {
            margin-top: 0;
            color: var(--primary-green);
            border-bottom: 1px solid var(--eee);
            padding-bottom: 10px;
            margin-bottom: 15px;
        }

        #market-results-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        #market-results-list li {
            padding: 10px 0;
            border-bottom: 1px dashed var(--eee);
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        #market-results-list li:last-child {
            border-bottom: none;
        }

        #market-results-list li:hover {
            background-color: #f9f9f9;
        }

        #market-results-list li strong {
            color: var(--primary-green);
        }

        /* 반응형 디자인: 사이드 메뉴 -> 상단 메뉴 */
        @media (max-width: 768px) {
            body {
                flex-direction: column; /* 세로 정렬로 변경 */
            }

            .sidebar {
                width: 100%; /* 너비 전체 */
                height: auto; /* 높이 자동 */
                box-shadow: 0 2px 8px var(--shadow-color);
                padding: 15px 0;
                position: static; /* 고정 해제 */
            }
            
            .sidebar h1 {
                margin-bottom: 20px;
            }

            .sidebar .sub-menu ul {
                flex-direction: row; /* 가로 정렬로 변경 */
                justify-content: center;
                gap: 10px;
                flex-wrap: wrap; /* 작은 화면에서 줄바꿈 */
            }

            .sidebar .sub-menu li {
                width: auto; /* 너비 자동 (내용에 맞게) */
            }

            .sidebar .sub-menu li a {
                padding: 10px 15px; /* 패딩 조정 */
                text-align: center;
            }

            .sidebar .sub-menu li a.active::before {
                display: none; /* 사이드바 강조선 숨김 */
            }
            
            .container {
                margin: 10px;
                border-radius: 0;
                box-shadow: none;
                padding: 20px; /* 내부 패딩 조정 */
            }

            .main-content {
                padding: 10px; /* 메인 콘텐츠 패딩 조정 */
            }
            .map-controls {
                flex-direction: column;
                align-items: stretch;
            }
            .map-controls input, .map-controls button, .map-controls select {
                width: 100%;
                box-sizing: border-box;
            }
        }
    </style>
    </style>
    <script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=cd7fce736650d9ad005b3ff7bd12af63&libraries=services"></script>
</head>
<body>
    <aside class="sidebar">
        <h1>온누리상품권</h1>
        <nav class="sub-menu">
            <ul>
                <li><a href="#" class="menu-item active" data-target="intro">상품권 소개</a></li>
                <li><a href="#" class="menu-item" data-target="map">사용가능 전통시장 지도</a></li>
                <li><a href="#" class="menu-item" data-target="join-form">가맹점 가입 신청</a></li>
            </ul>
        </nav>
    </aside>

    <main class="main-content">
        <div class="container">
            <section id="intro" class="content-section active">
                <h2>온누리상품권 소개</h2>
                <div class="intro-content">
                    <p><strong>온누리상품권</strong>은 전통시장 및 상점가의 활성화를 위해 발행하는 상품권입니다.</p>
                    <p>전국의 전통시장 및 상점가, 상권활성화구역 내 온누리상품권 가맹점에서 현금처럼 사용할 수 있습니다.</p>
                    <h3>상품권 종류</h3>
                    <ul>
                        <li><strong>지류 상품권:</strong> 5천원권, 1만원권, 3만원권</li>
                        <li><strong>전자 상품권:</strong> 5만원권, 10만원권</li>
                        <li><strong>모바일 상품권:</strong> 5천원권, 1만원권, 5만원권, 10만원권</li>
                    </ul>
                    <h3>구매 방법</h3>
                    <p>신분증을 지참하고 가까운 판매처(시중 은행)에서 현금으로 구매할 수 있으며, 할인 혜택도 제공됩니다.</p>
                    <p>자세한 내용은 <a href="https://www.sbiz.or.kr/sbiz/easynuri/introduce.do" target="_blank">소상공인시장진흥공단 온누리상품권</a> 웹사이트를 참조하세요.</p>
                    <img src="http://googleusercontent.com/image_collection/image_retrieval/17707946762127317020" alt="온누리상품권 이미지" class="feature-img">
                </div>
            </section>

            <section id="map" class="content-section">
                <h2>사용가능 전통시장 지도</h2>
                <div class="map-container">
                    <div id="kakao-map" style="width:100%;height:500px;"></div>
                    <div class="map-controls">
                        <input type="text" id="market-search-input" placeholder="시장 이름 검색">
                        <button id="search-market-btn">검색</button>
                        <select id="market-filter-category">
                            <option value="all">모든 시장</option>
                            <option value="traditional">전통시장</option>
                            <option value="underground">지하도상가</option>
                            </select>
                    </div>
                    <div class="market-list-overlay">
                        <h3>검색 결과</h3>
                        <ul id="market-results-list">
                            </ul>
                    </div>
                </div>
            </section>

            <section id="join-form" class="content-section">
                <h2>가맹점 가입 신청</h2>
                <div class="join-form-content">
                    <p>온누리상품권 가맹점 가입을 원하시는 분은 아래 링크를 통해 신청 페이지로 이동해주세요.</p>
                    <p>가맹점 등록을 통해 더 많은 고객을 유치하고 전통시장 활성화에 기여할 수 있습니다.</p>
                    <a href="https://www.sbiz.or.kr/sbiz/easynuri/join/onJoin.do" target="_blank" class="button">가맹점 가입 신청 바로가기</a>
                    <img src="http://googleusercontent.com/image_collection/image_retrieval/9316516207996276628" alt="가맹점 가입 이미지" class="feature-img">
                </div>
            </section>
        </div>
    </main>

    <script>
       document.addEventListener('DOMContentLoaded', () => {
    const menuItems = document.querySelectorAll('.sub-menu .menu-item');
    const contentSections = document.querySelectorAll('.content-section');
    const kakaoMapContainer = document.getElementById('kakao-map');
    const marketSearchInput = document.getElementById('market-search-input');
    const searchMarketBtn = document.getElementById('search-market-btn');
    const marketResultsList = document.getElementById('market-results-list');
    const marketFilterCategory = document.getElementById('market-filter-category');

    let map = null; // 지도 객체를 전역 변수로 선언
    let markers = [];
    let infowindow = null;
    let placesService = null;

    // 페이지 초기화: 처음 로드될 때 '상품권 소개' 섹션을 보여줍니다.
    // 지도 초기화는 '사용가능 전통시장 지도' 섹션이 활성화될 때까지 지연됩니다.
    function initPage() {
        const initialTarget = document.querySelector('.sub-menu .menu-item.active').dataset.target;
        showSection(initialTarget);
        // 여기서 바로 initKakaoMap()을 호출하지 않음
    }

    // 메뉴 아이템 클릭 이벤트 리스너
    menuItems.forEach(item => {
        item.addEventListener('click', (e) => {
            e.preventDefault();
            const targetId = e.target.dataset.target;

            // 모든 active 클래스 제거 및 클릭된 메뉴 아이템 활성화
            menuItems.forEach(menu => menu.classList.remove('active'));
            e.target.classList.add('active');

            // 모든 콘텐츠 섹션 숨김 후 대상 섹션 활성화
            contentSections.forEach(section => section.classList.remove('active'));
            showSection(targetId);

            // 지도 섹션으로 전환될 때 지도 로직 처리
            if (targetId === 'map') {
                if (!map) {
                    // 지도가 아직 초기화되지 않았다면 초기화
                    initKakaoMap();
                } else {
                    // 지도가 이미 초기화되었다면 레이아웃을 다시 잡고 검색을 재실행 (필요시)
                    map.relayout();
                    // 검색 필드에 값이 있다면 해당 값으로 다시 검색하거나, 기본 검색 실행
                    const currentSearchKeyword = marketSearchInput.value.trim();
                    searchMarkets(currentSearchKeyword || '전통시장'); // 기본값으로 '전통시장' 검색
                }
            } else {
                // 지도 섹션이 아닐 때 불필요한 마커, 인포윈도우 정리 (선택 사항)
                if (map) {
                    clearMarkers();
                    if (infowindow) infowindow.close();
                }
            }
        });
    });

    // 섹션을 보여주는 함수
    function showSection(targetId) {
        document.getElementById(targetId).classList.add('active');
    }

    // 카카오 지도 초기화 및 장소 검색 서비스 설정
    function initKakaoMap() {
        // API 스크립트 로딩 성공 여부를 콜백 함수로 확인하는 것이 더 안전하지만,
        // 여기서는 `libraries=services`를 사용하여 미리 로드되므로 직접 검사합니다.
        if (typeof kakao === 'undefined' || typeof kakao.maps === 'undefined' || typeof kakao.maps.services === 'undefined') {
            console.error("카카오 지도 API 또는 Services 라이브러리가 로드되지 않았습니다. appkey 또는 라이브러리 설정을 확인해주세요.");
            return;
        }

        const mapOption = {
            center: new kakao.maps.LatLng(36.3504, 127.3845), // 대전 시청 중심
            level: 7
        };
        map = new kakao.maps.Map(kakaoMapContainer, mapOption);
        infowindow = new kakao.maps.InfoWindow({ zIndex: 1 });
        placesService = new kakao.maps.services.Places();

        // 지도 초기화 후 바로 기본 검색 실행
        searchMarkets('전통시장');
    }

    // 전통시장 검색 함수 (카카오 장소 검색 API 활용)
    function searchMarkets(keyword) {
        if (!placesService) {
            console.error("장소 검색 서비스가 초기화되지 않았습니다.");
            return;
        }
        if (!keyword) { // 키워드가 없으면 검색하지 않음
            clearMarkers();
            marketResultsList.innerHTML = '<li>검색어를 입력해주세요.</li>';
            return;
        }

        // 키워드 검색
        placesService.keywordSearch(keyword, placesSearchCB, {
            // 전통시장은 특정 category_group_code가 없으므로 생략하거나 일반 키워드 검색에만 의존합니다.
            // 필요시 지역 코드 등을 추가할 수 있습니다.
        });
    }

    // 장소 검색 완료 시 호출되는 콜백 함수
    function placesSearchCB(data, status, pagination) {
        if (status === kakao.maps.services.Status.OK) {
            displayPlaces(data);
        } else if (status === kakao.maps.services.Status.ZERO_RESULT) {
            marketResultsList.innerHTML = '<li>검색 결과가 없습니다.</li>';
            clearMarkers();
        } else if (status === kakao.maps.services.Status.ERROR) {
            marketResultsList.innerHTML = '<li>검색 중 오류가 발생했습니다. 다시 시도해주세요.</li>';
            clearMarkers();
        }
    }

    // 검색 결과를 지도와 리스트에 표시하는 함수
    function displayPlaces(places) {
        clearMarkers();
        marketResultsList.innerHTML = '';

        if (places.length === 0) {
            marketResultsList.innerHTML = '<li>검색 결과가 없습니다.</li>';
            return;
        }

        places.forEach((place, index) => {
            const position = new kakao.maps.LatLng(place.y, place.x);
            const marker = addMarker(position, index);
            markers.push(marker);

            const infowindowContent = `
                <div style="padding:10px;font-size:12px;">
                    <b>${place.place_name}</b><br>
                    ${place.address_name}<br>
                    ${place.phone ? `전화: ${place.phone}<br>` : ''}
                    <a href="${place.place_url}" target="_blank" style="color:blue;">상세보기</a>
                </div>
            `;

            kakao.maps.event.addListener(marker, 'click', function() {
                infowindow.setContent(infowindowContent);
                infowindow.open(map, marker);
                map.setCenter(position);
            });

            const listItem = document.createElement('li');
            listItem.innerHTML = `
                <strong>${place.place_name}</strong><br>
                ${place.address_name}<br>
                ${place.phone ? `(${place.phone})` : ''}
            `;
            listItem.addEventListener('click', () => {
                infowindow.setContent(infowindowContent);
                infowindow.open(map, marker);
                map.setCenter(position);
            });
            marketResultsList.appendChild(listItem);
        });

        if (places.length > 0) {
            map.setCenter(new kakao.maps.LatLng(places[0].y, places[0].x));
            map.setLevel(3);
        }
    }

    // 마커 생성 함수
    function addMarker(position, idx) {
        const imageSrc = 'https://t1.daumcdn.net/mapapidoc/marker_number_icon.png';
        const imageSize = new kakao.maps.Size(36, 37);
        const imgOptions =  {
            spriteSize : new kakao.maps.Size(36, 691),
            spriteOrigin : new kakao.maps.Point(0, (idx * 46) + 10),
            offset: new kakao.maps.Point(12, 37)
        };
        const markerImage = new kakao.maps.MarkerImage(imageSrc, imageSize, imgOptions);

        return new kakao.maps.Marker({
            position: position,
            image: markerImage
        });
    }

    // 모든 마커 제거
    function clearMarkers() {
        for (let i = 0; i < markers.length; i++) {
            markers[i].setMap(null);
        }
        markers = [];
    }

    // 검색 버튼 클릭 이벤트
    searchMarketBtn.addEventListener('click', () => {
        const keyword = marketSearchInput.value.trim();
        if (keyword) {
            searchMarkets(keyword + ' 전통시장');
        } else {
            alert('검색어를 입력해주세요.');
        }
    });

    // 필터링 드롭다운 변경 이벤트
    marketFilterCategory.addEventListener('change', () => {
        const selectedValue = marketFilterCategory.value;
        let keyword = marketSearchInput.value.trim();

        if (selectedValue === 'traditional') {
            keyword = (keyword ? keyword + ' ' : '') + '전통시장';
        } else if (selectedValue === 'underground') {
            keyword = (keyword ? keyword + ' ' : '') + '지하도상가';
        }

        if (keyword) {
            searchMarkets(keyword);
        } else {
            // 필터만 선택하고 검색어가 없을 경우, 기본 검색 수행
            searchMarkets('전통시장');
        }
    });

    // 페이지 초기화 함수 호출
    initPage();
});
        
    </script>
</body>
</html>