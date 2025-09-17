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
            max-width: 900px; /* 컨테이너 폭 조정 */
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h1 {
            color: #0056b3;
            text-align: center;
            margin-bottom: 30px;
            font-size: 2em;
            font-weight: bold;
        }

        /* 상단 네비게이션 바 스타일 */
        .progress-nav {
            display: flex;
            justify-content: space-around;
            margin-bottom: 40px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        .progress-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            font-size: 0.95em;
            color: #ccc;
            font-weight: bold;
            position: relative;
        }
        .progress-item.active {
            color: #007bff;
        }
        .progress-item .step-circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background-color: #e0e0e0;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 8px;
            font-size: 0.8em;
        }
        .progress-item.active .step-circle {
            background-color: #007bff;
        }
        .progress-nav .progress-item:not(:last-child)::after {
            content: '';
            position: absolute;
            top: 14px;
            left: 50%;
            transform: translateX(15px);
            width: 100%;
            height: 2px;
            background-color: #e0e0e0;
            z-index: -1;
        }
        .progress-nav .progress-item.active:not(:last-child)::after {
            background-color: #007bff; /* 활성화된 스텝 뒤 선 색상 변경 */
        }
        .progress-nav .progress-item.completed .step-circle {
            background-color: #28a745; /* 완료된 스텝 초록색 */
        }
        .progress-nav .progress-item.completed {
            color: #28a745;
        }

        /* 각 테스트 단계 컨테이너 */
        .test-step {
            display: none; /* 기본적으로 숨김 */
            padding: 20px 0;
        }
        .test-step.active {
            display: block; /* 활성화된 단계만 보여줌 */
        }

        /* 시작 페이지 스타일 */
        .start-page-content {
            text-align: center;
            padding: 50px 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            border: 1px dashed #ddd;
            margin-bottom: 40px;
        }
        .start-page-content p {
            font-size: 1.1em;
            line-height: 1.6;
            margin-bottom: 25px;
            color: #555;
        }
        .start-button {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            text-decoration: none;
            font-size: 1.1em;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        .start-button:hover {
            background-color: #0056b3;
        }

        /* 설문 문항 스타일 */
        .question-group {
            margin-bottom: 25px;
            padding: 15px 20px;
            background-color: #f0f8ff; /* 연한 파란색 배경 */
            /* border-left: 5px solid #007bff;  왼쪽 강조 선 */
            border-radius: 5px;
        }
        .question-group h3 {
            margin-top: 0;
            margin-bottom: 15px;
            color: black;
            font-size: 1.15em;
        }
        .options label {
            display: inline-flex; /* 라디오 버튼과 텍스트 정렬 */
            align-items: center;
            margin-right: 25px;
            cursor: pointer;
            font-size: 1em;
            color: #444;
        }
        .options input[type="radio"] {
            margin-right: 8px;
            transform: scale(1.2); /* 라디오 버튼 크기 키우기 */
        }

        /* 버튼 컨테이너 */
        .button-container {
            text-align: center;
            margin-top: 40px;
        }
        .button-container button {
            background-color: #6a1b9a;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 25px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .button-container button:hover {
            background-color: #4a148c;
        }

        /* 결과 페이지 스타일 */
        .result-page {
            text-align: center;
            padding: 30px 20px;
        }
        .result-page h2 {
            font-size: 1.8em;
            color: #0056b3;
            margin-bottom: 30px;
        }
        .result-charts {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            gap: 30px;
            flex-wrap: wrap; /* 작은 화면에서 줄바꿈 */
        }
        .chart-area {
            flex: 1;
            min-width: 300px; /* 최소 너비 */
            max-width: 400px; /* 최대 너비 */
            background-color: #f0f0f0;
            padding: 20px;
            border-radius: 8px;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.1); /* 내부 그림자 */
            height: 250px; /* 차트 영역 높이 고정 */
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.2em;
            color: #777;
            text-align: center;
        }
        /* 실제 차트가 들어갈 canvas 스타일 (Chart.js 사용 시) */
        /* .chart-area canvas {
            max-width: 100%;
            height: auto;
        } */

        .result-summary {
            flex: 2; /* 더 많은 공간 차지 */
            min-width: 300px;
            text-align: left;
        }
        .result-summary h3 {
            font-size: 1.4em;
            color: #28a745; /* 결과 강조 색상 */
            margin-bottom: 15px;
        }
        .result-summary p {
            font-size: 1em;
            line-height: 1.8;
            color: #555;
            margin-bottom: 10px;
        }
        .result-summary ul {
            list-style-type: none; /* 기본 리스트 스타일 제거 */
            padding-left: 0;
        }
        .result-summary ul li {
            background-color: #e9f5ff; /* 연한 배경 */
            padding: 10px 15px;
            border-radius: 5px;
            margin-bottom: 8px;
            font-size: 0.95em;
            color: #444;
            display: flex;
            align-items: flex-start;
        }
        .result-summary ul li strong {
            color: #0056b3;
            margin-right: 8px;
            flex-shrink: 0; /* 강한 글씨는 줄바꿈되지 않도록 */
        }


        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .progress-nav {
                flex-wrap: wrap; /* 줄바꿈 허용 */
                margin-bottom: 30px;
            }
            .progress-item {
                flex: 1 1 50%; /* 2개씩 배치 */
                margin-bottom: 15px;
            }
            .progress-nav .progress-item:nth-child(even)::after { /* 짝수번째 아이템 뒤 선은 제거 */
                display: none;
            }
            .progress-nav .progress-item:nth-child(odd):not(:last-child)::after { /* 홀수번째 아이템 뒤 선은 왼쪽으로 이동 */
                left: calc(50% + 15px);
                width: calc(100% - 30px);
            }
            .progress-nav .progress-item:last-child {
                flex: 1 1 100%; /* 마지막 아이템은 한 줄 전체 차지 */
            }

            .start-page-content {
                padding: 30px 15px;
            }
            .question-group {
                padding: 10px 15px;
            }
            .question-group h3 {
                font-size: 1.1em;
            }
            .options label {
                font-size: 0.9em;
                margin-right: 15px;
            }
            .button-container button, .start-button {
                padding: 10px 20px;
                font-size: 1em;
            }
            .result-charts {
                flex-direction: column;
                align-items: center;
                gap: 20px;
            }
            .chart-area, .result-summary {
                min-width: unset;
                max-width: 100%;
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }
            .container {
                padding: 15px;
            }
            h1 {
                font-size: 1.6em;
                margin-bottom: 20px;
            }
            .progress-item {
                font-size: 0.85em;
            }
            .start-page-content p {
                font-size: 1em;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="progress-nav">
        <div class="progress-item active" id="nav-start">
            <span class="step-circle">1</span> 테스트 시작
        </div>
        <div class="progress-item" id="nav-step1">
            <span class="step-circle">2</span> 테스트 1단계
        </div>
        <div class="progress-item" id="nav-step2">
            <span class="step-circle">3</span> 2단계
        </div>
        <div class="progress-item" id="nav-result">
            <span class="step-circle">4</span> 결과보기
        </div>
    </div>

    <h1>창업 역량 테스트</h1>

    <div class="test-step active" id="startPage">
        <div class="start-page-content">
            <p>본 테스트는 예비창업자의 창업 준비상태를 간단하게 진단하기 위한 것으로, <br> 법적 효력을 갖지 않으며 참고 자료로만 활용하시기 바랍니다.</p>
            <button class="start-button" onclick="showStep(1)">테스트 시작하기</button>
        </div>
    </div>

    <div class="test-step" id="testStep1">
        <h2 id="progressText1">테스트 1단계 (0 / 20 (0%))</h2>
        <form id="quizForm1">
            <div id="questionsContainer1"></div>

            <div class="button-container">
                <button type="button" onclick="validateAndShowStep(2, 'quizForm1')">다음 단계</button>
            </div>
        </form>
    </div>

    <div class="test-step" id="testStep2">
        <h2 id="progressText2">테스트 2단계 (0 / 20 (0%))</h2>
        <form id="quizForm2">
            <div id="questionsContainer2"></div>

            <div class="button-container">
                <button type="button" onclick="submitQuiz()">결과 보기</button>
            </div>
        </form>
    </div>

    <div class="test-step" id="resultPage">
        <div class="result-page">
            <h2>당신의 창업 역량 진단 결과는?</h2>
            <div class="result-charts">
                <div class="chart-area">
                    <p>차트 영역<br>(예: 역량 점수 원형 차트)</p>
                </div>
                <div class="result-summary">
                    <h3>총평</h3>
                    <p id="overall-feedback">테스트 결과, 당신은 창업에 대한 기본적인 이해와 준비는 되어 있지만, 몇몇 보완이 필요한 영역이 보입니다. 강점을 더욱 강화하고 약점을 개선하면 성공적인 창업에 한 걸음 더 다가설 수 있습니다. </p>

                    <h3>영역별 분석</h3>
                    <ul id="area-analysis">
                        <li><strong>사업계획 수립:</strong> 아이템 선정과 시장 분석에 대한 이해도가 높습니다. 추가적인 고객 심층 조사를 추천합니다.</li>
                        <li><strong>법인/사업자 등록 및 인허가:</strong> 기본적인 절차는 알고 있으나, 최신 법규나 특수 인허가에 대한 정보 습득이 필요합니다.</li>
                        <li><strong>자금 조달 및 계좌 개설:</strong> 기본적인 재무 계획은 있으나, 다양한 자금 조달처 발굴과 상세한 현금 흐름 분석이 필요합니다.</li>
                        <li><strong>사업장 준비 및 운영 시작:</strong> 사업장 준비는 양호하지만, 실제 운영 시 발생할 수 있는 마케팅, 인사 등의 운영 전략 보완이 필요합니다.</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

</div>

<script>
    const steps = ['startPage', 'testStep1', 'testStep2', 'resultPage'];
    const navItems = ['nav-start', 'nav-step1', 'nav-step2', 'nav-result'];
    let currentStepIndex = 0;

    // 전체 문항 수 (1단계 10개 + 2단계 10개 = 총 20개)
    const TOTAL_QUESTIONS = 20;

    function updateProgressNav() {
        navItems.forEach((id, index) => {
            const navElement = document.getElementById(id);
            if (index === currentStepIndex) {
                navElement.classList.add('active');
                navElement.classList.remove('completed');
            } else if (index < currentStepIndex) {
                navElement.classList.add('completed');
                navElement.classList.remove('active');
            } else {
                navElement.classList.remove('active', 'completed');
            }
        });
    }

    // 특정 HTML 파일을 불러와 지정된 컨테이너에 삽입하는 함수
    async function loadQuestions(containerId, fileName) { // formId 인자 제거
        try {
            const response = await fetch(fileName);
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            const html = await response.text();
            document.getElementById(containerId).innerHTML = html;

            // 질문 로드 후 전체 진행률 텍스트 업데이트 (여기서는 formId 불필요)
            updateOverallProgressText();

        } catch (error) {
            console.error(`Error loading questions from ${fileName}:`, error);
            document.getElementById(containerId).innerHTML = '<p style="color: red;">질문 내용을 불러오는 데 실패했습니다.</p>';
        }
    }

    // 전체 진행률 텍스트 업데이트 함수
    function updateOverallProgressText() {
        // 모든 폼의 체크된 라디오 버튼을 모두 찾아 합산
        const answeredQuestions = document.querySelectorAll('input[type="radio"]:checked').length;
        const percentage = TOTAL_QUESTIONS > 0 ? Math.round((answeredQuestions / TOTAL_QUESTIONS) * 100) : 0;

        // 1단계와 2단계의 진행률 텍스트를 모두 업데이트 (어느 페이지에 있든)
        const progressText1 = document.getElementById('progressText1');
        if (progressText1) { // 요소가 존재할 때만 업데이트
            progressText1.textContent = `테스트 1단계 (${answeredQuestions} / ${TOTAL_QUESTIONS} (${percentage}%))`;
        }

        const progressText2 = document.getElementById('progressText2');
        if (progressText2) { // 요소가 존재할 때만 업데이트
            progressText2.textContent = `테스트 2단계 (${answeredQuestions} / ${TOTAL_QUESTIONS} (${percentage}%))`;
        }
    }


    async function showStep(stepIndex) {
        document.getElementById(steps[currentStepIndex]).classList.remove('active');
        currentStepIndex = stepIndex;
        document.getElementById(steps[currentStepIndex]).classList.add('active');
        updateProgressNav();
        window.scrollTo(0, 0); // 페이지 상단으로 스크롤

        // 해당 단계의 질문을 동적으로 로드
        if (currentStepIndex === 1) { // 테스트 1단계
            await loadQuestions('questionsContainer1', 'simple_checklist_test_question_part1.jsp');
        } else if (currentStepIndex === 2) { // 테스트 2단계
            await loadQuestions('questionsContainer2', 'simple_checklist_test_question_part2.jsp');
        }
        // 단계 전환 시에도 전체 진행률 업데이트
        updateOverallProgressText();
    }

    function validateAndShowStep(nextStepIndex, formId) {
        const form = document.getElementById(formId);
        let allAnswered = true;

        const questionGroups = form.querySelectorAll('.question-group');
        questionGroups.forEach(group => {
            const radiosInGroup = group.querySelectorAll('input[type="radio"]');
            let groupAnswered = false;
            radiosInGroup.forEach(radio => {
                if (radio.checked) {
                    groupAnswered = true;
                }
            });
            if (!groupAnswered) {
                allAnswered = false;
            }
        });

        if (!allAnswered) {
            alert('현재 단계의 모든 문항에 응답해주세요.');
            return;
        }
        showStep(nextStepIndex);
    }

    function submitQuiz() {
        // 2단계 폼의 모든 문항 응답 여부 확인
        const form2 = document.getElementById('quizForm2');
        let allAnswered2 = true;
        const questionGroups2 = form2.querySelectorAll('.question-group');
        questionGroups2.forEach(group => {
            const radiosInGroup = group.querySelectorAll('input[type="radio"]');
            let groupAnswered = false;
            radiosInGroup.forEach(radio => {
                if (radio.checked) {
                    groupAnswered = true;
                }
            });
            if (!groupAnswered) {
                allAnswered2 = false;
            }
        });

        if (!allAnswered2) {
            alert('2단계의 모든 문항에 응답해주세요.');
            return;
        }

        // 총 '그렇다' 답변 개수 계산은 전체 20문제 기준으로 동일
        let yesCount = 0;
        const allRadios = document.querySelectorAll('input[type="radio"]:checked'); // 전체 문서에서 체크된 라디오 버튼 선택
        allRadios.forEach(radio => {
            if (radio.value === 'yes') {
                yesCount++;
            }
        });

        const overallFeedbackElement = document.getElementById('overall-feedback');
        const areaAnalysisElement = document.getElementById('area-analysis');

        // 예시 결과 로직 (실제는 복잡한 로직 필요)
        if (yesCount >= 15) {
            overallFeedbackElement.textContent = "테스트 결과, 당신은 창업에 대한 준비와 역량이 매우 뛰어납니다! 강점을 바탕으로 적극적으로 창업을 추진해보세요.";
            areaAnalysisElement.innerHTML = `
                    <li><strong>총점:</strong> 20점 중 ${yesCount}점</li>
                    <li><strong>창업역량:</strong> 강점! 리더십과 문제해결 능력이 탁월합니다.</li>
                    <li><strong>비즈니스모델:</strong> 매우 구체적! 시장 이해도가 높고 차별화 전략이 명확합니다.</li>
                    <li><strong>사업준비:</strong> 철저함! 필요한 행정 절차와 자금 조달 계획이 잘 수립되어 있습니다.</li>
                    <li><strong>사업운영:</strong> 탁월함! 마케팅 및 위기 관리 능력도 뛰어납니다.</li>
                `;
        } else if (yesCount >= 10) {
            overallFeedbackElement.textContent = "테스트 결과, 당신은 창업에 대한 기본적인 이해와 준비는 되어 있지만, 몇몇 보완이 필요한 영역이 보입니다. 강점을 더욱 강화하고 약점을 개선하면 성공적인 창업에 한 걸음 더 다가설 수 있습니다.";
            areaAnalysisElement.innerHTML = `
                    <li><strong>총점:</strong> 20점 중 ${yesCount}점</li>
                    <li><strong>창업역량:</strong> 양호. 꾸준한 자기 계발과 네트워킹 강화가 필요합니다.</li>
                    <li><strong>비즈니스모델:</strong> 보통. 시장 조사를 더욱 심층적으로 하고 수익 모델을 구체화할 필요가 있습니다.</li>
                    <li><strong>사업준비:</strong> 보통. 사업자 등록 외에 필요한 인허가나 자금 조달 계획을 더 상세히 세워보세요.</li>
                    <li><strong>사업운영:</strong> 보완 필요. 마케팅 전략이나 고객 관리 방안을 구체적으로 계획해야 합니다.</li>
                `;
        } else {
            overallFeedbackElement.textContent = "테스트 결과, 당신은 창업을 위한 준비가 아직 초기 단계에 있습니다. 충분한 정보 탐색과 전문가의 도움을 통해 기초를 다지는 것이 중요합니다.";
            areaAnalysisElement.innerHTML = `
                    <li><strong>총점:</strong> 20점 중 ${yesCount}점</li>
                    <li><strong>창업역량:</strong> 보완 필요. 창업에 대한 이해와 개인 역량 강화를 위한 학습이 필요합니다.</li>
                    <li><strong>비즈니스모델:</strong> 구체화 필요. 사업 아이템 선정부터 다시 고민해보거나 전문가와 상의해보세요.</li>
                    <li><strong>사업준비:</strong> 미흡. 사업자 등록 절차 및 필요 자금에 대한 정보 습득이 시급합니다.</li>
                    <li><strong>사업운영:</strong> 준비 미흡. 마케팅, 인사 등 사업 운영 전반에 대한 학습이 필요합니다.</li>
                `;
        }

        showStep(3); // 결과 페이지로 이동
    }

    // 페이지 로드 시 초기 상태 설정
    document.addEventListener('DOMContentLoaded', () => {
        updateProgressNav();
        // 초기 로드 시에도 진행률 텍스트 업데이트 (0/20 (0%))
        updateOverallProgressText();
    });

    // 라디오 버튼 선택 시 진행률 업데이트
    document.addEventListener('change', (event) => {
        if (event.target.type === 'radio' && event.target.name.startsWith('q')) {
            updateOverallProgressText(); // 어떤 라디오 버튼이든 체크되면 전체 진행률 업데이트
        }
    });

</script>
</body>
</html>