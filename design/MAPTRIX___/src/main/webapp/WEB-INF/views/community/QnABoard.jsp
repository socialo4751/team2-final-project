<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Q&A 게시판 - 화면정의서</title>
    <style>
        /* 기본 스타일링 (회원가입.html 및 창업후기 게시판에서 재사용) */
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 960px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border: 1px solid #ddd;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }
        .board-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .board-header h2 {
            font-size: 24px;
            margin-bottom: 15px;
        }

        /* Q&A 게시판 고유 스타일 */
        .search-area {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
            gap: 10px;
        }
        .search-area select, .search-area input[type="date"], .search-area input[type="text"], .search-area button {
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .search-area button {
            background-color: #00695c;
            color: white;
            cursor: pointer;
        }

        .post-list {
            /* Q&A는 목록형 테이블로 변경 */
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }
        .post-list th, .post-list td {
            border: 1px solid #eee;
            padding: 12px;
            text-align: left;
        }
        .post-list th {
            background-color: #f8f8f8;
            font-weight: bold;
            white-space: nowrap; /* Prevent wrapping for headers */
        }
        .post-list tr:hover {
            background-color: #f5f5f5;
        }
        .post-list td:first-child {
            width: 70px; /* 글 번호 */
            text-align: center;
        }
        .post-list td.post-title a {
            color: #333;
            text-decoration: none;
            font-weight: bold;
        }
        .post-list td.post-title a:hover {
            text-decoration: underline;
            color: #00695c;
        }
        .post-list .status-completed {
            color: #00695c;
            font-weight: bold;
        }
        .post-list .status-pending {
            color: #dc3545;
            font-weight: bold;
        }
        .business-verified-mark {
            display: inline-block;
            background-color: #00695c;
            color: white;
            font-size: 10px;
            padding: 3px 6px;
            border-radius: 3px;
            margin-left: 5px;
            vertical-align: middle;
        }

        .pagination {
            text-align: center;
            margin-top: 30px;
        }
        .pagination a {
            display: inline-block;
            padding: 8px 12px;
            border: 1px solid #ddd;
            margin: 0 5px;
            text-decoration: none;
            color: #333;
            border-radius: 4px;
        }
        .pagination a.active {
            background-color: #00695c;
            color: white;
            border-color: #00695c;
        }

        .write-button-area {
            text-align: right;
            margin-bottom: 20px;
        }
        .write-button-area .btn-write {
            background-color: #dc3545;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }

        /* 상세 페이지 스타일 (창업후기 게시판에서 재사용) */
        .post-detail {
            border: 1px solid #eee;
            padding: 30px;
            margin-bottom: 30px;
            border-radius: 8px;
        }
        .post-detail h2 {
            font-size: 28px;
            margin-top: 0;
            margin-bottom: 15px;
            color: #00695c;
        }
        .post-detail .post-info {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            color: #777;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .post-detail .post-content {
            min-height: 200px;
            line-height: 1.6;
            color: #333;
            margin-bottom: 30px;
        }
        .post-detail .post-attachments {
            margin-bottom: 20px;
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .post-detail .post-attachments strong {
            display: block;
            margin-bottom: 5px;
        }
        .post-detail .post-attachments a {
            color: #00695c;
            text-decoration: none;
            margin-right: 10px;
        }

        .detail-buttons {
            text-align: center;
            margin-top: 30px;
        }
        .detail-buttons button {
            padding: 10px 20px;
            border: none;
            font-size: 15px;
            cursor: pointer;
            margin: 0 5px;
            border-radius: 4px;
        }
        .detail-buttons .btn-list {
            background-color: #6c757d;
            color: white;
        }
        .detail-buttons .btn-edit {
            background-color: #007bff;
            color: white;
        }
        .detail-buttons .btn-delete {
            background-color: #dc3545;
            color: white;
        }

        /* 댓글 스타일 (창업후기 게시판에서 재사용) */
        .comments-section {
            margin-top: 40px;
            border-top: 1px solid #eee;
            padding-top: 30px;
        }
        .comments-section h3 {
            font-size: 20px;
            margin-bottom: 20px;
            color: #00695c;
        }
        .comment-item {
            background-color: #f9f9f9;
            border: 1px solid #eee;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 4px;
        }
        .comment-item .comment-meta {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: #888;
            margin-bottom: 10px;
        }
        .comment-item .comment-content {
            font-size: 15px;
            line-height: 1.5;
        }
        .comment-item .comment-actions {
            text-align: right;
            margin-top: 10px;
        }
        .comment-item .comment-actions button {
            background: none;
            border: none;
            color: #00695c;
            cursor: pointer;
            font-size: 13px;
            margin-left: 10px;
        }

        .comment-form textarea {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            min-height: 80px;
            margin-bottom: 10px;
        }
        .comment-form button {
            background-color: #00695c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
        }

        /* 글쓰기/수정 페이지 스타일 (회원가입.html의 form-group 재사용) */
        .board-form .form-group label {
            width: auto;
        }
        .board-form input[type="text"],
        .board-form textarea {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .board-form textarea {
            min-height: 250px;
            resize: vertical;
        }
        .board-form .form-buttons {
            margin-top: 30px;
        }
        .board-form .form-buttons .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .board-form .form-buttons .btn-save {
            background-color: #00695c;
            color: white;
        }

    </style>
</head>
<body>

<div class="container">
    <main>
        <div class="board-header">
            <h2>Q&A 게시판</h2>
        </div>

        <div id="post-list-view">
            <div class="search-area">
                <input type="date" id="search-date-start">
                <span>~</span>
                <input type="date" id="search-date-end">
                <select id="search-type">
                    <option value="title_content">제목+내용</option>
                    <option value="title">제목</option>
                    <option value="content">내용</option>
                    <option value="author">작성자</option>
                </select>
                <input type="text" id="search-keyword" placeholder="검색어를 입력하세요">
                <select id="search-status">
                    <option value="">처리상태 (전체)</option>
                    <option value="completed">완료</option>
                    <option value="pending">미처리</option>
                </select>
                <button>검색</button>
            </div>

            <div class="write-button-area">
                <button type="button" class="btn-write" onclick="showWriteForm()">질문하기</button>
            </div>

            <table class="post-list">
                <thead>
                    <tr>
                        <th>글 번호</th>
                        <th>제목</th>
                        <th>작성자</th>
                        <th>작성일</th>
                        <th>조회수</th>
                        <th>처리상태</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>5</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(5); return false;">사업자등록증명원 첨부가 필수인가요?</a></td>
                        <td>박지민 <span class="business-verified-mark">사업자</span></td>
                        <td>2024-07-12</td>
                        <td>45</td>
                        <td class="status-pending">미처리</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(4); return false;">창업자금 대출 문의</a></td>
                        <td>김태훈</td>
                        <td>2024-07-10</td>
                        <td>88</td>
                        <td class="status-completed">완료</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(3); return false;">상권 분석 자료를 얻을 수 있을까요?</a></td>
                        <td>이지은 <span class="business-verified-mark">사업자</span></td>
                        <td>2024-07-08</td>
                        <td>120</td>
                        <td class="status-completed">완료</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(2); return false;">업종 변경 시 유의사항</a></td>
                        <td>정우진</td>
                        <td>2024-07-05</td>
                        <td>60</td>
                        <td class="status-pending">미처리</td>
                    </tr>
                    <tr>
                        <td>1</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(1); return false;">폐업 절차에 대한 질문입니다.</a></td>
                        <td>최수진</td>
                        <td>2024-07-03</td>
                        <td>95</td>
                        <td class="status-completed">완료</td>
                    </tr>
                    </tbody>
            </table>

            <div class="pagination">
                <a href="#">&laquo;</a>
                <a href="#" class="active">1</a>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">4</a>
                <a href="#">5</a>
                <a href="#">&raquo;</a>
            </div>
        </div>

        <div id="post-detail-view" style="display: none;">
            <div class="post-detail">
                <h2 id="detail-title"></h2>
                <div class="post-info">
                    <span id="detail-author"></span>
                    <span id="detail-date"></span>
                    <span id="detail-views"></span>
                    <span id="detail-status"></span> </div>
                <div class="post-attachments" id="detail-attachments">
                    </div>
                <div class="post-content" id="detail-content">
                    </div>
            </div>

            <div class="detail-buttons">
                <button type="button" class="btn-list" onclick="showPostList()">목록으로</button>
                <button type="button" class="btn-edit" onclick="showEditForm()">수정</button>
                <button type="button" class="btn-delete">삭제</button>
            </div>

            <div class="comments-section">
                <h3>댓글</h3>
                <div id="comments-list">
                    <div class="comment-item">
                        <div class="comment-meta">
                            <span>작성자: 관리자 <span class="business-verified-mark">운영자</span></span>
                            <span>2024-07-12 14:00</span>
                        </div>
                        <div class="comment-content">
                            안녕하세요. 문의주신 내용에 대해 답변드립니다. 사업자등록증명원은... (자세한 답변 내용)
                        </div>
                        <div class="comment-actions">
                            <button type="button">수정</button>
                            <button type="button">삭제</button>
                        </div>
                    </div>
                    <div class="comment-item">
                        <div class="comment-meta">
                            <span>작성자: 익명1</span>
                            <span>2024-07-12 15:10</span>
                        </div>
                        <div class="comment-content">
                            저도 같은 궁금증이 있었는데, 덕분에 해결되었습니다! 감사합니다.
                        </div>
                        <div class="comment-actions">
                            <button type="button">수정</button>
                            <button type="button">삭제</button>
                        </div>
                    </div>
                    </div>

                <div class="comment-form">
                    <textarea id="comment-text" placeholder="댓글을 입력하세요."></textarea>
                    <button type="button" onclick="submitComment()">댓글 등록</button>
                </div>
            </div>
        </div>

        <div id="post-form-view" style="display: none;">
            <form class="board-form" onsubmit="return false;">
                <div class="form-group">
                    <label for="post-title">제목</label>
                    <input type="text" id="post-title" name="post-title">
                </div>
                <div class="form-group">
                    <label for="post-author">작성자</label>
                    <input type="text" id="post-author" name="post-author" value="현재 로그인 사용자" readonly>
                </div>
                <div class="form-group">
                    <label for="post-attachments-input">첨부파일 <span class="optional">(선택)</span></label>
                    <input type="file" id="post-attachments-input" name="post-attachments" multiple>
                </div>
                <div class="form-group">
                    <label for="post-content">본문 내용</label>
                    <textarea id="post-content" name="post-content"></textarea>
                </div>
                <div class="form-buttons">
                    <button type="button" class="btn-cancel" onclick="showPostList()">취소</button>
                    <button type="button" class="btn-save" onclick="savePost()">등록</button>
                </div>
            </form>
        </div>

    </main>
</div>

<script>
    // JavaScript for toggling views and handling dummy data
    function showPostList() {
        document.getElementById('post-list-view').style.display = 'block';
        document.getElementById('post-detail-view').style.display = 'none';
        document.getElementById('post-form-view').style.display = 'none';
    }

    function showPostDetail(postId) {
        // Dummy data for demonstration
        const posts = {
            1: {
                title: "폐업 절차에 대한 질문입니다.",
                author: "최수진",
                isBusinessVerified: false,
                date: "2024-07-03",
                views: 95,
                status: "완료",
                attachments: [],
                content: "안녕하세요, 폐업을 준비 중인데 어떤 절차를 밟아야 하는지 궁금합니다. 필요한 서류나 유의사항이 있다면 알려주세요."
            },
            2: {
                title: "업종 변경 시 유의사항",
                author: "정우진",
                isBusinessVerified: false,
                date: "2024-07-05",
                views: 60,
                status: "미처리",
                attachments: [],
                content: "현재 운영 중인 사업의 업종을 변경하려고 합니다. 이때 세금이나 허가 관련해서 특별히 유의해야 할 사항이 있을까요?"
            },
            3: {
                title: "상권 분석 자료를 얻을 수 있을까요?",
                author: "이지은",
                isBusinessVerified: true,
                date: "2024-07-08",
                views: 120,
                status: "완료",
                attachments: ["request_data.pdf"],
                content: "새로운 사업을 시작하려고 하는데, 특정 지역의 상권 분석 자료를 볼 수 있는 방법이 있을까요? 어떤 데이터를 참고해야 할지 막막합니다."
            },
            4: {
                title: "창업자금 대출 문의",
                author: "김태훈",
                isBusinessVerified: false,
                date: "2024-07-10",
                views: 88,
                status: "완료",
                attachments: [],
                content: "창업을 위해 자금 대출을 알아보는 중입니다. 정부 지원 대출이나 다른 유리한 조건의 대출 상품이 있다면 추천 부탁드립니다."
            },
            5: {
                title: "사업자등록증명원 첨부가 필수인가요?",
                author: "박지민",
                isBusinessVerified: true,
                date: "2024-07-12",
                views: 45,
                status: "미처리",
                attachments: [],
                content: "게시판에 글을 작성하려는데 사업자등록증명원 첨부칸이 있습니다. 이 게시판 이용 시 반드시 첨부해야 하는 것인지 궁금합니다."
            }
        };

        const post = posts[postId];
        if (post) {
            document.getElementById('detail-title').textContent = post.title;
            document.getElementById('detail-author').innerHTML = `작성자: ${post.author} ${post.isBusinessVerified ? '<span class="business-verified-mark">사업자</span>' : ''}`;
            document.getElementById('detail-date').textContent = `작성일: ${post.date}`;
            document.getElementById('detail-views').textContent = `조회수: ${post.views}`;
            document.getElementById('detail-status').textContent = `처리상태: ${post.status}`;
            if (post.status === "완료") {
                document.getElementById('detail-status').classList.remove('status-pending');
                document.getElementById('detail-status').classList.add('status-completed');
            } else {
                document.getElementById('detail-status').classList.remove('status-completed');
                document.getElementById('detail-status').classList.add('status-pending');
            }

            document.getElementById('detail-content').textContent = post.content;

            const attachmentsDiv = document.getElementById('detail-attachments');
            attachmentsDiv.innerHTML = ''; // Clear previous attachments
            if (post.attachments && post.attachments.length > 0) {
                attachmentsDiv.innerHTML = '<strong>첨부파일:</strong> ';
                post.attachments.forEach(file => {
                    const link = document.createElement('a');
                    link.href = `#`; // 실제 파일 경로로 변경 필요
                    link.textContent = file;
                    link.download = file; // 다운로드 속성 추가
                    attachmentsDiv.appendChild(link);
                });
            } else {
                attachmentsDiv.innerHTML = '<strong>첨부파일:</strong> 없음';
            }

            document.getElementById('post-list-view').style.display = 'none';
            document.getElementById('post-detail-view').style.display = 'block';
            document.getElementById('post-form-view').style.display = 'none';
        }
    }

    function showWriteForm() {
        document.getElementById('post-form-view').style.display = 'block';
        document.getElementById('post-list-view').style.display = 'none';
        document.getElementById('post-detail-view').style.display = 'none';
        // Clear form fields for new post
        document.getElementById('post-title').value = '';
        document.getElementById('post-content').value = '';
        document.getElementById('post-attachments-input').value = ''; // Clear file input
        document.querySelector('.board-form .btn-save').textContent = '등록'; // Change button text to '등록'
    }

    function showEditForm() {
        // Populate form with current post details (for demonstration, assume post 1 is being edited)
        const postIdToEdit = 1; // In a real application, this would come from the URL or state
        const post = { // Dummy data for editing
            title: "폐업 절차에 대한 질문입니다.",
            author: "최수진",
            content: "안녕하세요, 폐업을 준비 중인데 어떤 절차를 밟아야 하는지 궁금합니다. 필요한 서류나 유의사항이 있다면 알려주세요."
        };

        document.getElementById('post-title').value = post.title;
        document.getElementById('post-author').value = post.author;
        document.getElementById('post-content').value = post.content;
        document.querySelector('.board-form .btn-save').textContent = '수정 완료'; // Change button text to '수정 완료'

        document.getElementById('post-form-view').style.display = 'block';
        document.getElementById('post-list-view').style.display = 'none';
        document.getElementById('post-detail-view').style.display = 'none';
    }

    function savePost() {
        // In a real application, this would send data to a server
        alert('게시글이 등록(또는 수정)되었습니다!');
        showPostList(); // Go back to list view after saving
    }

    function submitComment() {
        const commentText = document.getElementById('comment-text').value;
        if (commentText.trim() === '') {
            alert('댓글 내용을 입력해주세요.');
            return;
        }

        const commentsList = document.getElementById('comments-list');
        const newComment = document.createElement('div');
        newComment.classList.add('comment-item');
        newComment.innerHTML = `
            <div class="comment-meta">
                <span>작성자: 새로운 작성자</span>
                <span>${new Date().getFullYear()}-${String(new Date().getMonth() + 1).padStart(2, '0')}-${String(new Date().getDate()).padStart(2, '0')} ${String(new Date().getHours()).padStart(2, '0')}:${String(new Date().getMinutes()).padStart(2, '0')}</span>
            </div>
            <div class="comment-content">
                ${commentText}
            </div>
            <div class="comment-actions">
                <button type="button">수정</button>
                <button type="button">삭제</button>
            </div>
        `;
        commentsList.appendChild(newComment);
        document.getElementById('comment-text').value = ''; // Clear comment input
    }
</script>

</body>
</html>