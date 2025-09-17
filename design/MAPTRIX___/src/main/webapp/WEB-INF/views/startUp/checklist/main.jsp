<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>창업 행정절차 메인</title>
    <style>
        body {
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif; /* 한글 폰트 적용 */
            margin: 0; /* 기본 마진 제거 */
            padding: 20px;
            background-color: #f4f4f4;
            color: #333;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px; /* 패딩 증가 */
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1); /* 그림자 강화 */
        }
        h1 {
            color: #0056b3;
            text-align: center;
            margin-bottom: 40px; /* 제목 아래 간격 증가 */
            font-size: 2em; /* 제목 글자 크기 증가 */
            font-weight: bold;
        }

        /* 체크리스트 항목 컨테이너 */
        .flow-container {
            display: flex;
            justify-content: center; /* 항목들을 중앙에 배치 */
            flex-wrap: wrap; /* 작은 화면에서 줄바꿈 허용 */
            gap: 20px; /* 항목 간의 간격 */
            margin-bottom: 50px; /* 배너와의 간격 */
        }

        /* 각 체크리스트 항목 스타일 */
        .flow-item {
            flex: 1; /* 남은 공간을 균등하게 차지 */
            min-width: 200px; /* 최소 너비 설정 */
            max-width: 280px; /* 최대 너비 설정 */
            height: 200px; /* 높이 고정 */
            background-color: #e9f5ff; /* 연한 파란색 배경 */
            border-radius: 8px;
            padding: 25px; /* 내부 패딩 증가 */
            box-shadow: 0 2px 8px rgba(0,0,0,0.08); /* 은은한 그림자 */
            display: flex;
            flex-direction: column;
            justify-content: space-between; /* 내용 상하 정렬 */
            align-items: flex-start; /* 텍스트 좌측 정렬 */
            text-decoration: none; /* 링크 밑줄 제거 */
            color: #333; /* 텍스트 색상 */
            transition: transform 0.3s ease, box-shadow 0.3s ease; /* 호버 효과 트랜지션 */
        }

        .flow-item:hover {
            transform: translateY(-8px); /* 호버 시 약간 위로 이동 */
            box-shadow: 0 6px 16px rgba(0,0,0,0.15); /* 호버 시 그림자 강화 */
        }

        .flow-item h3 {
            color: #0056b3; /* 진한 파란색 제목 */
            font-size: 1.3em; /* 제목 글자 크기 */
            margin-top: 0; /* 상단 마진 제거 */
            margin-bottom: 15px; /* 제목 아래 간격 */
            font-weight: bold;
        }

        .flow-item p {
            font-size: 0.9em; /* 설명 글자 크기 */
            line-height: 1.5;
            color: #555; /* 설명 텍스트 색상 */
            margin-bottom: 20px; /* "자세히 보기" 버튼과의 간격 */
            text-align: left; /* 설명 텍스트 왼쪽 정렬 */
            flex-grow: 1; /* 설명이 남은 공간을 차지하여 버튼이 하단에 붙도록 함 */
        }

        /* "자세히 보기" 버튼 스타일 */
        .flow-item .detail-btn {
            display: inline-block; /* 버튼으로 보이도록 */
            background-color: #007bff; /* 파란색 배경 */
            color: white; /* 흰색 텍스트 */
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none; /* 버튼 링크 밑줄 제거 */
            font-size: 0.85em;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .flow-item .detail-btn:hover {
            background-color: #0056b3; /* 호버 시 색상 변경 */
        }

        /* 멘토링 배너 섹션 */
        .banner-section-link {
            display: block;
            text-decoration: none;
            color: inherit;
            margin-top: 50px; /* 상단 간격 조절 */
            border-radius: 8px;
            overflow: hidden; /* 이미지 오버플로우 방지 */
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin-bottom: 30px; /* 다음 배너와의 간격 */
        }

        .banner-section {
            background-image: url("../image/consulting2.jpg"); /* 이미지 경로*/
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            color: white;
            padding: 40px 30px; /* 패딩 증가 */
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.6); /* 그림자 부드럽게 */
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            border-radius: 8px;
        }

        .banner-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.45); /* 오버레이 색상 및 투명도 조절 */
            border-radius: 8px;
            z-index: 1;
        }

        .banner-section h2, .banner-section p {
            position: relative;
            z-index: 2;
            text-align: center;
        }

        .banner-section h2 {
            margin-top: 0;
            margin-bottom: 10px; /* 간격 조절 */
            color: white;
            font-size: 1.8em; /* 글자 크기 증가 */
            font-weight: bold;
        }
        .banner-section p {
            font-size: 1.1em; /* 글자 크기 증가 */
            margin-bottom: 0;
            line-height: 1.4;
        }

        .banner-section-link:hover .banner-section {
            transform: scale(1.01);
            transition: transform 0.3s ease;
        }

        /* 새로 추가된 창업 역량 테스트 배너 섹션 */
        .test-banner-link {
            display: block;
            text-decoration: none;
            color: inherit;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            background-color: #2E64FE; /* 푸른색 계열 배경 */
            text-align: center;
            padding: 30px 20px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .test-banner-link:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.15);
        }

        .test-banner-link h2 {
            color: white;
            font-size: 1.8em;
            margin-top: 0;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .test-banner-link p {
            color: white;
            font-size: 1.1em;
            margin-bottom: 20px;
            line-height: 1.4;
        }

        .test-banner-link .start-btn {
            display: inline-block;
            background-color: #6a1b9a; /* 보라색 버튼 */
            color: white;
            padding: 12px 30px;
            border-radius: 25px; /* 둥근 버튼 */
            text-decoration: none;
            font-size: 1em;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .test-banner-link .start-btn:hover {
            background-color: #4a148c;
        }


        /* 반응형 디자인 */
        @media (max-width: 992px) {
            .flow-item {
                max-width: calc(50% - 20px); /* 2개씩 배치 */
            }
        }
        @media (max-width: 600px) {
            .flow-item {
                max-width: 100%; /* 1개씩 배치 */
            }
            .flow-item, .banner-section-link, .test-banner-link {
                padding-left: 15px;
                padding-right: 15px;
            }
            .banner-section h2, .test-banner-link h2 {
                font-size: 1.5em;
            }
            .banner-section p, .test-banner-link p {
                font-size: 1em;
            }
            .test-banner-link .start-btn {
                padding: 10px 25px;
                font-size: 0.9em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>창업 행정절차 체크리스트</h1>

        <div class="flow-container">
            <a href="#plan-detail" class="flow-item">
                <h3>사업계획 수립</h3>
                <p>사업 아이템 선정, 시장 조사, 비즈니스 모델 구체화 등 창업의 기초를 다집니다.</p>
                <span class="detail-btn">자세히 보기</span>
            </a>
            <a href="#registration-detail" class="flow-item">
                <h3>법인/개인사업자 등록</h3>
                <p>사업자 유형을 결정하고, 필요한 서류를 준비하여 사업자 등록을 완료합니다.</p>
                <span class="detail-btn">자세히 보기</span>
            </a>
            <a href="#finance-detail" class="flow-item">
                <h3>사업자 통장 개설 및 자금 조달</h3>
                <p>사업용 통장을 개설하고, 정부 지원금, 대출 등 자금 확보 방안을 모색합니다.</p>
                <span class="detail-btn">자세히 보기</span>
            </a>
            <a href="#operation-detail" class="flow-item">
                <h3>사업장 준비 및 인허가</h3>
                <p>사업장 확보, 인테리어, 필요한 각종 인허가 및 신고 절차를 진행합니다.</p>
                <span class="detail-btn">자세히 보기</span>
            </a>
        </div>

        <a href="list.html" class="banner-section-link">
            <div class="banner-section">
                <h2>멘토링 * 컨설팅 * 교육 게시판</h2>
                <p>성공적인 창업을 위한 전문가 멘토링 및 컨설팅 정보를 찾아보세요.</p>
            </div>
        </a>

        <a href="test.html" class="test-banner-link">
            <h2>간단 창업 역량 테스트</h2>
            <p>예비창업자의 창업 준비상태를 알아보기 위한 간단한 창업역량 테스트입니다.</p>
            <span class="start-btn">테스트 시작</span>
        </a>

    </div>
</body>
</html>