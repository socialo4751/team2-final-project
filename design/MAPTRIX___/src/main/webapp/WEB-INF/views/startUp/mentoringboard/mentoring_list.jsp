<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>멘토링 · 컨설팅 · 교육 게시판</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f7fc;
            color: #333;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 40px;
            font-size: 2.2em;
            font-weight: bold;
        }

        /* 검색 및 필터링 영역 */
        .search-filter-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap; /* 작은 화면에서 줄바꿈 */
            gap: 15px;
            margin-bottom: 30px;
            padding: 20px;
            background-color: #f8fbfc;
            border: 1px solid #e0e6ed;
            border-radius: 8px;
        }
        .search-bar {
            flex-grow: 1;
            display: flex;
            gap: 10px;
        }
        .search-bar input[type="text"] {
            flex-grow: 1;
            padding: 12px 18px;
            border: 1px solid #ccd3db;
            border-radius: 6px;
            font-size: 1em;
            outline: none;
            transition: border-color 0.3s;
        }
        .search-bar input[type="text"]:focus {
            border-color: #007bff;
        }
        .search-bar button {
            background-color: #007bff;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 6px;
            font-size: 1em;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .search-bar button:hover {
            background-color: #0056b3;
        }
        .filter-dropdown select {
            padding: 12px 18px;
            border: 1px solid #ccd3db;
            border-radius: 6px;
            font-size: 1em;
            background-color: white;
            cursor: pointer;
            outline: none;
        }

        /* 게시물 목록 스타일 */
        .board-list {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); /* 반응형 그리드 */
            gap: 25px;
        }
        .board-item {
            background-color: #fff;
            border: 1px solid #e0e6ed;
            border-radius: 10px;
            /* padding: 25px; 이 부분 제거 - 이미지 때문에 */
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow: hidden; /* 이미지 모서리 둥글게 */
        }
        .board-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        /* 게시물 이미지 스타일 */
        .board-item-image {
            width: 100%;
            height: 180px; /* 이미지 높이 고정 */
            overflow: hidden; /* 이미지가 넘치면 숨김 */
            border-top-left-radius: 10px;
            border-top-right-radius: 10px;
            margin-bottom: 20px; /* 이미지와 내용 간격 */
        }
        .board-item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover; /* 이미지를 비율 유지하며 채움 */
            display: block;
        }

        /* 게시물 내용 스타일 */
        .board-item-content {
            padding: 0 25px 25px; /* 이미지 제외한 내용에 패딩 적용 */
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            flex-grow: 1; /* 내용이 남은 공간을 차지하도록 */
        }

        .board-item h3 {
            color: #007bff;
            margin-top: 0;
            margin-bottom: 10px; /* 제목과 메타 정보 간격 조절 */
            font-size: 1.3em;
            line-height: 1.4;
        }
        .board-item p {
            font-size: 0.95em;
            color: #555;
            line-height: 1.6;
            margin-bottom: 20px;
            flex-grow: 1; /* 내용이 길어지면 공간 확보 */
        }
        .item-meta {
            font-size: 0.9em; /* 폰트 크기 약간 키움 */
            color: #888;
            margin-bottom: 15px;
        }
        .item-meta strong { /* 굵은 글씨 스타일 */
            font-weight: bold;
            color: #555; /* 굵은 글씨 색상 */
        }
        .item-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }
        .item-actions .action-button {
            background-color: #28a745;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 0.9em;
            text-decoration: none; /* <a> 태그 스타일 제거 */
            transition: background-color 0.3s;
        }
        .item-actions .action-button:hover {
            background-color: #218838;
        }

        /* 마감된 게시물 버튼 스타일 */
        .item-actions .action-button.closed {
            background-color: #dc3545; /* 빨간색 */
            cursor: not-allowed;
            /* pointer-events: none; /* 클릭 비활성화 (JavaScript에서 처리) */
        }
        .item-actions .action-button.closed:hover {
            background-color: #c82333;
        }

        /* 즐겨찾기 버튼 스타일 */
        .favorite-button {
            background: none;
            border: none;
            color: #ccc;
            font-size: 1.5em;
            cursor: pointer;
            transition: color 0.3s;
        }
        /* 즐겨찾기 활성화 시 (JavaScript로 클래스 토글) */
        .favorite-button.active {
            color: #ffc107; /* 별 색상 */
        }
        .favorite-button:hover {
            color: #ffd700;
        }

        /* 페이지네이션 (간단한 예시) */
        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 40px;
            gap: 10px;
        }
        .pagination a {
            text-decoration: none;
            color: #007bff;
            padding: 10px 15px;
            border: 1px solid #007bff;
            border-radius: 5px;
            transition: background-color 0.3s, color 0.3s;
        }
        .pagination a.active, .pagination a:hover {
            background-color: #007bff;
            color: white;
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .search-filter-section {
                flex-direction: column;
                align-items: stretch;
            }
            .search-bar {
                width: 100%;
            }
            .filter-dropdown {
                width: 100%;
            }
            .search-bar input[type="text"],
            .search-bar button,
            .filter-dropdown select {
                width: 100%;
                box-sizing: border-box; /* 패딩, 보더 포함 너비 계산 */
            }
            .search-bar {
                flex-direction: column;
                gap: 10px;
            }
            .board-list {
                grid-template-columns: 1fr; /* 한 줄에 하나씩 */
            }
            .board-item-image {
                height: 150px; /* 모바일에서 이미지 높이 조절 */
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>멘토링 · 컨설팅 · 교육 게시판</h1>

    <div class="search-filter-section">
        <div class="search-bar">
            <input type="text" placeholder="키워드를 입력하여 검색하세요 (예: 창업지원금, 마케팅, 법률)">
            <button><i class="fas fa-search"></i> 검색</button>
        </div>
        <div class="filter-dropdown">
            <select>
                <option value="">전체 카테고리</option>
                <option value="mentoring">멘토링</option>
                <option value="consulting">컨설팅</option>
                <option value="education">교육</option>
                <option value="support-program">지원사업</option>
                <option value="legal">법률지원</option>
            </select>
        </div>
    </div>

    <div class="board-list">
        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/first_package.jpg" alt="사업 공고 이미지">
            </div>
            <div class="board-item-content">
                <h3>2025년 초기창업패키지 사업 공고 및 신청 안내</h3>
                <div class="item-meta" data-category="지원사업" data-end-date="2025-07-31">
                     <strong>지원사업</strong> | 신청 마감: <strong>2025.07.31</strong>
                </div>
                <p>혁신적인 아이디어를 가진 초기 스타트업을 위한 사업화 자금, 멘토링, 보육 공간 등을 지원합니다. 지금 바로 신청하세요!</p>
                <div class="item-actions">
                    <a href="detail_page.html?id=1" class="action-button" data-id="1">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/workshop.jpg" alt="교육 워크샵 이미지">
            </div>
            <div class="board-item-content">
                <h3>스타트업 브랜딩 전략 워크샵 (온라인)</h3>
                <div class="item-meta" data-category="교육" data-end-date="2025-08-12">
                     <strong>교육</strong> | 신청 마감: <strong>2025.08.12</strong>
                </div>
                <p>우리 브랜드의 가치를 높이는 실전 브랜딩 전략을 배울 수 있는 온라인 워크샵입니다. 아이덴티티 구축부터 마케팅까지!</p>
                <div class="item-actions">
                    <a href="detail_page.html?id=2" class="action-button" data-id="2">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/mentoring_it.jpg" alt="멘토링 프로그램 이미지">
            </div>
            <div class="board-item-content">
                <h3>선배 창업가 멘토링 프로그램 (IT/서비스 분야)</h3>
                <div class="item-meta" data-category="멘토링" data-end-date="2025-07-20">
                     <strong>멘토링</strong> | 신청 마감: <strong>2025.07.20</strong>
                </div>
                <p>성공적인 IT/서비스 창업 경험을 가진 선배 멘토와 연결되어 실질적인 조언과 노하우를 얻을 수 있는 기회입니다.</p>
                <div class="item-actions">
                    <a href="detail_page.html?id=3" class="action-button" data-id="3">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/k-grobal.png" alt="멘토링 프로그램 이미지">
            </div>
            <div class="board-item-content">
                <h3>26기 참여 멘티 서류 합격자 발표 및 심사 일정 안내</h3>
                <div class="item-meta" data-category="멘토링" data-end-date="2025-07-20">
                    <strong>멘토링</strong> | 신청 마감: <strong>2025.07.20</strong>
                </div>
                <p>멘토링 프로그램 안내, 동문 우수사례 발표, 멘티 선정증서 수여 및 매칭 결과 발표,
                    창업 특강까지!</p>
                <div class="item-actions">
                    <a href="detail_page.html?id=4" class="action-button" data-id="4">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/k-ict.jpg" alt="멘토링 프로그램 이미지">
            </div>
            <div class="board-item-content">
                <h3>선택형 멘토링 확대 운영 안내 (전담 멘티)</h3>
                <div class="item-meta" data-category="멘토링" data-end-date="2025-03-20">
                    <strong>멘토링</strong> | 신청 마감: <strong>2025.07.20</strong>
                </div>
                <p>멘티 기업들의 지속적인 스케일업 지원 및 역량 강화를 위하여 전 기수 대상으로 선택형 멘토링을 확대 운영합니다.
                    </p>
                <div class="item-actions">
                    <a href="detail_page.html?id=5" class="action-button" data-id="5">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

        <div class="board-item">
            <div class="board-item-image">
                <img src="../image/free_consulting.jpg" alt="컨설팅 이미지">
            </div>
            <div class="board-item-content">
                <h3>창업자를 위한 세무/회계 기초 컨설팅 (무료)</h3>
                <div class="item-meta" data-category="컨설팅" data-end-date="2024-12-31">
                    <strong>컨설팅</strong> | 신청 마감: <strong>2024.12.31</strong>  </div>
                <p>창업 초기 단계에서 가장 중요한 세무 및 회계 기본 지식을 전문가에게 1:1로 문의하고 상담받으세요. 비용 부담 없이!</p>
                <div class="item-actions">
                    <a href="detail_page.html?id=6" class="action-button" data-id="6">신청하기 <i class="fas fa-external-link-alt"></i></a>
                    <button class="favorite-button"><i class="far fa-star"></i></button>
                </div>
            </div>
        </div>

    </div>

    <div class="pagination">
        <a href="#" class="active">1</a>
        <a href="#">2</a>
        <a href="#">&raquo;</a>
    </div>
</div>

<script>
    // 즐겨찾기 버튼 클릭 시 별 아이콘을 채워진 별로 바꾸는 토글 기능
    document.querySelectorAll('.favorite-button').forEach(button => {
        button.addEventListener('click', () => {
            const icon = button.querySelector('i');
            icon.classList.toggle('far'); // 빈 별
            icon.classList.toggle('fas'); // 채워진 별
            button.classList.toggle('active'); // CSS 색상 변경용 클래스
            console.log('즐겨찾기 버튼 클릭!');
            // 여기에 서버로 즐겨찾기 상태를 저장하는 AJAX 요청 등을 추가합니다.
        });
    });

    // 검색 버튼 클릭 시 (실제 검색 로직은 백엔드 및 JS 필요)
    document.querySelector('.search-bar button').addEventListener('click', () => {
        const keyword = document.querySelector('.search-bar input[type="text"]').value;
        console.log('검색 키워드:', keyword);
        alert(`"${keyword}" (으)로 검색합니다. (실제 검색 기능은 구현되지 않았습니다)`);
    });

    // 필터 드롭다운 변경 시 (실제 필터링 로직은 백엔드 및 JS 필요)
    document.querySelector('.filter-dropdown select').addEventListener('change', (event) => {
        const category = event.target.value;
        console.log('선택된 카테고리:', category);
        alert(`카테고리 "${category}" (으)로 필터링합니다. (실제 필터링 기능은 구현되지 않았습니다)`);
    });

    // --- 마감일 체크 및 버튼 변경 스크립트 ---
    document.addEventListener('DOMContentLoaded', () => {
        const today = new Date(); // 현재 날짜
        today.setHours(0, 0, 0, 0); // 시간을 00:00:00으로 설정하여 날짜만 비교

        document.querySelectorAll('.board-item').forEach(item => {
            const endDateElement = item.querySelector('.item-meta');
            const endDateStr = endDateElement.dataset.endDate; // data-end-date 속성에서 마감일 가져오기

            if (endDateStr) {
                const endDate = new Date(endDateStr);
                endDate.setHours(23, 59, 59, 999); // 마감일의 마지막 시간으로 설정

                if (endDate < today) { // 마감일이 현재 날짜보다 이전이면
                    const applyButton = item.querySelector('.action-button');
                    if (applyButton) {
                        applyButton.classList.add('closed'); // 빨간 버튼 스타일 적용
                        applyButton.textContent = '접수 마감'; // 텍스트 변경
                    }
                }
            }
        });
    });
    // --- 마감일 체크 및 버튼 변경 스크립트 끝 ---
</script>
</body>
</html>