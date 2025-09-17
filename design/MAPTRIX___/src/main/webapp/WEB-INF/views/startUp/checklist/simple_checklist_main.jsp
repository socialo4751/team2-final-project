<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>간단 창업 역량 테스트</title>
    <style>
        body {
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
            color: #333;
        }
        .container {
            max-width: 1000px; /* 메인 콘텐츠 폭 조정 */
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h1 {
            color: #0056b3;
            text-align: center;
            margin-bottom: 40px;
            font-size: 2em;
            font-weight: bold;
        }

        /* 메인 배너 스타일 (image_db295c.png 참고) */
        .main-test-banner {
            background-color: #2e64fe; /* 이미지의 푸른색 배경 */
            color: white;
            padding: 40px 30px;
            border-radius: 8px;
            margin-bottom: 40px;
            position: relative;
            display: flex;
            align-items: center; /* 세로 중앙 정렬 */
            overflow: hidden; /* 이미지 오버플로우 방지 */
        }

        .main-test-banner::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            /* 배경 이미지 적용 (consulting2.jpg는 회의 이미지이므로, 테스트 관련 다른 이미지가 있다면 사용하세요) */
            /* 예: background-image: url('테스트배너배경.png'); */
            background-size: cover;
            background-position: center;
            opacity: 0.2; /* 배경 이미지 투명도 조절 */
            z-index: 1;
        }

        .main-test-banner .content {
            position: relative;
            z-index: 2;
            flex-grow: 1; /* 텍스트가 공간을 최대한 차지하도록 */
            text-align: left; /* 텍스트 왼쪽 정렬 */
            padding-right: 20px; /* 이미지와의 간격 */
        }

        /* 가로선 스타일 */
        .main-test-banner hr {
            border: none;
            border-top: 1px solid rgba(255, 255, 255, 0.5); /* 흰색 투명한 선 */
            margin: 15px 0; /* 위아래 여백 */
            width: 100%; /* 너비 100% */
        }

        .main-test-banner .illustration {
            position: relative;
            z-index: 2;
            width: 250px; /* 이미지 크기 조절 */
            flex-shrink: 0; /* 줄어들지 않도록 */
        }
        .main-test-banner .illustration img {
            max-width: 100%;
            height: auto;
            display: block; /* 이미지 하단 여백 제거 */
        }

        .main-test-banner h2 {
            font-size: 2em;
            margin-top: 0;
            margin-bottom: 0; /* hr 태그와의 간격 조절을 위해 0으로 설정 */
            font-weight: bold;
        }
        .main-test-banner p {
            font-size: 1.1em;
            line-height: 1.6;
            margin-bottom: 0;
        }
        .main-test-banner .highlight {
            font-weight: bold;
            color: #ffd700; /* 노란색 강조 */
        }

        /* 섹션 공통 스타일 */
        .section {
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }
        .section h2 {
            font-size: 1.6em;
            color: #0056b3;
            margin-bottom: 20px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }
        .section h3 {
            font-size: 1.2em;
            color: #007bff;
            margin-top: 25px;
            margin-bottom: 10px;
        }
        .section p, .section ul {
            font-size: 1em;
            line-height: 1.6;
            color: #555;
            margin-bottom: 10px;
        }
        .section ul {
            list-style-type: disc;
            margin-left: 20px;
            padding-left: 0;
        }
        .section li {
            margin-bottom: 5px;
        }

        .note-text {
            font-size: 0.9em;
            color: #777;
            text-align: center;
            margin-top: 30px;
            margin-bottom: 40px;
            line-height: 1.5;
        }

        /* 테스트 시작 버튼 */
        .start-test-button-container {
            text-align: center;
            margin-top: 40px;
        }
        .start-test-button {
            display: inline-block;
            background-color: #6a1b9a; /* 보라색 버튼 */
            color: white;
            padding: 15px 40px;
            border-radius: 30px; /* 둥근 버튼 */
            text-decoration: none;
            font-size: 1.2em;
            font-weight: bold;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        .start-test-button:hover {
            background-color: #4a148c;
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .main-test-banner {
                flex-direction: column; /* 세로로 쌓이도록 변경 */
                text-align: center;
                padding: 30px 20px;
            }
            .main-test-banner .content {
                padding-right: 0;
                margin-bottom: 20px;
            }
            .main-test-banner .illustration {
                width: 200px; /* 이미지 크기 조절 */
            }
            .main-test-banner h2 {
                font-size: 1.6em;
            }
            .main-test-banner p {
                font-size: 1em;
            }
            .section {
                padding: 20px;
            }
            .section h2 {
                font-size: 1.4em;
            }
            .section h3 {
                font-size: 1.1em;
            }
            .section p, .section ul {
                font-size: 0.95em;
            }
            .start-test-button {
                padding: 12px 30px;
                font-size: 1em;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            .container {
                padding: 20px;
            }
            h1 {
                font-size: 1.8em;
                margin-bottom: 30px;
            }
            .main-test-banner {
                padding: 25px 15px;
            }
            .main-test-banner h2 {
                font-size: 1.4em;
            }
            .main-test-banner p {
                font-size: 0.9em;
            }
            .section {
                padding: 15px;
                margin-bottom: 20px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>창업체크리스트</h1>

    <div class="main-test-banner">
        <div class="content">
            <h2>창업체크리스트란?</h2>
            <hr>
            <p>예비 창업자의 성장과 행동 특성을 역학적으로 진단하여 창업준비상태를 점수화로
            <br>
            알아보는 방법입니다. 산출된 점수는 <span class="highlight">창업과정</span>과 <span class="highlight">사업운영과정</span>에서 일어날 수 있는
            상황의 <span class="highlight">대처능력</span>을 스스로 점검할 수 있습니다.</p>
            <p>창업체크리스트 개발 : (주)엔티앤랩</p>
        </div>
        <div class="illustration">
            <img src="../image/survey.jpg" alt="설문조사 이미지" onerror="this.style.display='none'">
        </div>
    </div>

    <div class="section">
        <h2>1. 개발 목적</h2>
        <h3>① 개발 배경 및 필요성</h3>
        <p>본 창업체크리스트는 현재 창업시장에서 예비창업자들의 창업준비상태를 진단하고, 창업에 대한 객관적인 정보를 제공하기 위해 개발되었습니다. 현재 창업은 성공적인 창업을 위한 준비와 과정이 중요시되고 있으며, 창업자들은 다양한 창업정보와 도구에 대한 필요성을 느끼고 있습니다.</p>
        <p>특히, 창업 경험이 부족한 예비창업자들은 어떤 것부터 시작해야 할지, 무엇을 준비해야 할지에 대한 막연함과 불안감을 가질 수 있습니다. 이러한 문제점을 해결하고 성공적인 창업을 유도하기 위해 본 체크리스트를 개발하게 되었습니다.</p>

        <h3>② 진단 가능</h3>
        <ul>
            <li><span class="highlight">창업역량</span> : 창업가의 기본적인 역량과 특성을 파악합니다.</li>
            <li><span class="highlight">비즈니스모델</span> : 사업 아이템의 구체성과 시장성을 평가합니다.</li>
            <li><span class="highlight">사업준비</span> : 실제 창업에 필요한 행정적, 물리적 준비 상태를 점검합니다.</li>
            <li><span class="highlight">사업운영</span> : 창업 후 사업을 안정적으로 운영하기 위한 계획과 역량을 확인합니다.</li>
        </ul>
    </div>

    <div class="section">
        <h2>2. 진단 설계</h2>
        <h3>① 진단 항목 구성</h3>
        <p>창업역량을 기반으로 개인의 역량, 비즈니스 모델, 사업 준비, 사업 운영 등 4개 주요 영역으로 구성됩니다. 각 영역은 세부적인 질문들로 이루어져 있습니다.</p>
        <h3>② 진단 과정</h3>
        <p>사용자는 각 질문에 대해 현재 자신의 상태를 반영하여 응답합니다. 모든 응답을 마치면 시스템은 사용자의 점수를 산출하고, 각 영역별 강점과 약점을 분석하여 보여줍니다.</p>

        <h3>③ 평가 방법</h3>
        <p>각 항목별 점수를 합산하여 총점을 산출하고, 이를 미리 설정된 기준에 따라 "초기 준비 단계", "발전 단계", "성숙 단계" 등으로 분류하여 시각적으로 제공합니다.</p>
        <h3>④ 영역별 핵심 진단 항목</h3>
        <ul>
            <li>**창업역량**: 리더십, 문제해결능력, 네트워킹, 학습의지</li>
            <li>**비즈니스 모델**: 시장 분석, 경쟁 우위, 수익 모델, 재무 계획</li>
            <li>**사업 준비**: 법인/사업자 등록, 자금 조달, 사업장 확보, 인허가</li>
            <li>**사업 운영**: 마케팅 전략, 고객 관리, 인사 관리, 위기 관리</li>
        </ul>
    </div>

    <p class="note-text">※ 본 결과는 고객이 선택한 근거를 기준으로 산출되었으며, 법적효력을 갖는 유권해석이 아니므로 법적증빙자료로 사용 될 수 없음을 알려드립니다.</p>

    <div class="start-test-button-container">
        <a href="#" class="start-test-button">테스트 시작</a>
    </div>

</div>
</body>
</html>