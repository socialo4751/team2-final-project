<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>2D 도면 설계 - [상권분석사이트 이름]</title>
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

        /* 매장 유형 선택 섹션 */
        .store-type-selection {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
            margin-bottom: 60px;
            justify-content: center;
        }
        .type-card {
            background-color: #f8fbfd;
            border: 1px solid #e0e7ee;
            border-radius: 10px;
            padding: 30px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }
        .type-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            border-color: #007bff;
        }
        .type-card.selected {
            border-color: #007bff;
            background-color: #e6f0ff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            transform: translateY(-2px);
        }
        .type-card i {
            font-size: 3.5em;
            color: #007bff;
            margin-bottom: 20px;
        }
        .type-card h3 {
            font-size: 1.3em;
            color: #333;
            margin-bottom: 10px;
        }
        .type-card p {
            font-size: 0.9em;
            color: #666;
            line-height: 1.5;
        }

        /* 2D 도면 그리기 섹션 - 이미지 꽉 채우기 */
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

        /* 3D 가구 배치 섹션 (기존과 동일하게 플레이스홀더 유지) */
        .furniture-area {
            background-color: #e9eef2;
            border-radius: 10px;
            padding: 50px;
            min-height: 400px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.5em;
            color: #888;
            border: 2px dashed #c1d9e9;
            margin-bottom: 60px;
        }
        .furniture-area img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }

        /* 버튼 섹션 */
        .button-group {
            margin-top: 40px;
            display: flex;
            justify-content: center;
            gap: 20px;
        }
        .next-button, .prev-button {
            padding: 15px 30px;
            font-size: 1.1em;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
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
        .result-action-button {
            background-color: #28a745;
            color: white;
            padding: 15px 30px;
            font-size: 1.1em;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        .result-action-button:hover {
            background-color: #218838;
        }
        #yellowbutton{
            background-color : #f4a425;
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
            .store-type-selection {
                grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            }
            /* 수정된 2D 도면 섹션 반응형 */
            .full-image-container {
                height: auto; /* 모바일에서는 높이 자동 조절 */
            }
            .full-image-container img {
                object-fit: contain; /* 이미지 전체가 보이도록 */
            }
            /* 나머지 반응형 */
            .button-group {
                flex-direction: column;
                gap: 15px;
            }
            .next-button, .prev-button, .result-action-button {
                width: 100%;
                padding: 12px 20px;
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
            .store-type-selection {
                grid-template-columns: 1fr;
                gap: 15px;
            }
            .type-card {
                padding: 20px 15px;
            }
            .type-card i {
                font-size: 3em;
            }
            .type-card h3 {
                font-size: 1.2em;
            }
            /* 수정된 2D 도면 섹션 반응형 */
            .full-image-container {
                min-height: 250px; /* 캔버스 최소 높이 */
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="progress-indicator">
        <div class="progress-step active" data-step="1">
            <div class="step-circle">1</div>
            <div class="step-text">매장 유형 선택</div>
        </div>
        <div class="progress-step" data-step="2">
            <div class="step-circle">2</div>
            <div class="step-text">도면 그리기</div>
        </div>
        <div class="progress-step" data-step="3">
            <div class="step-circle">3</div>
            <div class="step-text">가구 배치</div>
        </div>
        <div class="progress-step" data-step="4">
            <div class="step-circle">4</div>
            <div class="step-text">최종 결과</div>
        </div>
    </div>

    <div id="step-content-1" class="step-content">
        <h2 class="section-title">매장 유형 선택하기</h2>
        <div class="store-type-selection">
            <div class="type-card" data-type="restaurant">
                <i class="fas fa-utensils"></i>
                <h3>음식점/카페</h3>
                <p>다양한 종류의 식당과 카페에 맞는 도면을 설계합니다.</p>
            </div>
            <div class="type-card" data-type="retail">
                <i class="fas fa-store"></i>
                <h3>의류/리테일샵</h3>
                <p>상품 진열과 고객 동선을 고려한 최적의 공간을 만듭니다.</p>
            </div>
            <div class="type-card" data-type="office">
                <i class="fas fa-building"></i>
                <h3>사무실/공유오피스</h3>
                <p>업무 효율을 높이는 스마트한 오피스 공간을 기획합니다.</p>
            </div>
            <div class="type-card" data-type="beauty">
                <i class="fas fa-cut"></i>
                <h3>미용/뷰티샵</h3>
                <p>고객 편의성과 서비스 효율성을 높이는 레이아웃을 설계합니다.</p>
            </div>
            <div class="type-card" data-type="education">
                <i class="fas fa-book-open"></i>
                <h3>학원/교육시설</h3>
                <p>학습 환경에 최적화된 공간을 구성하여 집중도를 높입니다.</p>
            </div>
            <div class="type-card" data-type="other">
                <i class="fas fa-puzzle-piece"></i>
                <h3>기타 매장</h3>
                <p>특별한 아이디어를 위한 맞춤형 도면을 지원합니다.</p>
            </div>
        </div>
        <div class="button-group">
            <button class="next-button" id="nextButton1">다음 단계 <i class="fas fa-arrow-right"></i></button>
        </div>
    </div>

    <div id="step-content-2" class="step-content" style="display: none;">
        <h2 class="section-title">매장 도면 그리기</h2>
        <div class="full-image-container">
            <img src="../image/drawing1.PNG" alt="2D 도면 그리기 화면">
        </div>
        <div class="button-group">
            <button class="prev-button" id="prevButton2"><i class="fas fa-arrow-left"></i> 이전 단계</button>
            <button class="next-button" id="nextButton2">다음 단계 <i class="fas fa-arrow-right"></i></button>
        </div>
    </div>

    <div id="step-content-3" class="step-content" style="display: none;">
        <h2 class="section-title">가구 배치하기</h2>
        <div class="furniture-area">
            <img src="../image/drawing2.PNG" alt="2D 가구 배치 영역">
        </div>
        <div class="button-group">
            <button class="prev-button" id="prevButton3"><i class="fas fa-arrow-left"></i> 이전 단계</button>
            <button class="next-button" id="nextButton3">완료하기 <i class="fas fa-check"></i></button>
        </div>
    </div>

    <div id="step-content-4" class="step-content" style="display: none;">
        <h2 class="section-title">나만의 매장 설계 완료!</h2>
        <div class="result-section">
            <h3>매장 설계가 성공적으로 완료되었습니다.</h3>
            <p>이제 당신의 멋진 매장 아이디어를 현실로 만들어 보세요!</p>
            <a href="javascript:void(0);" class="result-action-button">내 도면 저장하기 <i class="fas fa-download"></i></a>
            <a href="javascript:void(0);" id="yellowbutton" class="result-action-button">3D 가구 배치하러 가기 <i class="fas fa-download"></i></a>
            <a href="showcase_board.html" class="result-action-button" style="background-color: #6f42c1; margin-left: 15px;">도면 자랑하기 <i class="fas fa-share-alt"></i></a>
        </div>
        <div class="button-group" style="margin-top: 30px;">
            <button class="prev-button" id="prevButton4"><i class="fas fa-arrow-left"></i> 이전 단계</button>
            <a href="index.html" class="next-button" style="margin-left: 20px;">메인 페이지로 돌아가기 <i class="fas fa-home"></i></a>
        </div>
    </div>

</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const progressSteps = document.querySelectorAll('.progress-step');
        const stepContents = document.querySelectorAll('.step-content');
        const nextButtons = document.querySelectorAll('.next-button');
        const prevButtons = document.querySelectorAll('.prev-button');
        const typeCards = document.querySelectorAll('.type-card');

        let currentStep = 1;
        let selectedStoreType = null; // 선택된 매장 유형 저장

        function showStep(stepNumber) {
            // 모든 스텝 내용 숨기기
            stepContents.forEach(content => content.style.display = 'none');
            // 해당 스텝 내용 보이기
            document.getElementById(`step-content-${stepNumber}`).style.display = 'block';

            // 진행 표시 업데이트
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

            // '다음 단계' 버튼 활성화/비활성화 로직 (매장 유형 선택 시)
            if (currentStep === 1) {
                const nextBtn1 = document.getElementById('nextButton1');
                if (selectedStoreType) {
                    nextBtn1.disabled = false;
                    nextBtn1.style.backgroundColor = '#007bff';
                    nextBtn1.style.cursor = 'pointer';
                } else {
                    nextBtn1.disabled = true;
                    nextBtn1.style.backgroundColor = '#adb5bd';
                    nextBtn1.style.cursor = 'not-allowed';
                }
            }
        }

        // 매장 유형 카드 클릭 이벤트
        typeCards.forEach(card => {
            card.addEventListener('click', function() {
                // 이전에 선택된 카드 스타일 제거
                typeCards.forEach(tc => tc.classList.remove('selected'));
                // 현재 카드에 스타일 추가
                this.classList.add('selected');
                selectedStoreType = this.dataset.type; // 선택된 유형 저장
                document.getElementById('nextButton1').disabled = false;
                document.getElementById('nextButton1').style.backgroundColor = '#007bff';
                document.getElementById('nextButton1').style.cursor = 'pointer';
                console.log("Selected Store Type:", selectedStoreType); // 디버깅용
            });
        });

        // 다음 버튼 클릭 이벤트
        nextButtons.forEach(button => {
            button.addEventListener('click', function() {
                const currentButtonId = this.id;
                if (currentButtonId === 'nextButton1') {
                    if (selectedStoreType) { // 매장 유형이 선택되었을 때만 다음 단계로
                        showStep(2);
                    } else {
                        alert("매장 유형을 선택해주세요!");
                    }
                } else if (currentButtonId === 'nextButton2') {
                    showStep(3);
                } else if (currentButtonId === 'nextButton3') {
                    showStep(4);
                }
            });
        });

        // 이전 버튼 클릭 이벤트
        prevButtons.forEach(button => {
            button.addEventListener('click', function() {
                const currentButtonId = this.id;
                if (currentButtonId === 'prevButton2') {
                    showStep(1);
                } else if (currentButtonId === 'prevButton3') {
                    showStep(2);
                } else if (currentButtonId === 'prevButton4') {
                    showStep(3);
                }
            });
        });

        // 페이지 로드 시 첫 번째 스텝 표시 및 첫 번째 '다음' 버튼 비활성화
        showStep(1);
        document.getElementById('nextButton1').disabled = true;
        document.getElementById('nextButton1').style.backgroundColor = '#adb5bd';
        document.getElementById('nextButton1').style.cursor = 'not-allowed';
    });
</script>
</body>
</html>