<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>멘토링 · 컨설팅 · 교육 상세 보기</title>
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
            max-width: 900px; /* 상세 페이지는 게시판보다 약간 좁게 설정 */
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            font-size: 2.2em;
            font-weight: bold;
        }

        /* 상세 게시물 헤더 (제목, 메타 정보) */
        .detail-header {
            border-bottom: 1px solid #eee;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .detail-header h2 {
            color: #007bff;
            font-size: 1.8em;
            margin-top: 0;
            margin-bottom: 10px;
            line-height: 1.4;
        }
        .detail-meta {
            font-size: 0.9em;
            color: #888;
            display: flex;
            justify-content: flex-end; /* 우측 정렬 */
            gap: 15px; /* 간격 */
        }
        .detail-meta span {
            display: inline-flex;
            align-items: center;
        }
        .detail-meta i {
            margin-right: 5px;
            color: #b0b0b0;
        }

        /* 상세 게시물 이미지 */
        .detail-image {
            width: 100%;
            max-height: 400px; /* 이미지 최대 높이 제한 */
            overflow: hidden;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }
        .detail-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        /* 상세 게시물 내용 */
        .detail-content {
            font-size: 1.1em;
            line-height: 1.8;
            color: #444;
            margin-bottom: 40px;
        }
        .detail-content h4 {
            color: #333;
            margin-top: 30px;
            margin-bottom: 15px;
            font-size: 1.2em;
            border-left: 4px solid #007bff;
            padding-left: 10px;
        }
        .detail-content ul {
            list-style: disc;
            padding-left: 25px;
            margin-bottom: 20px;
        }
        .detail-content ol {
            list-style: decimal;
            padding-left: 25px;
            margin-bottom: 20px;
        }
        .detail-content li {
            margin-bottom: 8px;
        }

        /* 신청 버튼 영역 */
        .apply-section {
            text-align: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #eee;
        }
        .apply-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background-color: #28a745;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s, transform 0.2s;
            box-shadow: 0 4px 10px rgba(40,167,69,0.2);
        }
        .apply-button:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }
        /* 기능 제거로 closed 클래스는 사용되지 않음
        .apply-button.closed {
            background-color: #dc3545;
            cursor: not-allowed;
            box-shadow: 0 4px 10px rgba(220,53,69,0.2);
        }
        .apply-button.closed:hover {
            background-color: #c82333;
            transform: none;
        }
        */

        /* 하단 내비게이션 버튼 */
        .nav-buttons {
            display: flex;
            justify-content: space-between;
            margin-top: 50px;
            padding-top: 30px;
            border-top: 1px solid #eee;
        }
        .nav-buttons a {
            flex: 1; /* 동일 너비 */
            text-align: center;
            padding: 12px 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            text-decoration: none;
            color: #555;
            transition: background-color 0.3s, color 0.3s, border-color 0.3s;
            margin: 0 5px; /* 버튼 간격 */
        }
        .nav-buttons a:first-child { margin-left: 0; }
        .nav-buttons a:last-child { margin-right: 0; }

        .nav-buttons a:hover {
            background-color: #f0f0f0;
            color: #000;
            border-color: #999;
        }
        .nav-buttons a.list-button {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }
        .nav-buttons a.list-button:hover {
            background-color: #0056b3;
            border-color: #0056b3;
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
            .detail-header h2 {
                font-size: 1.5em;
            }
            .detail-meta {
                flex-direction: column;
                align-items: flex-end;
                gap: 5px;
            }
            .apply-button {
                width: 100%;
                box-sizing: border-box;
            }
            .nav-buttons {
                flex-direction: column;
            }
            .nav-buttons a {
                margin: 5px 0;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>상세 게시물</h1>

    <div class="detail-header">
        <h2>2025년 초기창업패키지 사업 공고 및 신청 안내</h2>
        <div class="detail-meta">
            <span><i class="fas fa-tag"></i> 지원사업</span>
            <span><i class="fas fa-calendar-alt"></i> 2025.07.14</span>
            <span><i class="fas fa-eye"></i> 1234</span>
        </div>
    </div>

    <div class="detail-image">
        <img src="../image/first_package.jpg" alt="게시물 대표 이미지">
    </div>

    <div class="detail-content">
        <p>
            혁신적인 아이디어를 가진 초기 스타트업을 위한 사업화 자금, 멘토링, 보육 공간 등을 지원하는 프로그램입니다.
            본 사업은 초기 창업 기업의 안정적인 성장을 돕고, 성공적인 비즈니스 모델 구축을 지원하기 위해 마련되었습니다.
        </p>

        <h4>✨ 지원 대상</h4>
        <ul>
            <li>창업 3년 미만의 초기 기업 또는 예비 창업가</li>
            <li>혁신적인 기술 또는 비즈니스 아이디어를 보유한 자</li>
            <li>성장 가능성이 높은 사업 아이템을 보유한 자</li>
        </ul>

        <h4>🗓️ 신청 기간 및 방법</h4>
        <p>
            신청 기간은 <strong>2025년 7월 1일부터 2025년 7월 31일</strong>까지 입니다.
            신청은 온라인 시스템을 통해서만 가능하며, 상세한 신청 양식 및 필요 서류는 아래 버튼을 통해 접속하여 확인해주세요.
        </p>

        <h4>💰 지원 내용</h4>
        <ol>
            <li><strong>사업화 자금 지원:</strong> 최대 7천만 원 (사업 계획 평가에 따라 차등 지급)</li>
            <li><strong>전문 멘토링:</strong> 분야별 전문가 1:1 멘토링 제공 (총 10회)</li>
            <li><strong>보육 공간 지원:</strong> 지정된 창업보육센터 입주 지원</li>
            <li><strong>네트워킹:</strong> 투자자 및 선배 기업과의 교류 기회 제공</li>
            <li><strong>교육 프로그램:</strong> 창업 역량 강화를 위한 전문 교육 워크샵 참여 기회 제공</li>
        </ol>

        <p>
            문의사항은 사업 담당자에게 직접 연락하시거나, 게시판 Q&A를 이용해주시기 바랍니다.
            여러분의 성공적인 창업을 진심으로 응원합니다!
        </p>
    </div>

    <div class="apply-section">
        <a href="javascript:void(0);" class="apply-button">
            온라인 신청하기 <i class="fas fa-external-link-alt"></i>
        </a>
    </div>

    <div class="nav-buttons">
        <a href="#"><i class="fas fa-chevron-left"></i> 이전 게시물</a>
        <a href="mentoring_board.html" class="list-button"><i class="fas fa-list"></i> 목록</a>
        <a href="#">다음 게시물 <i class="fas fa-chevron-right"></i></a>
    </div>
</div>

</body>
</html>