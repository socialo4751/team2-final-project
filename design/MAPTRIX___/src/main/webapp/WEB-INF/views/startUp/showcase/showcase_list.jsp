<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>자랑 게시판 - [상권분석사이트 이름]</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f7fc;
            color: #333;
            line-height: 1.6;
        }
        .container {
            max-width: 1200px; /* 가로 길이 확장 */
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        /* ----- 배너 스타일 ----- */
        .showcase-banner {
            background: linear-gradient(to right, #007bff, #0056b3); /* 그라데이션 또는 단색 배경 */
            color: white;
            padding: 30px 20px;
            margin-bottom: 30px; /* 아래 섹션과의 간격 */
            border-radius: 10px;
            text-align: center;
            font-size: 1.8em;
            font-weight: bold;
            line-height: 1.4;
            pointer-events: none; /* 클릭 비활성화 */
            user-select: none; /* 드래그 선택 비활성화 */
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .showcase-banner span {
            display: block; /* 줄바꿈을 위해 블록 요소로 */
            font-size: 0.8em; /* 보조 문구 크기 조절 */
            font-weight: normal;
            opacity: 0.9;
            margin-top: 5px;
        }

        /* ----- 필터 및 검색 섹션 스타일 ----- */
        .filter-search-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px; /* Best 섹션과의 간격 조절 */
            padding: 15px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        .filter-group {
            display: flex;
            gap: 15px;
        }
        .filter-group select, .search-box input {
            padding: 8px 12px;
            border: 1px solid #ccd3db;
            border-radius: 6px;
            font-size: 0.95em;
            outline: none;
            appearance: none;
            background-color: #fff;
            background-image: url('data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%23007bff%22%20d%3D%22M287%2C197.989L146.2%2C57.199L5.4%2C197.989H287z%22%2F%2F%3E%3C%2Fsvg%3E');
            background-repeat: no-repeat;
            background-position: right 8px center;
            background-size: 10px;
            cursor: pointer;
        }
        .search-box {
            display: flex;
            align-items: center;
        }
        .search-box input {
            padding-right: 35px;
        }
        .search-box .search-icon {
            position: relative;
            left: -28px;
            color: #888;
            cursor: pointer;
        }

        /* ----- Best 게시물 섹션 스타일 ----- */
        .best-posts-section {
            margin-bottom: 30px;
            padding: 15px 0;
            border-bottom: 1px solid #e0e0e0;
            text-align: left;
            color: #444;
        }
        .best-posts-section h3 {
            font-size: 1.3em;
            color: #007bff;
            margin-top: 0;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        .best-posts-section h3 i {
            margin-right: 10px;
            color: #ff4500; /* 하트 색상 */
        }

        /* Best 게시물 카드 그리드 */
        .best-posts-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr); /* 3열 고정 */
            gap: 25px;
            padding: 0;
        }

        /* Best 게시물 카드 아이템 스타일 */
        .best-posts-grid .card-item {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
            text-align: left;
            position: relative; /* 왕관 아이콘 위치 지정을 위해 */
        }
        .best-posts-grid .card-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        /* 왕관 아이콘 스타일 */
        .best-posts-grid .card-item .crown-icon {
            position: absolute;
            top: 10px;
            left: 10px;
            font-size: 2em; /* 왕관 크기 */
            color: #FFD700; /* 황금색 */
            text-shadow: 1px 1px 3px rgba(0,0,0,0.3); /* 그림자 효과 */
            z-index: 10; /* 이미지 위에 오도록 */
        }

        .best-posts-grid .card-item img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            display: block;
        }
        .best-posts-grid .card-content {
            padding: 15px;
        }
        .best-posts-grid .card-content h3 {
            font-size: 1.1em;
            color: #333;
            margin-top: 0;
            margin-bottom: 10px;
            height: 2.8em;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        .best-posts-grid .card-content p.meta {
            font-size: 0.85em;
            color: #777;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .best-posts-grid .card-content p.meta span {
            display: flex;
            align-items: center;
        }
        .best-posts-grid .card-content p.meta i {
            margin-right: 5px;
        }

        /* 해시태그 스타일 */
        .card-content .tags {
            font-size: 0.8em;
            color: #333; /* 텍스트 색상 좀 더 어둡게 */
            margin-top: -5px; /* 제목과의 간격 조정 */
            margin-bottom: 10px;
            display: flex;
            flex-wrap: wrap;
            gap: 5px;
        }
        .card-content .tags span {
            background-color: #f5f0e1; /* 베이지색 */
            padding: 3px 8px;
            border-radius: 4px;
            white-space: nowrap; /* 해시태그가 줄바꿈되지 않도록 */
        }


        /* ----- 게시물 총 건수 표시 스타일 ----- */
        .post-count {
            text-align: left;
            font-size: 1.1em;
            color: #555;
            margin-bottom: 20px; /* 카드 그리드와의 간격 */
            padding-left: 0; /* 컨테이너 패딩에 맞춤 */
        }

        /* ----- 자랑 게시판 스타일 (기존) ----- */
        .showcase-section {
            text-align: left;
            margin-top: 0;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr); /* 3열 고정 */
            gap: 25px;
            padding: 0;
        }
        .card-item {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
            text-align: left;
        }
        .card-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .card-item img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            display: block;
        }
        .card-content {
            padding: 15px;
        }
        .card-content h3 {
            font-size: 1.1em;
            color: #333;
            margin-top: 0;
            margin-bottom: 10px;
            height: 2.8em;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }
        .card-content p.meta {
            font-size: 0.85em;
            color: #777;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .card-content p.meta span {
            display: flex;
            align-items: center;
        }
        .card-content p.meta i {
            margin-right: 5px;
        }

        /* ----- 페이징 처리 스타일 ----- */
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 50px;
            gap: 10px;
        }
        .pagination a, .pagination span {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            text-decoration: none;
            color: #555;
            font-weight: bold;
            transition: background-color 0.3s, color 0.3s;
        }
        .pagination a:hover {
            background-color: #e2e6ea;
        }
        .pagination .current-page {
            background-color: #007bff;
            color: white;
        }
        .pagination .prev-next {
            border: 1px solid #ddd;
            border-radius: 6px;
            width: auto;
            padding: 8px 12px;
            font-size: 0.9em;
            color: #555;
        }
        .pagination .prev-next:hover {
            background-color: #e2e6ea;
            color: #333;
        }

        /* 반응형 디자인 */
        @media (max-width: 1200px) {
            .container {
                max-width: 960px;
            }
            /* 1200px 이하에서는 3열 고정 */
            .best-posts-grid,
            .card-grid {
                grid-template-columns: repeat(3, 1fr);
                padding: 0 10px;
            }
        }
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            .showcase-banner {
                font-size: 1.4em;
                padding: 20px 15px;
            }
            .filter-search-section {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            .filter-group {
                flex-wrap: wrap;
                width: 100%;
                justify-content: flex-start;
            }
            .filter-group select {
                flex-basis: calc(50% - 10px);
            }
            .search-box {
                width: 100%;
                justify-content: flex-start;
            }
            .search-box input {
                width: calc(100% - 35px);
            }
            .post-count {
                padding-left: 0;
            }
            /* 모바일에서는 1열 */
            .best-posts-grid,
            .card-grid {
                grid-template-columns: 1fr;
                padding: 0;
            }
            .pagination a, .pagination span {
                width: 32px;
                height: 32px;
                font-size: 0.9em;
            }
            .pagination .prev-next {
                padding: 6px 10px;
                font-size: 0.8em;
            }
        }
        @media (max-width: 480px) {
            /* 480px 이하에서는 여전히 1열 유지 */
            .best-posts-grid,
            .card-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="showcase-banner">
        자랑 게시판
        <span>나만의 도면을 자랑하고, 다른 사람들과 공유해보세요!</span>
    </div>

    <div class="filter-search-section">
        <div class="filter-group">
            <select id="sortOrder">
                <option value="latest">정렬</option>
                <option value="popular">인기순</option>
                <option value="oldest">오래된순</option>
            </select>
            <select id="residenceType">
                <option value="">주거형태</option>
                <option value="apartment">아파트</option>
                <option value="house">단독주택</option>
                <option value="office">오피스</option>
                <option value="commercial">상업공간</option>
            </select>
            <select id="area">
                <option value="">면적</option>
                <option value="30py">~30평</option>
                <option value="50py">~50평</option>
                <option value="over50py">50평 이상</option>
            </select>
            <select id="roomCount">
                <option value="">방 개수</option>
                <option value="1">1개</option>
                <option value="2">2개</option>
                <option value="3">3개</option>
                <option value="4+">4개 이상</option>
            </select>
        </div>
        <div class="search-box">
            <input type="text" placeholder="검색어를 입력하세요">
            <i class="fas fa-search search-icon"></i>
        </div>
    </div>

    <div class="best-posts-section">
        <h3><i class="fas fa-crown"></i>이번 주 BEST 매장 도면!</h3>
        <div class="best-posts-grid">
            <div class="card-item">
                <i class="fas fa-crown crown-icon"></i> <img src="../image/showcase1.PNG" alt="Best 매장 이미지 1">
                <div class="card-content">
                    <h3>유동인구 많은 역세권 카페 창업 도면</h3>
                    <p class="tags">
                        <span>#역세권</span>
                        <span>#15평</span>
                        <span>#카페창업</span>
                        <span>#소형매장</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 4,120</span>
                        <span><i class="fas fa-eye"></i> 12,500</span>
                        <span><i class="fas fa-comment"></i> 480</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <i class="fas fa-crown crown-icon"></i> <img src="../image/showcase2.PNG" alt="Best 매장 이미지 2">
                <div class="card-content">
                    <h3>재개발 상권 30평, 반려동물용품점 최적</h3>
                    <p class="tags">
                        <span>#재개발상권</span>
                        <span>#30평</span>
                        <span>#반려동물용품점</span>
                        <span>#동선설계</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 3,850</span>
                        <span><i class="fas fa-eye"></i> 11,200</span>
                        <span><i class="fas fa-comment"></i> 390</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <i class="fas fa-crown crown-icon"></i> <img src="../image/showcase3.PNG" alt="Best 매장 이미지 3">
                <div class="card-content">
                    <h3>대학가 50평대 프랜차이즈 식당 주방 배치</h3>
                    <p class="tags">
                        <span>#대학가</span>
                        <span>#50평대</span>
                        <span>#프랜차이즈</span>
                        <span>#식당주방</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 3,210</span>
                        <span><i class="fas fa-eye"></i> 9,800</span>
                        <span><i class="fas fa-comment"></i> 310</span>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <div class="post-count">
        전체 51 건
    </div>

    <div class="showcase-section">
        <div class="card-grid">
            <div class="card-item">
                <img src="../image/showcase4.PNG" alt="매장 이미지 1">
                <div class="card-content">
                    <h3>핫플레이스 골목 상권,소형 편집샵 도면</h3>
                    <p class="tags">
                        <span>#골목상권</span>
                        <span>#10평이하</span>
                        <span>#편집샵</span>
                        <span>#소형매장</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 2,100</span>
                        <span><i class="fas fa-eye"></i> 6,500</span>
                        <span><i class="fas fa-comment"></i> 180</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase5.PNG" alt="매장 이미지 2">
                <div class="card-content">
                    <h3>대로변 카페, 모던 미니멀 컨셉 3D 도면</h3>
                    <p class="tags">
                        <span>#대로변</span>
                        <span>#20평대</span>
                        <span>#카페</span>
                        <span>#모던인테리어</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 2,550</span>
                        <span><i class="fas fa-eye"></i> 7,800</span>
                        <span><i class="fas fa-comment"></i> 220</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase6.PNG" alt="매장 이미지 3">
                <div class="card-content">
                    <h3>아파트 단지 내 베이커리, 동선 최적화</h3>
                    <p class="tags">
                        <span>#아파트단지</span>
                        <span>#12평</span>
                        <span>#베이커리</span>
                        <span>#동선최적화</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 1,980</span>
                        <span><i class="fas fa-eye"></i> 5,900</span>
                        <span><i class="fas fa-comment"></i> 160</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase7.PNG" alt="매장 이미지 4">
                <div class="card-content">
                    <h3>병원 대기실, 환자 편의 고려한 공간 분할</h3>
                    <p class="tags">
                        <span>#병원인테리어</span>
                        <span>#50평대</span>
                        <span>#대기실</span>
                        <span>#공간분할</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 2,870</span>
                        <span><i class="fas fa-eye"></i> 8,100</span>
                        <span><i class="fas fa-comment"></i> 280</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase8.PNG" alt="매장 이미지 5">
                <div class="card-content">
                    <h3>대형 마트, 진열대 배치 분석</h3>
                    <p class="tags">
                        <span>#대형마트</span>
                        <span>#70평이상</span>
                        <span>#진열대</span>
                        <span>#상권분석</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 3,020</span>
                        <span><i class="fas fa-eye"></i> 9,200</span>
                        <span><i class="fas fa-comment"></i> 300</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase9.PNG" alt="매장 이미지 6">
                <div class="card-content">
                    <h3>오피스 상권 테이크아웃 전문점 설계안</h3>
                    <p class="tags">
                        <span>#오피스상권</span>
                        <span>#18평</span>
                        <span>#테이크아웃</span>
                        <span>#전문점설계</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 1,750</span>
                        <span><i class="fas fa-eye"></i> 5,300</span>
                        <span><i class="fas fa-comment"></i> 140</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase10.PNG" alt="매장 이미지 7">
                <div class="card-content">
                    <h3>주택가 무인 스터디 카페 최적화 도면</h3>
                    <p class="tags">
                        <span>#주택가</span>
                        <span>#8평</span>
                        <span>#무인카페</span>
                        <span>#스터디카페</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 2,300</span>
                        <span><i class="fas fa-eye"></i> 7,100</span>
                        <span><i class="fas fa-comment"></i> 200</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase11.PNG" alt="매장 이미지 8">
                <div class="card-content">
                    <h3>관광지 기념품샵, 고객 동선 분석</h3>
                    <p class="tags">
                        <span>#관광지</span>
                        <span>#25평</span>
                        <span>#기념품샵</span>
                        <span>#고객동선</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 1,600</span>
                        <span><i class="fas fa-eye"></i> 4,800</span>
                        <span><i class="fas fa-comment"></i> 130</span>
                    </p>
                </div>
            </div>
            <div class="card-item">
                <img src="../image/showcase12.PNG" alt="매장 이미지 9">
                <div class="card-content">
                    <h3>역세권 지하 상가 의류 매장 레이아웃</h3>
                    <p class="tags">
                        <span>#역세권상가</span>
                        <span>#지하상가</span>
                        <span>#10평</span>
                        <span>#의류매장</span>
                    </p>
                    <p class="meta">
                        <span><i class="fas fa-heart"></i> 1,900</span>
                        <span><i class="fas fa-eye"></i> 5,600</span>
                        <span><i class="fas fa-comment"></i> 155</span>
                    </p>
                </div>
            </div>
        </div>
    </div>
    <div class="pagination">
        <a href="#" class="prev-next">이전</a>
        <a href="#" class="current-page">1</a>
        <a href="#">2</a>
        <a href="#">3</a>
        <a href="#">4</a>
        <a href="#">5</a>
        <a href="#" class="prev-next">다음</a>
    </div>
</div>
</body>