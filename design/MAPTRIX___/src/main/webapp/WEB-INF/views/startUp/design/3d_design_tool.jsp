<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>3D 도면 설계 - [상권분석사이트 이름]</title>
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
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
            text-align: center;
        }

        /* 상단 진행 단계 스타일 */
        .progress-indicator {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 50px;
            padding: 20px 0;
            background-color: #f0f8ff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .progress-step {
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
            flex: 1;
        }
        .progress-step.active .step-circle {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }
        .progress-step.active .step-text {
            color: #007bff;
            font-weight: bold;
        }
        .step-circle {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background-color: #e9ecef;
            color: #6c757d;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.2em;
            font-weight: bold;
            border: 2px solid #ced4da;
            transition: all 0.3s ease;
            z-index: 10;
        }
        .step-text {
            margin-top: 10px;
            font-size: 0.95em;
            color: #495057;
            transition: color 0.3s ease;
        }
        .progress-step:not(:last-child)::after {
            content: '';
            position: absolute;
            width: 100%;
            height: 2px;
            background-color: #e9ecef;
            left: 50%;
            top: 22px;
            transform: translateX(0%);
            z-index: 5;
        }
        .progress-step.completed::after {
            background-color: #007bff;
        }

        /* 각 섹션 제목 */
        .section-title {
            font-size: 2em;
            color: #2c3e50;
            margin-bottom: 40px;
            font-weight: bold;
        }

        /* 2D 도면 가져오기 섹션의 버튼 스타일 */
        .drawing-import-buttons {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            margin-bottom: 60px;
        }
        .import-button {
            padding: 18px 35px;
            font-size: 1.2em;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s, box-shadow 0.2s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            width: 100%; /* 최대 너비 설정 */
            max-width: 400px; /* 적절한 최대 너비 */
            text-decoration: none; /* 링크 스타일 제거 */
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .import-button i {
            margin-right: 15px;
            font-size: 1.5em;
        }
        .import-button.upload-file {
            background-color: #007bff;
            color: white;
        }
        .import-button.upload-file:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.12);
        }
        .import-button.design-new {
            background-color: #28a745;
            color: white;
        }
        .import-button.design-new:hover {
            background-color: #218838;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.12);
        }

        /* 3D 가구 배치 섹션 (이미지 꽉 채우기) */
        .full-image-container {
            width: 100%;
            height: 600px; /* 고정 높이 설정, 필요에 따라 조절 */
            border-radius: 10px; /* 컨테이너 모서리 둥글게 */
            overflow: hidden; /* 이미지가 컨테이너 밖으로 나가는 것을 방지 */
            margin-bottom: 60px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08); /* 그림자 효과 */
            display: flex; /* 이미지를 중앙에 배치하기 위함 */
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa; /* 이미지 로딩 중 보일 배경색 */
        }

        .full-image-container img {
            display: block; /* 이미지 아래 기본 여백 제거 */
            width: 100%; /* 너비를 100%로 설정하여 부모 컨테이너에 꽉 채움 */
            height: 100%; /* 높이를 100%로 설정하여 부모 컨테이너에 꽉 채움 */
            object-fit: contain; /* 이미지 비율을 유지하며 컨테이너에 맞춤.
                                  'cover'로 변경하면 컨테이너를 채우지만, 비율이 안 맞으면 이미지가 잘릴 수 있음.
                                  'fill'로 변경하면 컨테이너를 꽉 채우지만, 이미지 비율이 왜곡될 수 있음. */
            border-radius: 10px; /* 이미지 자체도 둥글게 (컨테이너와 맞춤) */
        }

        /* 버튼 섹션 */
        .button-group {
            margin-top: 40px;
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap; /* 버튼이 많아질 경우 줄바꿈 */
        }
        .next-button, .prev-button, .result-action-button { /* .result-action-button에 기본 버튼 스타일 적용 */
            padding: 15px 30px;
            font-size: 1.1em;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            text-decoration: none; /* 링크 스타일 제거 */
            display: inline-block; /* 링크를 버튼처럼 보이게 */
        }
        .next-button {
            background-color: #007bff;
            color: white;
        }
        .next-button:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }
        .prev-button {
            background-color: #6c757d;
            color: white;
        }
        .prev-button:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }
        .prev-button:disabled {
            background-color: #e9ecef;
            color: #adb5bd;
            cursor: not-allowed;
        }

        /* 결과 섹션 */
        .result-section {
            padding: 40px;
            background-color: #e6f0ff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .result-section h3 {
            font-size: 1.8em;
            color: #007bff;
            margin-bottom: 20px;
        }
        .result-section p {
            font-size: 1.1em;
            color: #555;
            margin-bottom: 30px;
        }
        /* 새로운 버튼 스타일 */
        .result-action-button.furniture-button {
            background-color: #ffc107; /* 밝은 노란색 계열 */
            color: #333;
        }
        .result-action-button.furniture-button:hover {
            background-color: #e0a800; /* 좀 더 진한 노란색 */
        }

        /* 반응형 디자인 */
        @media (max-width: 992px) {
            .progress-indicator {
                flex-wrap: wrap;
                padding: 15px 0;
            }
            .progress-step {
                flex-basis: 50%;
                margin-bottom: 20px;
            }
            .progress-step:not(:last-child)::after {
                width: calc(100% - 45px);
                left: calc(50% + 22.5px);
                top: 22px;
                transform: translateX(-50%);
            }
            .progress-step:nth-child(even)::after {
                display: none;
            }
            .section-title {
                font-size: 1.8em;
            }
            .drawing-import-buttons {
                gap: 15px;
            }
            .import-button {
                padding: 15px 25px;
                font-size: 1.1em;
            }
            .import-button i {
                font-size: 1.2em;
                margin-right: 10px;
            }
            .full-image-container {
                height: auto;
            }
            .full-image-container img {
                object-fit: contain;
            }
            .button-group {
                flex-direction: column;
                gap: 15px;
            }
            .next-button, .prev-button, .result-action-button {
                width: 100%;
                padding: 12px 20px;
                margin-left: 0 !important; /* 인라인 스타일 우선 제거 */
            }
        }
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }
            .container {
                padding: 20px;
            }
            .progress-step {
                flex-basis: 100%;
            }
            .progress-step:not(:last-child)::after {
                display: none;
            }
            .step-circle {
                width: 40px;
                height: 40px;
                font-size: 1em;
            }
            .step-text {
                font-size: 0.9em;
            }
            .section-title {
                font-size: 1.5em;
            }
            .drawing-import-buttons {
                gap: 10px;
            }
            .import-button {
                padding: 12px 20px;
                font-size: 1em;
            }
            .import-button i {
                font-size: 1em;
            }
            .full-image-container {
                min-height: 250px;
            }
            .result-action-button {
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="progress-indicator">
        <div class="progress-step active" data-step="1">
            <div class="step-circle">1</div>
            <div class="step-text">2D 도면 가져오기</div>
        </div>
        <div class="progress-step" data-step="2">
            <div class="step-circle">2</div>
            <div class="step-text">가구 배치</div>
        </div>
        <div class="progress-step" data-step="3">
            <div class="step-circle">3</div>
            <div class="step-text">최종 결과</div>
        </div>
    </div>

    <div id="step-content-1" class="step-content">
        <h2 class="section-title">2D 도면 가져오기</h2>
        <div class="drawing-import-buttons">
            <label for="upload2dDrawing" class="import-button upload-file">
                <i class="fas fa-upload"></i> 2D 도면 파일 첨부
                <input type="file" id="upload2dDrawing" accept=".dwg,.dxf,.pdf,.png,.jpg" style="display: none;">
            </label>
            <a href="2d_design_tool.jsp" class="import-button design-new">
                <i class="fas fa-pencil-ruler"></i> 2D 도면 직접 설계하러 가기
            </a>
        </div>
        <div class="button-group">
            <button class="next-button" id="nextButton1" disabled>다음 단계 <i class="fas fa-arrow-right"></i></button>
        </div>
    </div>

    <div id="step-content-2" class="step-content" style="display: none;">
        <h2 class="section-title">3D 가구 배치하기</h2>
        <div class="full-image-container">
            <img src="../image/drawing3.PNG" alt="3D 가구 배치 화면">
        </div>
        <div class="button-group">
            <button class="prev-button" id="prevButton2"><i class="fas fa-arrow-left"></i> 이전 단계</button>
            <button class="next-button" id="nextButton2">다음 단계 <i class="fas fa-arrow-right"></i></button>
        </div>
    </div>

    <div id="step-content-3" class="step-content" style="display: none;">
        <h2 class="section-title">나만의 매장 설계 완료!</h2>
        <div class="result-section">
            <h3>매장 설계가 성공적으로 완료되었습니다.</h3>
            <p>이제 당신의 멋진 매장 아이디어를 현실로 만들어 보세요!</p>
            <div class="button-group">
                    <a href="javascript:void(0);" class="result-action-button"  style="background-color: #f4a425; color: white;><i class="fas fa-download"></i> 내 도면 저장하기</a>
                <a href="showcase_board.html" class="result-action-button" style="background-color: #0c84ff; color: white; margin-left: 15px;"><i class="fas fa-share-alt"></i> 도면 자랑하기</a>
            </div>
        </div>
        <div class="button-group" style="margin-top: 30px;">
            <button class="prev-button" id="prevButton3"><i class="fas fa-arrow-left"></i> 이전 단계</button>
            <a href="index.html" class="next-button" style="margin-left: 20px;"><i class="fas fa-home"></i> 메인 페이지로 돌아가기</a>
        </div>
    </div>

</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const progressSteps = document.querySelectorAll('.progress-step');
        const stepContents = document.querySelectorAll('.step-content');
        const nextButtons = document.querySelectorAll('.next-button');
        const prevButtons = document.querySelectorAll('.prev-button');

        // 2D 도면 가져오기 섹션 관련 요소
        const upload2dDrawingInput = document.getElementById('upload2dDrawing');
        const nextButton1 = document.getElementById('nextButton1'); // Step 1의 다음 버튼

        let currentStep = 1;

        function showStep(stepNumber) {
            stepContents.forEach(content => content.style.display = 'none');
            document.getElementById(`step-content-${stepNumber}`).style.display = 'block';

            progressSteps.forEach((step, index) => {
                const stepNum = parseInt(step.dataset.step);
                if (stepNum === stepNumber) {
                    step.classList.add('active');
                    step.classList.remove('completed');
                } else if (stepNum < stepNumber) {
                    step.classList.add('completed');
                    step.classList.remove('active');
                } else {
                    step.classList.remove('active', 'completed');
                }
            });

            currentStep = stepNumber;

            // 1단계 '다음 단계' 버튼 활성화/비활성화 로직
            if (currentStep === 1) {
                // 파일이 선택되거나 '2D 도면 직접 설계하러 가기'를 통해 진입했음을 가정
                // 여기서는 파일을 선택해야만 활성화되도록 기본 설정 (설계 후 돌아오면 활성화되도록 JS 추가 필요)
                nextButton1.disabled = true;
                nextButton1.style.backgroundColor = '#adb5bd';
                nextButton1.style.cursor = 'not-allowed';
            }
        }

        // 2D 도면 파일 첨부 시 다음 버튼 활성화 (가정)
        upload2dDrawingInput.addEventListener('change', function() {
            if (this.files.length > 0) {
                nextButton1.disabled = false;
                nextButton1.style.backgroundColor = '#007bff';
                nextButton1.style.cursor = 'pointer';
            } else {
                nextButton1.disabled = true;
                nextButton1.style.backgroundColor = '#adb5bd';
                nextButton1.style.cursor = 'not-allowed';
            }
        });


        // 다음 버튼 클릭 이벤트
        nextButtons.forEach(button => {
            button.addEventListener('click', function() {
                const currentButtonId = this.id;
                if (currentButtonId === 'nextButton1') {
                    // 여기서 실제 2D 도면 첨부 또는 설계 여부 확인 로직이 필요
                    // 현재는 파일이 첨부되었거나 (임시) 바로 다음 스텝으로 진행하도록 설정
                    if (!nextButton1.disabled) { // 버튼이 활성화된 경우에만 진행
                        showStep(2);
                    } else {
                        alert("2D 도면 파일을 첨부하거나 직접 설계하러 가기를 선택해주세요!");
                    }
                } else if (currentButtonId === 'nextButton2') {
                    showStep(3);
                }
                // Step 3 (최종 결과)는 '완료하기' 버튼이므로 다음 스텝 없음
            });
        });

        // 이전 버튼 클릭 이벤트
        prevButtons.forEach(button => {
            button.addEventListener('click', function() {
                const currentButtonId = this.id;
                if (currentButtonId === 'prevButton2') { // 가구 배치 -> 2D 도면 가져오기
                    showStep(1);
                } else if (currentButtonId === 'prevButton3') { // 최종 결과 -> 가구 배치
                    showStep(2);
                }
            });
        });

        // 페이지 로드 시 첫 번째 스텝 표시
        showStep(1);
    });
</script>
</body>
</html>