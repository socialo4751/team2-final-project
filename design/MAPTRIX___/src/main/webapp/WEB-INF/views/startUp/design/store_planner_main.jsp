<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>2D/3D 매장 도면 그리기 - [상권분석사이트 이름]</title>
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
            max-width: 1100px;
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
            text-align: center;
        }

        /* 메인 디자인 배너 스타일 - 크기 조정 */
        .main-design-banner {
            background-color: #e0f2f7;
            padding: 30px 20px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-bottom: 30px;
            text-align: center;
        }
        .main-design-banner h1 {
            color: #2c3e50;
            font-size: 2.5em;
            margin-bottom: 10px;
            font-weight: bold;
        }
        .main-design-banner .subtitle {
            color: #007bff;
            font-size: 1.5em;
            margin-bottom: 20px;
        }

        /* 새로운 설명 텍스트 스타일 */
        .intro-description {
            font-size: 1.1em;
            color: #777;
            margin-bottom: 40px;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
            text-align: center;
        }

        /* 5대5 비율의 바로가기 섹션 (기존과 동일) */
        .design-options-section {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 40px;
        }

        .design-option-card {
            flex-basis: 50%;
            background-color: #f8fbfd;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            text-align: center;
            padding: 30px;
            transition: transform 0.2s, box-shadow 0.2s;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 350px;
        }
        .design-option-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        }
        .design-option-card h3 {
            font-size: 1.5em;
            color: black;
            margin-bottom: 20px;
        }
        .design-option-card .image-placeholder {
            width: 100%;
            height: 200px;
            background-color: #e9eef2;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #888;
            font-size: 1em;
            margin-bottom: 20px;
            overflow: hidden;
        }
        .design-option-card .image-placeholder img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .design-option-card .goto-button {
            display: inline-block;
            background-color: #28a745;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 1em;
            font-weight: bold;
            text-decoration: none;
            transition: background-color 0.3s;
            margin-top: auto;
        }
        .design-option-card .goto-button:hover {
            background-color: #218838;
        }
        .design-option-card .goto-button i {
            margin-left: 8px;
        }

        /* 추가 버튼 섹션 (기존과 동일) */
        .action-buttons-section {
            margin-bottom: 60px;
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }
        .action-button {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: bold;
            text-decoration: none;
            transition: background-color 0.3s;
        }
        .action-button:hover {
            background-color: #0056b3;
        }
        .action-button i {
            margin-right: 10px;
        }

        /* 공개된 도면 참고하기 섹션 */
        .public-designs-section {
            text-align: left;
            margin-bottom: 40px;
            position: relative;
        }
        .public-designs-section h2 {
            font-size: 1.8em;
            color: #333;
            margin-bottom: 25px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }
        .public-design-wrapper {
            position: relative;
            padding-right: 50px; /* 화살표 공간 확보 */
        }
        .public-design-grid {
            display: flex;
            overflow-x: auto; /* 가로 스크롤 */
            -webkit-overflow-scrolling: touch;
            scroll-snap-type: x mandatory;
            gap: 20px;
            padding-bottom: 10px;
            scrollbar-width: thin;
            scrollbar-color: #ccc transparent;
        }
        /* 웹킷 기반 브라우저 스크롤바 숨기기 */
        .public-design-grid::-webkit-scrollbar {
            height: 8px;
        }
        .public-design-grid::-webkit-scrollbar-thumb {
            background-color: #ccc;
            border-radius: 4px;
        }
        .public-design-grid::-webkit-scrollbar-track {
            background-color: transparent;
        }

        .public-design-item {
            flex: 0 0 calc(25% - 15px); /* 4개씩 한 줄, gap 20px 고려 (20*3/4) */
            max-width: calc(25% - 15px); /* 최대 너비 고정 */
            background-color: #f8fbfd;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
            scroll-snap-align: start;
            min-width: 200px; /* 아이템 최소 너비 */
            position: relative; /* 제목 위치 지정을 위해 */
            aspect-ratio: 4/3; /* 이미지 비율 유지 (예: 4:3) */
            display: flex; /* flexbox 사용하여 이미지/제목 배치 */
            flex-direction: column;
            justify-content: flex-end; /* 제목이 아래로 가도록 */
        }
        .public-design-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .public-design-item img {
            width: 100%;
            height: 100%; /* 부모 높이에 맞춤 */
            object-fit: cover;
            display: block;
            position: absolute; /* 제목 아래에 깔리도록 */
            top: 0;
            left: 0;
            z-index: 1; /* 제목보다 아래 */
            border-radius: 8px; /* 부모 border-radius 상속 */
        }
        .public-design-item .content-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            padding: 15px;
            background: linear-gradient(to top, rgba(0,0,0,0.7), rgba(0,0,0,0)); /* 하단 그라데이션 */
            color: white;
            z-index: 2; /* 이미지보다 위 */
            text-align: left;
            border-bottom-left-radius: 8px;
            border-bottom-right-radius: 8px;
        }
        .public-design-item .title {
            font-size: 1em; /* 폰트 크기 조정 */
            font-weight: bold;
            line-height: 1.4;
            max-height: 2.8em; /* 두 줄까지 표시 */
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            margin-bottom: 5px;
        }
        .public-design-item .subtitle { /* 필요하다면 부가 설명 추가 가능 */
            font-size: 0.8em;
            color: rgba(255,255,255,0.8);
            margin-top: 5px;
        }


        .scroll-arrow {
            position: absolute;
            right: 0;
            top: 50%;
            transform: translateY(-50%);
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2em;
            cursor: pointer;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            transition: background-color 0.3s, transform 0.2s;
            z-index: 10;
        }
        .scroll-arrow:hover {
            background-color: #0056b3;
            transform: translateY(-50%) scale(1.05);
        }

        /* 자랑 게시판 배너 스타일 - 깔끔하게 변경 */
        .showcase-banner {
            display: block;
            background-color: #f0f8ff; /* 배경색 변경 (옅은 파란색) */
            border: 1px solid #d0e0ff; /* 테두리 추가 */
            color: #333;
            padding: 40px 30px;
            border-radius: 12px;
            margin-top: 60px;
            margin-bottom: 40px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            text-decoration: none;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
            cursor: pointer;
            text-align: center;
        }
        .showcase-banner:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 28px rgba(0,0,0,0.15);
        }
        .showcase-banner h2 {
            font-size: 2.2em;
            margin-bottom: 15px;
            font-weight: bold;
            color: #2c3e50;
            text-shadow: none;
        }
        .showcase-banner p {
            font-size: 1.1em;
            margin-bottom: 25px;
            color: #555;
        }
        .showcase-banner .banner-button {
            background-color: #007bff;
            color: white;
            padding: 12px 28px;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: bold;
            transition: background-color 0.3s, color 0.3s;
        }
        .showcase-banner .banner-button:hover {
            background-color: #0056b3;
            color: white;
        }
        .showcase-banner .banner-button i {
            margin-left: 8px;
        }


        /* 반응형 디자인 */
        @media (max-width: 992px) {
            .main-design-banner h1 {
                font-size: 2.2em;
            }
            .main-design-banner .subtitle {
                font-size: 1.3em;
            }
            .intro-description {
                font-size: 1em;
            }
            .design-options-section {
                flex-direction: column;
                align-items: center;
            }
            .design-option-card {
                flex-basis: 100%;
                max-width: 500px;
                margin-bottom: 20px;
            }
            .public-design-item {
                flex: 0 0 calc(33.33% - 13.33px); /* 3열로 변경 */
                max-width: calc(33.33% - 13.33px);
                min-width: unset; /* 모바일에서 최소 너비 해제 */
                aspect-ratio: 16/9; /* 모바일에서 이미지 비율 조정 */
            }
            .scroll-arrow {
                right: 10px;
            }
        }
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            .main-design-banner {
                padding: 25px 15px;
            }
            .main-design-banner h1 {
                font-size: 1.8em;
            }
            .main-design-banner .subtitle {
                font-size: 1em;
            }
            .action-buttons-section {
                flex-direction: column;
                gap: 15px;
            }
            .action-button {
                width: 100%;
                padding: 10px 15px;
                font-size: 1em;
            }
            .public-designs-section h2 {
                font-size: 1.5em;
            }
            .public-design-grid {
                flex-wrap: nowrap;
            }
            .public-design-item {
                flex: 0 0 calc(50% - 10px); /* 2열로 변경 */
                max-width: calc(50% - 10px);
                min-width: 150px;
            }
            .scroll-arrow {
                display: none;
            }
            .showcase-banner {
                padding: 25px 15px;
            }
            .showcase-banner h2 {
                font-size: 1.6em;
            }
            .showcase-banner p {
                font-size: 0.9em;
            }
            .showcase-banner .banner-button {
                padding: 10px 20px;
                font-size: 1em;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="main-design-banner">
        <h1>나만의 매장을 직접 설계하세요!</h1>
        <p class="subtitle">2D/3D 매장 도면 그리기 및 가구 배치 시뮬레이터</p>
    </div>
    <p class="intro-description">
        우리 상권분석 사이트에서 제공하는 혁신적인 2D/3D 도면 툴을 사용하여,
        누구나 쉽고 빠르게 나만의 매장 공간을 구상하고 배치할 수 있습니다.
        상권 분석 데이터와 연동하여 최적의 매장 구성을 시뮬레이션하고,
        성공적인 창업을 위한 아이디어를 시각화해보세요.
    </p>

    <div class="design-options-section">
        <div class="design-option-card">
            <h3>간편한 2D 평면도 설계 바로가기</h3>
            <div class="image-placeholder">
                <img src="../image/main_paper1.jpg" alt="2D 평면도 예시">
            </div>
            <a href="javascript:void(0);" class="goto-button">
                2D 설계 시작하기 <i class="fas fa-arrow-right"></i>
            </a>
        </div>
        <div class="design-option-card">
            <h3>다양한 3D 가구 배치 바로가기</h3>
            <div class="image-placeholder">
                <img src="../image/main_paper2.webp" alt="3D 가구 배치 예시">
            </div>
            <a href="javascript:void(0);" class="goto-button">
                3D 배치 시작하기 <i class="fas fa-arrow-right"></i>
            </a>
        </div>
    </div>

    <div class="action-buttons-section">
        <a href="javascript:void(0);" class="action-button">
            <i class="fas fa-calculator"></i> 자동 면적 & 동선 분석
        </a>
        <a href="javascript:void(0);" class="action-button">
            <i class="fas fa-folder-open"></i> 나의 도면 불러오기
        </a>
        <a href="javascript:void(0);" class="action-button">
            <i class="fas fa-info-circle"></i> 서비스 알아보기
        </a>
    </div>

    <div class="public-designs-section">
        <h2>공개된 도면 참고하기</h2>
        <div class="public-design-wrapper">
            <div class="public-design-grid" id="publicDesignGrid">
                <div class="public-design-item">
                    <img src="../image/good2d1.PNG" alt="공개 도면 1">
                    <div class="content-overlay">
                        <div class="title">모던 오피스 레이아웃</div>
                    </div>
                </div>
                <div class="public-design-item">
                    <img src="../image/good2d2.PNG" alt="공개 도면 2">
                    <div class="content-overlay">
                        <div class="title">아파트 펜트리룸 최적화</div>
                    </div>
                </div>
                <div class="public-design-item">
                    <img src="../image/good2d3.PNG" alt="공개 도면 3">
                    <div class="content-overlay">
                        <div class="title">카페 통로 효율적 동선</div>
                    </div>
                </div>
                <div class="public-design-item">
                    <img src="../image/good2d4.PNG" alt="공개 도면 4">
                    <div class="content-overlay">
                        <div class="title">패션샵 진열대 배치</div>
                    </div>
                </div>
                <div class="public-design-item">
                    <img src="../image/good2d5.PNG" alt="공개 도면 5">
                    <div class="content-overlay">
                        <div class="title">소형 음식점 주방 설계</div>
                    </div>
                </div>
                <div class="public-design-item">
                    <img src="../image/good2d1.PNG" alt="공개 도면 6">
                    <div class="content-overlay">
                        <div class="title">대형 까페 홀 최적화</div>
                    </div>
                </div>

            </div>
            <button class="scroll-arrow" id="scrollRightArrow">
                <i class="fas fa-chevron-right"></i>
            </button>
        </div>
    </div>

    <a href="showcase_board.html" class="showcase-banner">
        <h2>내가 그린 도면, 여기에서 자랑하세요!</h2>
        <p>나만의 멋진 매장 도면을 공유하고, 다른 사람들과 아이디어를 교환해보세요!</p>
        <span class="banner-button">
            도면 자랑하러 가기 <i class="fas fa-arrow-right"></i>
        </span>
    </a>

</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const publicDesignGrid = document.getElementById('publicDesignGrid');
        const scrollRightArrow = document.getElementById('scrollRightArrow');

        if (scrollRightArrow && publicDesignGrid) {
            scrollRightArrow.addEventListener('click', function() {
                // 한 칸 너비만큼 스크롤 (아이템 너비 + gap)
                // 첫 번째 아이템이 존재해야 계산 가능
                const firstItem = publicDesignGrid.querySelector('.public-design-item');
                if (firstItem) {
                    const itemWidth = firstItem.offsetWidth;
                    const gap = 20; // CSS에서 설정한 gap 값
                    publicDesignGrid.scrollBy({
                        left: itemWidth + gap,
                        behavior: 'smooth'
                    });
                }
            });

            // 스크롤 위치에 따라 화살표 가시성 조절
            const updateArrowVisibility = () => {
                if (publicDesignGrid.scrollWidth - publicDesignGrid.scrollLeft <= publicDesignGrid.clientWidth + 1) {
                    scrollRightArrow.style.display = 'none';
                } else {
                    scrollRightArrow.style.display = 'flex';
                }
            };

            publicDesignGrid.addEventListener('scroll', updateArrowVisibility);

            // 초기 로드 시 화살표 가시성 설정
            updateArrowVisibility();
            // 윈도우 리사이즈 시에도 다시 체크 (아이템 수가 적어 스크롤이 필요 없을 수도 있으므로)
            window.addEventListener('resize', updateArrowVisibility);
        }
    });
</script>
</body>
</html>