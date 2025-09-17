<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>창업 후기 공유 게시판 - 화면정의서</title>
    <style>
        /* 기본 스타일링 (회원가입.html에서 재사용) */
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 960px; /* 게시판에 맞게 너비 확장 */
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

        /* 게시판 고유 스타일 */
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
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); /* 카드형 리스트 */
            gap: 20px;
            margin-bottom: 30px;
        }
        .post-card {
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            transition: transform 0.2s;
            cursor: pointer;
        }
        .post-card:hover {
            transform: translateY(-5px);
        }
        .post-card h3 {
            font-size: 18px;
            margin-top: 0;
            margin-bottom: 10px;
            color: #00695c;
        }
        .post-card p {
            font-size: 14px;
            color: #666;
            margin-bottom: 5px;
        }
        .post-card .post-meta {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            color: #999;
            margin-top: 15px;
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

        /* 상세 페이지 스타일 */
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

        /* 댓글 스타일 */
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
            width: auto; /* label width 조정 */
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
            <h2>창업 후기 공유 게시판</h2>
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
                <button>검색</button>
            </div>

            <div class="write-button-area">
                <button type="button" class="btn-write" onclick="showWriteForm()">글쓰기</button>
            </div>

            <div class="post-list">
                <div class="post-card" onclick="showPostDetail(1)">
                    <h3>[1] 성공적인 카페 창업 후기!</h3>
                    <p>작성자: 김철수</p>
                    <div class="post-meta">
                        <span>작성일: 2024-07-10</span>
                        <span>조회수: 125</span>
                    </div>
                </div>
                <div class="post-card" onclick="showPostDetail(2)">
                    <h3>[2] 온라인 쇼핑몰 시작의 모든 것</h3>
                    <p>작성자: 이영희</p>
                    <div class="post-meta">
                        <span>작성일: 2024-07-08</span>
                        <span>조회수: 98</span>
                    </div>
                </div>
                <div class="post-card" onclick="showPostDetail(3)">
                    <h3>[3] 요식업 창업, 이것만은 꼭!</h3>
                    <p>작성자: 박민수</p>
                    <div class="post-meta">
                        <span>작성일: 2024-07-05</span>
                        <span>조회수: 210</span>
                    </div>
                </div>
                <div class="post-card" onclick="showPostDetail(4)">
                    <h3>[4] IT 스타트업 초기 경험 공유</h3>
                    <p>작성자: 최지영</p>
                    <div class="post-meta">
                        <span>작성일: 2024-07-03</span>
                        <span>조회수: 75</span>
                    </div>
                </div>
                <div class="post-card" onclick="showPostDetail(5)">
                    <h3>[5] 프랜차이즈 가맹점 오픈 후기</h3>
                    <p>작성자: 한지훈</p>
                    <div class="post-meta">
                        <span>작성일: 2024-07-01</span>
                        <span>조회수: 150</span>
                    </div>
                </div>
                </div>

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
                </div>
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
                            <span>작성자: 익명1</span>
                            <span>2024-07-11 10:30</span>
                        </div>
                        <div class="comment-content">
                            좋은 후기 감사합니다! 저도 창업 준비 중인데 많은 도움이 되네요.
                        </div>
                        <div class="comment-actions">
                            <button type="button">수정</button>
                            <button type="button">삭제</button>
                        </div>
                    </div>
                    <div class="comment-item">
                        <div class="comment-meta">
                            <span>작성자: 창업꿈나무</span>
                            <span>2024-07-11 11:00</span>
                        </div>
                        <div class="comment-content">
                            궁금한 점이 있는데, 초기 자본은 어느 정도 드셨나요?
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
                title: "[1] 성공적인 카페 창업 후기!",
                author: "김철수",
                date: "2024-07-10",
                views: 125,
                attachments: ["cafe_plan.pdf", "interior_pics.zip"],
                content: "안녕하세요, 저는 작년에 작은 카페를 오픈하여 운영 중인 김철수입니다. 처음에는 막막했지만, 시장 조사부터 시작하여 인테리어, 메뉴 개발까지 하나하나 신경 썼습니다. 가장 중요한 것은 위치 선정과 차별화된 메뉴라고 생각합니다. 어려움도 많았지만, 고객들이 만족하는 모습을 볼 때마다 큰 보람을 느낍니다. 궁금한 점 있으시면 댓글 남겨주세요!"
            },
            2: {
                title: "[2] 온라인 쇼핑몰 시작의 모든 것",
                author: "이영희",
                date: "2024-07-08",
                views: 98,
                attachments: ["ecommerce_guide.pptx"],
                content: "온라인 쇼핑몰 창업을 꿈꾸는 분들을 위해 저의 경험을 공유합니다. 상품 소싱부터 마케팅, 고객 CS까지 모든 과정이 중요합니다. 특히, 초기에는 SNS 마케팅에 집중하여 트래픽을 확보하는 것이 중요하다고 생각합니다. 꾸준함이 성공의 비결입니다!"
            },
            3: {
                title: "[3] 요식업 창업, 이것만은 꼭!",
                author: "박민수",
                date: "2024-07-05",
                views: 210,
                attachments: [],
                content: "요식업 창업은 정말 쉽지 않습니다. 하지만 철저한 준비와 열정이 있다면 충분히 성공할 수 있습니다. 위생, 맛, 서비스 이 세 가지는 기본 중의 기본입니다. 그리고 예상치 못한 변수에 대비할 수 있는 위기관리 능력도 필수입니다. 모두 화이팅입니다!"
            },
            4: {
                title: "[4] IT 스타트업 초기 경험 공유",
                author: "최지영",
                date: "2024-07-03",
                views: 75,
                attachments: ["startup_pitch_deck.pdf"],
                content: "IT 스타트업은 아이디어가 중요하지만, 그 아이디어를 현실화시키는 실행력이 더 중요합니다. 팀 빌딩, 투자 유치, 그리고 끊임없는 개발과 개선이 필요합니다. 초기에는 재정적인 어려움이 있을 수 있지만, 열정을 잃지 않는 것이 중요합니다."
            },
            5: {
                title: "[5] 프랜차이즈 가맹점 오픈 후기",
                author: "한지훈",
                date: "2024-07-01",
                views: 150,
                attachments: ["franchise_agreement.docx"],
                content: "프랜차이즈 가맹점을 오픈하면서 느낀 점들을 공유합니다. 본사의 지원을 받을 수 있다는 장점이 있지만, 본사의 정책을 따라야 하는 부분도 있습니다. 상권 분석을 철저히 하고, 본사의 평판을 잘 알아보는 것이 중요합니다. 안정적인 창업을 원한다면 좋은 선택일 수 있습니다."
            }
        };

        const post = posts[postId];
        if (post) {
            document.getElementById('detail-title').textContent = post.title;
            document.getElementById('detail-author').textContent = `작성자: ${post.author}`;
            document.getElementById('detail-date').textContent = `작성일: ${post.date}`;
            document.getElementById('detail-views').textContent = `조회수: ${post.views}`;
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
            title: "[1] 성공적인 카페 창업 후기!",
            author: "김철수",
            content: "안녕하세요, 저는 작년에 작은 카페를 오픈하여 운영 중인 김철수입니다. 처음에는 막막했지만, 시장 조사부터 시작하여 인테리어, 메뉴 개발까지 하나하나 신경 썼습니다. 가장 중요한 것은 위치 선정과 차별화된 메뉴라고 생각합니다. 어려움도 많았지만, 고객들이 만족하는 모습을 볼 때마다 큰 보람을 느낍니다. 궁금한 점 있으시면 댓글 남겨주세요!"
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