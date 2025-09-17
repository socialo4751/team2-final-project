<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>새 게시물 등록 - [상권분석사이트 이름]</title>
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
            max-width: 800px;
            margin: 0 auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        h1 {
            font-size: 2em;
            color: #333;
            margin-top: 0;
            margin-bottom: 30px;
            text-align: center;
            padding-bottom: 15px;
            border-bottom: 2px solid #007bff;
            display: inline-block;
            margin-left: auto;
            margin-right: auto;
            display: block;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }

        .form-group input[type="text"],
        .form-group textarea {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 1em;
            box-sizing: border-box;
        }

        .form-group textarea {
            min-height: 200px;
            resize: vertical;
        }

        .form-group input[type="file"] {
            border: 1px solid #ddd;
            padding: 8px;
            border-radius: 6px;
            background-color: #f9f9f9;
        }

        /* 파일 미리보기 컨테이너 (썸네일 및 일반 이미지 공통) */
        .image-preview-area {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 15px;
        }
        /* 개별 이미지 미리보기 아이템 */
        .image-preview-item {
            position: relative;
            width: 100px; /* 미리보기 썸네일 크기 */
            height: 100px;
            border: 1px solid #eee;
            border-radius: 6px;
            overflow: hidden;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f0f0f0;
            flex-shrink: 0; /* 미리보기 아이템이 줄어들지 않도록 */
        }
        .image-preview-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        /* 이미지 제거 버튼 */
        .remove-image-btn {
            position: absolute;
            top: 5px;
            right: 5px;
            background-color: rgba(0, 0, 0, 0.6);
            color: white;
            border: none;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            font-size: 0.8em;
            display: flex;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            z-index: 10;
        }
        .remove-image-btn:hover {
            background-color: rgba(0, 0, 0, 0.8);
        }

        .button-group {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 30px;
        }

        .button-group .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1em;
            transition: background-color 0.2s, opacity 0.2s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-submit {
            background-color: #007bff;
            color: white;
        }
        .btn-submit:hover {
            background-color: #0056b3;
        }

        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #5a6268;
        }

        /* 반응형 디자인 */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            h1 {
                font-size: 1.8em;
            }
            .button-group {
                flex-direction: column;
                align-items: stretch;
            }
            .button-group .btn {
                width: 100%;
            }
            .image-preview-item {
                width: 80px;
                height: 80px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>새 게시물 등록</h1>
    <form id="postForm" action="#" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="postTitle">제목</label>
            <input type="text" id="postTitle" name="postTitle" placeholder="게시물 제목을 입력하세요." required>
        </div>

        <div class="form-group">
            <label for="thumbnailImage">썸네일 이미지 (1개만 첨부)</label>
            <input type="file" id="thumbnailImage" name="thumbnailImage" accept="image/*" onchange="previewThumbnail()">
            <div id="thumbnailPreviewContainer" class="image-preview-area">
            </div>
        </div>

        <div class="form-group">
            <label for="postContent">내용</label>
            <textarea id="postContent" name="postContent" placeholder="게시물 내용을 입력하세요." required></textarea>
        </div>

        <div class="form-group">
            <label for="postImages">상세 이미지 첨부 (최대 5개)</label>
            <input type="file" id="postImages" name="postImages[]" accept="image/*" multiple onchange="previewPostImages()">
            <div id="postImagesPreviewContainer" class="image-preview-area">
            </div>
        </div>

        <div class="form-group">
            <label for="postTags">해시태그 (쉼표로 구분)</label>
            <input type="text" id="postTags" name="postTags" placeholder="#역세권, #카페창업, #인테리어">
        </div>

        <div class="button-group">
            <button type="submit" class="btn btn-submit">등록</button>
            <button type="button" class="btn btn-cancel" onclick="location.href='showcase_board.html'">취소</button>
        </div>
    </form>
</div>

<script>
    const MAX_POST_IMAGES = 5; // 상세 이미지 최대 개수
    let selectedThumbnailFile = null; // 선택된 썸네일 파일
    let selectedPostImageFiles = []; // 선택된 상세 이미지 파일들

    // 썸네일 이미지 미리보기 함수
    function previewThumbnail() {
        const thumbnailInput = document.getElementById('thumbnailImage');
        const thumbnailPreviewContainer = document.getElementById('thumbnailPreviewContainer');
        const file = thumbnailInput.files[0];

        thumbnailPreviewContainer.innerHTML = ''; // 기존 미리보기 초기화
        selectedThumbnailFile = null; // 기존 파일 초기화

        if (file) {
            selectedThumbnailFile = file;
            const reader = new FileReader();
            reader.onload = (e) => {
                const previewItem = createPreviewItem(e.target.result, 'thumbnail');
                thumbnailPreviewContainer.appendChild(previewItem);
            };
            reader.readAsDataURL(file);
        }
    }

    // 상세 이미지 미리보기 함수
    function previewPostImages() {
        const postImagesInput = document.getElementById('postImages');
        const newFiles = Array.from(postImagesInput.files); // 새로 선택된 파일들

        // 기존 파일과 새로 선택된 파일들을 합칠 때 중복 제거
        const combinedFiles = [...selectedPostImageFiles];
        newFiles.forEach(newFile => {
            const isDuplicate = combinedFiles.some(existingFile =>
                existingFile.name === newFile.name && existingFile.size === newFile.size
            );
            if (!isDuplicate) {
                combinedFiles.push(newFile);
            }
        });

        if (combinedFiles.length > MAX_POST_IMAGES) {
            alert(`상세 이미지는 최대 ${MAX_POST_IMAGES}개까지만 첨부할 수 있습니다.`);
            // 최대 개수를 초과하면 초과된 파일은 제외하고 다시 설정
            selectedPostImageFiles = combinedFiles.slice(0, MAX_POST_IMAGES);
        } else {
            selectedPostImageFiles = combinedFiles;
        }

        // DataTransfer 객체를 사용하여 input[type="file"]의 파일을 업데이트
        const dataTransfer = new DataTransfer();
        selectedPostImageFiles.forEach(file => dataTransfer.items.add(file));
        postImagesInput.files = dataTransfer.files;

        renderPostImagePreviews();
    }

    // 상세 이미지 미리보기 렌더링 함수
    function renderPostImagePreviews() {
        const postImagesPreviewContainer = document.getElementById('postImagesPreviewContainer');
        postImagesPreviewContainer.innerHTML = ''; // 기존 미리보기 초기화

        selectedPostImageFiles.forEach((file, index) => {
            const reader = new FileReader();
            reader.onload = (e) => {
                const previewItem = createPreviewItem(e.target.result, 'postImage', index);
                postImagesPreviewContainer.appendChild(previewItem);
            };
            reader.readAsDataURL(file);
        });
    }

    // 미리보기 아이템 생성 함수 (공통)
    function createPreviewItem(src, type, index = null) {
        const previewItem = document.createElement('div');
        previewItem.classList.add('image-preview-item');
        previewItem.innerHTML = `
                <img src="${src}" alt="Image Preview">
                <button type="button" class="remove-image-btn" data-type="${type}" data-index="${index}"><i class="fas fa-times"></i></button>
            `;

        // 삭제 버튼 이벤트 리스너 추가
        previewItem.querySelector('.remove-image-btn').addEventListener('click', function() {
            const dataType = this.dataset.type;
            const dataIndex = this.dataset.index;

            if (dataType === 'thumbnail') {
                removeThumbnail();
            } else if (dataType === 'postImage') {
                removePostImage(parseInt(dataIndex));
            }
        });
        return previewItem;
    }

    // 썸네일 이미지 삭제 함수
    function removeThumbnail() {
        selectedThumbnailFile = null;
        document.getElementById('thumbnailImage').value = ''; // input 파일 초기화
        document.getElementById('thumbnailPreviewContainer').innerHTML = ''; // 미리보기 제거
    }

    // 상세 이미지 삭제 함수
    function removePostImage(index) {
        selectedPostImageFiles.splice(index, 1); // 배열에서 해당 인덱스 파일 제거

        // input[type="file"]의 파일 목록을 업데이트
        const postImagesInput = document.getElementById('postImages');
        const dataTransfer = new DataTransfer();
        selectedPostImageFiles.forEach(file => dataTransfer.items.add(file));
        postImagesInput.files = dataTransfer.files;

        renderPostImagePreviews(); // 미리보기 다시 렌더링
    }

    // 폼 제출 시 유효성 검사 (예시)
    document.getElementById('postForm').addEventListener('submit', function(event) {
        const title = document.getElementById('postTitle').value.trim();
        const content = document.getElementById('postContent').value.trim();

        if (title === '' || content === '') {
            alert('제목과 내용을 모두 입력해주세요.');
            event.preventDefault(); // 폼 제출 방지
            return;
        }

        // 썸네일 이미지는 필수로 할 경우
        if (!selectedThumbnailFile) {
            alert('썸네일 이미지를 첨부해주세요.');
            event.preventDefault();
            return;
        }

        // 상세 이미지는 필수가 아닐 경우 (필수라면 아래 주석 해제)
        /*
        if (selectedPostImageFiles.length === 0) {
            alert('상세 이미지를 최소 1개 이상 첨부해주세요.');
            event.preventDefault();
            return;
        }
        */

        alert('게시물이 성공적으로 등록되었습니다! (실제 서버 전송은 구현 필요)');
        // 실제 서버로 데이터를 전송하는 로직은 여기에 추가해야 합니다.
        // FormData 객체를 사용하여 서버로 보낼 수 있습니다.
        // const formData = new FormData(this); // 폼의 모든 데이터를 포함
        // formData.append('thumbnailFile', selectedThumbnailFile);
        // selectedPostImageFiles.forEach((file, i) => {
        //     formData.append(`postImages[${i}]`, file);
        // });
        // fetch('YOUR_SERVER_ENDPOINT', { method: 'POST', body: formData })
        // .then(response => response.json())
        // .then(data => console.log(data))
        // .catch(error => console.error('Error:', error));

        event.preventDefault(); // 실제 제출을 막고 테스트를 위해
    });
</script>
</body>
</html>