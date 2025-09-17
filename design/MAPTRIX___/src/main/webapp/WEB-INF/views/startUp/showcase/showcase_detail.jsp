<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>게시물 상세 보기 - [상권분석사이트 이름]</title>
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
            max-width: 900px; /* 상세 페이지는 좀 더 넓게 */
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        /* 게시물 헤더 (제목, 메타 정보) */
        .detail-header {
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e0e0e0;
        }
        .detail-header h1 {
            font-size: 2em;
            color: #333;
            margin-top: 0;
            margin-bottom: 10px;
            word-break: keep-all; /* 단어 단위 줄바꿈 */
        }
        .detail-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.9em;
            color: #777;
        }
        .detail-meta .author-date {
            display: flex;
            gap: 15px;
        }
        /* 기존 좋아요 버튼 스타일 (삭제되거나 변경됨) */
        /* .detail-meta .views-likes-comments span {
            margin-left: 15px;
        } */

        /* 기타 아이콘 색상 */
        .detail-meta .views-count i,
        .detail-meta .comments-count i {
            margin-right: 5px;
            color: #999;
        }

        /* 메인 이미지 및 갤러리 */
        .image-section {
            margin-bottom: 30px;
        }
        .main-image-wrapper {
            width: 100%;
            height: 450px; /* 메인 이미지 높이 고정 */
            overflow: hidden;
            border-radius: 8px;
            margin-bottom: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .main-image-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover; /* 이미지가 잘리지 않고 채워지도록 */
            display: block;
        }
        .thumbnail-gallery {
            display: flex;
            gap: 10px;
            justify-content: center; /* 썸네일을 중앙으로 */
            flex-wrap: wrap; /* 썸네일 많아질 경우 줄바꿈 */
        }
        .thumbnail-gallery img {
            width: 90px; /* 썸네일 크기 */
            height: 90px;
            object-fit: cover;
            border-radius: 6px;
            cursor: pointer;
            border: 2px solid transparent;
            transition: border-color 0.2s, transform 0.2s;
        }
        .thumbnail-gallery img.active,
        .thumbnail-gallery img:hover {
            border-color: #007bff;
            transform: scale(1.05);
        }

        /* 해시태그 및 좋아요 버튼 컨테이너 */
        .tag-like-container {
            display: flex;
            justify-content: space-between; /* 해시태그와 좋아요 버튼을 양 끝으로 정렬 */
            align-items: center;
            margin-top: 20px;
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e0e0e0;
            flex-wrap: wrap; /* 반응형을 위해 추가 */
            gap: 10px; /* 아이템 간의 간격 */
        }

        /* 해시태그 */
        .detail-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .detail-tags span {
            background-color: #f5f0e1; /* 베이지색 */
            color: #333;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.9em;
            white-space: nowrap;
        }

        /* 좋아요 아이콘 및 숫자 스타일 (새로운 위치) */
        .likes-count-wrapper {
            cursor: pointer; /* 클릭 가능한 커서 */
            padding: 5px 10px; /* 패딩 추가 */
            border-radius: 20px; /* 둥근 모서리 */
            background-color: #f0f0f0; /* 배경색 추가 */
            transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out; /* 배경색, 텍스트색 변화 애니메이션 */
            display: inline-flex; /* 아이콘과 텍스트가 한 줄에 정렬되도록 */
            align-items: center;
            font-size: 0.9em; /* 텍스트 크기 조정 */
            color: #777; /* 기본 텍스트 색상 */
        }
        .likes-count-wrapper:hover {
            background-color: #e2e2e2; /* 호버 시 배경색 변경 */
        }
        .likes-count-wrapper i {
            margin-right: 5px;
            color: #999; /* 기본 하트 색상 */
            transition: color 0.2s ease-in-out; /* 하트 색상 변화 애니메이션 */
        }
        .likes-count-wrapper.liked { /* 좋아요 눌렀을 때 전체 영역 스타일 */
            background-color: #ffebeb; /* 더 밝은 붉은 계열 배경 */
            color: #dc3545; /* 텍스트도 빨간색으로 */
        }
        .likes-count-wrapper.liked i { /* 좋아요 눌렀을 때 하트 아이콘 색상 */
            color: #dc3545; /* 빨간색 */
        }


        /* 게시물 내용 */
        .detail-content {
            margin-bottom: 40px;
            font-size: 1.1em;
            line-height: 1.8;
            color: #444;
        }
        .detail-content p {
            margin-bottom: 1em;
        }
        .detail-content p:last-child {
            margin-bottom: 0;
        }


        /* 버튼 섹션 */
        .button-group {
            display: flex;
            justify-content: flex-end; /* 오른쪽 정렬 */
            gap: 10px;
            margin-bottom: 50px;
        }
        .button-group .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1em;
            transition: background-color 0.2s, opacity 0.2s;
            text-decoration: none; /* 링크 버튼에 적용 */
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .btn-list {
            background-color: #6c757d; /* 회색 */
            color: white;
        }
        .btn-list:hover {
            background-color: #5a6268;
        }
        .btn-edit {
            background-color: #007bff; /* 파란색 */
            color: white;
        }
        .btn-edit:hover {
            background-color: #0056b3;
        }
        .btn-delete {
            background-color: #dc3545; /* 빨간색 */
            color: white;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }

        /* 댓글 섹션 */
        .comments-section {
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        .comments-section h4 {
            font-size: 1.4em;
            color: #333;
            margin-bottom: 20px;
            border-bottom: 2px solid #007bff;
            padding-bottom: 5px;
            display: inline-block; /* 밑줄 길이 조절 */
        }
        .comment-form textarea {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            resize: vertical;
            min-height: 80px;
            font-size: 0.95em;
        }
        .comment-form button {
            background-color: #28a745; /* 초록색 */
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1em;
            float: right; /* 버튼 오른쪽 정렬 */
        }
        .comment-form button:hover {
            background-color: #218838;
        }
        .comment-list {
            clear: both; /* float 해제 */
            margin-top: 20px;
        }
        .comment-item {
            background-color: #f9f9f9;
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
        }
        .comment-author-date {
            display: flex;
            justify-content: space-between;
            font-size: 0.85em;
            color: #666;
            margin-bottom: 8px;
            border-bottom: 1px dashed #e9e9e9;
            padding-bottom: 5px;
        }
        .comment-text {
            font-size: 0.95em;
            color: #444;
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            .detail-header h1 {
                font-size: 1.6em;
            }
            .detail-meta {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
            .detail-meta .author-date,
            .detail-meta .views-likes-comments {
                width: 100%;
                justify-content: space-between;
            }
            .detail-meta .views-likes-comments span {
                margin-left: 0;
                margin-right: 15px;
            }
            .main-image-wrapper {
                height: 300px; /* 모바일에서 이미지 높이 줄임 */
            }
            .thumbnail-gallery img {
                width: 70px;
                height: 70px;
            }
            .button-group {
                flex-direction: column;
                align-items: stretch; /* 버튼 가로로 가득 차게 */
            }
            .button-group .btn {
                width: 100%;
            }
            .comment-form textarea {
                width: 100%;
                box-sizing: border-box; /* 패딩, 보더 포함하여 너비 계산 */
            }
            .comment-form button {
                width: 100%;
                float: none;
            }
            .tag-like-container {
                flex-direction: column; /* 모바일에서 세로로 정렬 */
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="detail-header">
        <h1>유동인구 많은 역세권, 15평 미니 카페 창업 도면</h1>
        <div class="detail-meta">
            <div class="author-date">
                <span><i class="fas fa-user"></i> 김도면</span>
                <span><i class="fas fa-clock"></i> 2024-07-14</span>
            </div>
            <div class="views-likes-comments">
                <span class="views-count"><i class="fas fa-eye"></i> 12,500</span>
                <span class="comments-count"><i class="fas fa-comment"></i> 480</span>
            </div>
        </div>
    </div>

    <div class="image-section">
        <div class="main-image-wrapper">
            <img id="mainImage" src="../image/showcase1.PNG" alt="메인 매장 이미지">
        </div>
        <div class="thumbnail-gallery">
            <img src="../image/showcase1.PNG" alt="썸네일 1" class="active" onclick="changeMainImage(this)">
            <img src="../image/showcase1-1.PNG" alt="썸네일 2" onclick="changeMainImage(this)">
            <img src="../image/showcase1-2.PNG" alt="썸네일 3" onclick="changeMainImage(this)">
        </div>
    </div>

    <div class="tag-like-container">
        <div class="detail-tags">
            <span>#역세권</span>
            <span>#15평</span>
            <span>#카페창업</span>
            <span>#소형매장</span>
            <span>#모던인테리어</span>
            <span>#효율적배치</span>
        </div>
        <span class="likes-count-wrapper" id="likesCountWrapper">
            <i class="fas fa-heart"></i> <span id="likesCount">4,120</span>
        </span>
    </div>

    <div class="detail-content">
        <p>
            안녕하세요! 이번에 유동인구가 많은 역세권에 미니 카페를 창업하면서 설계한 도면을 공유합니다.
            총 15평 규모로, 공간 활용을 극대화하고 고객 동선을 효율적으로 설계하는 데 중점을 두었습니다.
        </p>
        <p>
            내부는 테이크아웃 손님을 위한 카운터 공간과 소규모 착석이 가능한 바 테이블, 그리고 아늑한 2인 테이블 3개로 구성했습니다.
            주방은 최소한의 공간에서 최적의 작업 효율이 나올 수 있도록 'ㄷ'자 형태로 배치하였고, 재료 보관과 기물 관리가 용이하도록 수납공간을 충분히 확보했습니다.
        </p>
        <p>
            특히, 역세권이라는 특성을 고려하여 출퇴근 시간대에 손님들이 빠르게 주문하고 나갈 수 있도록 카운터와 픽업대를 분리했습니다.
            인테리어는 깔끔하고 모던한 느낌을 주면서도, 우드 톤을 사용하여 따뜻하고 편안한 분위기를 연출했습니다.
        </p>
        <p>
            도면을 보시고 피드백이나 더 좋은 아이디어가 있으시면 댓글로 자유롭게 남겨주세요!
            창업 준비하시는 모든 분들께 도움이 되셨으면 좋겠습니다. 감사합니다.
        </p>
    </div>

    <div class="button-group">
        <a href="showcase_board.html" class="btn btn-list">목록으로</a>
        <button class="btn btn-edit">수정</button>
        <button class="btn btn-delete">삭제</button>
    </div>

    <div class="comments-section">
        <h4>댓글 (3)</h4>
        <div class="comment-form">
            <textarea placeholder="댓글을 입력하세요..."></textarea>
            <button>댓글 작성</button>
        </div>
        <div class="comment-list">
            <div class="comment-item">
                <div class="comment-author-date">
                    <span>김상권 전문가</span>
                    <span>2024-07-14 10:30</span>
                </div>
                <p class="comment-text">도면 정말 깔끔하고 효율적으로 잘 만드셨네요! 역세권 카페에 딱 맞는 구조인 것 같습니다.</p>
            </div>
            <div class="comment-item">
                <div class="comment-author-date">
                    <span>이창업준비생</span>
                    <span>2024-07-14 11:15</span>
                </div>
                <p class="comment-text">저도 작은 카페 준비 중인데 큰 도움이 됐습니다. 주방 동선 아이디어가 특히 좋네요!</p>
            </div>
            <div class="comment-item">
                <div class="comment-author-date">
                    <span>박디자인</span>
                    <span>2024-07-14 14:00</span>
                </div>
                <p class="comment-text">3D 시뮬레이션까지 있으면 더 좋을 것 같아요! 좋은 자료 감사합니다.</p>
            </div>
        </div>
    </div>
</div>

<script>
    // 썸네일 이미지 변경 함수
    function changeMainImage(thumbnail) {
        const mainImage = document.getElementById('mainImage');
        mainImage.src = thumbnail.src;

        const thumbnails = document.querySelectorAll('.thumbnail-gallery img');
        thumbnails.forEach(img => img.classList.remove('active'));
        thumbnail.classList.add('active');
    }

    // 좋아요 토글 기능
    let isLiked = false; // 좋아요 상태를 저장하는 변수 (페이지 로드 시 초기화됨)

    document.addEventListener('DOMContentLoaded', () => {
        // 첫 번째 썸네일을 active 상태로 설정
        const firstThumbnail = document.querySelector('.thumbnail-gallery img:first-child');
        if (firstThumbnail) {
            firstThumbnail.classList.add('active');
        }

        // 좋아요 버튼 클릭 이벤트 리스너 추가
        const likesCountWrapper = document.getElementById('likesCountWrapper');
        if (likesCountWrapper) {
            likesCountWrapper.addEventListener('click', toggleLike);
        }
    });

    function toggleLike() {
        const likesCountSpan = document.getElementById('likesCount');
        const likesCountWrapper = document.getElementById('likesCountWrapper');

        // 현재 좋아요 수 파싱 (콤마 제거 후 숫자로 변환)
        let currentLikes = parseInt(likesCountSpan.innerText.replace(/,/g, ''));

        if (isLiked) {
            // 이미 좋아요를 눌렀다면 좋아요 취소
            currentLikes--;
            likesCountWrapper.classList.remove('liked');
        } else {
            // 좋아요를 누르지 않았다면 좋아요 추가
            currentLikes++;
            likesCountWrapper.classList.add('liked');
        }

        // 좋아요 상태 반전
        isLiked = !isLiked;

        // 숫자 업데이트 (천 단위 콤마 추가)
        likesCountSpan.innerText = currentLikes.toLocaleString();
    }
</script>
</body>
</html>