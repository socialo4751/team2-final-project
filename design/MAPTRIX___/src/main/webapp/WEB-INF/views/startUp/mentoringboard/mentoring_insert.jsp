<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>게시물 등록</title>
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
            max-width: 800px; /* 등록 폼은 상세 페이지보다 약간 더 좁게 */
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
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

        /* 폼 그룹 스타일 */
        .form-group {
            margin-bottom: 25px;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #444;
            font-size: 1.05em;
        }
        .form-group input[type="text"],
        .form-group input[type="date"],
        .form-group input[type="url"],
        .form-group select,
        .form-group textarea {
            width: calc(100% - 24px); /* 패딩 고려 */
            padding: 12px;
            border: 1px solid #ccd3db;
            border-radius: 6px;
            font-size: 1em;
            outline: none;
            transition: border-color 0.3s;
        }
        .form-group input[type="file"] {
            width: 100%;
            padding: 12px 0;
            font-size: 1em;
        }
        .form-group input[type="text"]:focus,
        .form-group input[type="date"]:focus,
        .form-group input[type="url"]:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #007bff;
        }
        .form-group textarea {
            min-height: 200px; /* 내용 입력창 높이 */
            resize: vertical; /* 세로 크기 조절 가능 */
        }

        /* 이미지 미리보기 스타일 */
        .image-preview {
            width: 150px; /* 미리보기 이미지 너비 */
            height: 100px; /* 미리보기 이미지 높이 */
            border: 1px dashed #ccc;
            border-radius: 8px;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            margin-top: 10px;
            background-color: #f9f9f9;
            color: #aaa;
            font-size: 0.9em;
            text-align: center;
            flex-direction: column; /* 아이콘과 텍스트를 세로로 정렬 */
        }
        .image-preview img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain; /* 비율 유지하며 컨테이너에 맞춤 */
            display: none; /* 초기에는 숨김, JS로 이미지 로드 시 표시 */
        }
        .image-preview .placeholder-text {
            display: block; /* 초기에는 표시 */
        }
        .image-preview i {
            font-size: 2em; /* 아이콘 크기 */
            margin-bottom: 5px;
        }


        /* 버튼 그룹 */
        .button-group {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 40px;
        }
        .button-group button {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, box-shadow 0.2s;
        }
        .button-group .submit-button {
            background-color: #007bff;
            color: white;
            box-shadow: 0 4px 10px rgba(0,123,255,0.2);
        }
        .button-group .submit-button:hover {
            background-color: #0056b3;
            box-shadow: 0 6px 15px rgba(0,123,255,0.3);
        }
        .button-group .cancel-button {
            background-color: #6c757d;
            color: white;
            box-shadow: 0 4px 10px rgba(108,117,125,0.2);
        }
        .button-group .cancel-button:hover {
            background-color: #5a6268;
            box-shadow: 0 6px 15px rgba(108,117,125,0.3);
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
            .form-group input[type="text"],
            .form-group input[type="date"],
            .form-group input[type="url"],
            .form-group select,
            .form-group textarea {
                width: calc(100% - 24px); /* 패딩 고려 */
            }
            .button-group {
                flex-direction: column;
                gap: 10px;
            }
            .button-group button {
                width: 100%;
                box-sizing: border-box;
            }
            .image-preview {
                width: 100%; /* 모바일에서 너비 꽉 채움 */
                height: 150px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>멘토링 · 컨설팅 · 교육 게시물 등록</h1>

    <form action="#" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="postTitle">제목:</label>
            <input type="text" id="postTitle" name="postTitle" placeholder="게시물 제목을 입력하세요." required>
        </div>

        <div class="form-group">
            <label for="postCategory">카테고리:</label>
            <select id="postCategory" name="postCategory" required>
                <option value="">-- 카테고리 선택 --</option>
                <option value="mentoring">멘토링</option>
                <option value="consulting">컨설팅</option>
                <option value="education">교육</option>
                <option value="support-program">지원사업</option>
                <option value="legal">법률지원</option>
            </select>
        </div>

        <div class="form-group">
            <label for="endDate">신청/모집 마감일:</label>
            <input type="date" id="endDate" name="endDate" required>
        </div>

        <div class="form-group">
            <label for="mainImage">대표 이미지:</label>
            <input type="file" id="mainImage" name="mainImage" accept="image/*">
            <small style="color: #777;">(게시물 목록에 표시될 이미지를 선택해주세요)</small>

            <div class="image-preview" id="mainImagePreview">
                <i class="fas fa-image"></i>
                <span class="placeholder-text">이미지 미리보기</span>
                <img src="#" alt="Image Preview">
            </div>
        </div>

        <div class="form-group">
            <label for="posterFile">포스터 파일:</label>
            <input type="file" id="posterFile" name="posterFile" accept="image/*, application/pdf">
            <small style="color: #777;">(상세 페이지에서 제공될 포스터/안내 파일 - PDF, 대형 이미지 등)</small>
        </div>

        <div class="form-group">
            <label for="postContent">상세 내용:</label>
            <textarea id="postContent" name="postContent" placeholder="게시물의 상세 내용을 입력하세요." required></textarea>
        </div>

        <div class="form-group">
            <label for="applyLink">신청/상세 페이지 링크:</label>
            <input type="url" id="applyLink" name="applyLink" placeholder="예: https://example.com/apply-form" required>
            <small style="color: #777;">(사용자가 '신청하기' 또는 '자세히 보기' 버튼을 클릭 시 이동할 링크)</small>
        </div>

        <div class="button-group">
            <button type="submit" class="submit-button">등록하기</button>
            <button type="button" class="cancel-button" onclick="window.history.back()">취소</button>
        </div>
    </form>
</div>

<script>
    // 이 스크립트 블록은 미리보기 기능을 구현하는 JavaScript 코드입니다.
    // 현재는 활성화되어 있지 않지만, 필요할 때 주석을 해제하고 사용하시면 됩니다.

    // document.getElementById('mainImage').addEventListener('change', function(event) {
    //     const [file] = event.target.files;
    //     const preview = document.getElementById('mainImagePreview');
    //     const img = preview.querySelector('img');
    //     const placeholderText = preview.querySelector('.placeholder-text');
    //     const icon = preview.querySelector('i');

    //     if (file) {
    //         img.src = URL.createObjectURL(file);
    //         img.style.display = 'block';
    //         placeholderText.style.display = 'none';
    //         icon.style.display = 'none';
    //     } else {
    //         img.src = '#';
    //         img.style.display = 'none';
    //         placeholderText.style.display = 'block';
    //         icon.style.display = 'block';
    //     }
    // });
</script>
</body>
</html>