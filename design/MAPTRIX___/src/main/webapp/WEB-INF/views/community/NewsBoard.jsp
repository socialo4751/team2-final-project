<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상권 뉴스 게시판 - 화면정의서</title>
    <style>
        /* 기본 스타일링 (이전 게시판에서 재사용) */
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

        /* 뉴스 게시판 고유 스타일 */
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
            white-space: nowrap;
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
        .post-list td.source {
            font-size: 13px;
            color: #777;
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
            background-color: #007bff; /* 관리자 추가 버튼 느낌 */
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }

        /* 상세 페이지 스타일 (이전 게시판에서 재사용) */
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
        .post-detail .original-link {
            text-align: right;
            margin-top: 20px;
        }
        .post-detail .original-link a {
            display: inline-block;
            background-color: #00695c;
            color: white;
            padding: 8px 15px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 14px;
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

        /* 댓글 섹션은 뉴스 게시판에서는 제외 또는 제한적 사용 */
        /* .comments-section { display: none; } */


        /* 글쓰기/수정 폼 (이전 게시판에서 재사용) */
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
            <h2>상권 뉴스 게시판</h2>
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
                    <option value="author">언론사</option> </select>
                <input type="text" id="search-keyword" placeholder="검색어를 입력하세요">
                <button>검색</button>
            </div>

            <div class="write-button-area">
                <button type="button" class="btn-write" onclick="showWriteForm()">뉴스 등록</button>
            </div>

            <table class="post-list">
                <thead>
                    <tr>
                        <th>글 번호</th>
                        <th>제목</th>
                        <th>언론사</th>
                        <th>작성일</th>
                        <th>조회수</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>5</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(5); return false;">소상공인 지원 대책, 지역 상권에 활력 불어넣을까?</a></td>
                        <td class="source">연합뉴스</td>
                        <td>2024-07-14</td>
                        <td>210</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(4); return false;">MZ세대 겨냥 '힙한 상권' 뜨는 이유</a></td>
                        <td class="source">조선일보</td>
                        <td>2024-07-13</td>
                        <td>180</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(3); return false;">배달 앱 수수료 부담, 자영업자 '울상'</a></td>
                        <td class="source">한겨레</td>
                        <td>2024-07-12</td>
                        <td>300</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(2); return false;">위드 코로나 시대, 상권 지형도 변화 예고</a></td>
                        <td class="source">매일경제</td>
                        <td>2024-07-11</td>
                        <td>250</td>
                    </tr>
                    <tr>
                        <td>1</td>
                        <td class="post-title"><a href="#" onclick="showPostDetail(1); return false;">상권 활성화 위한 지자체-민간 협력 방안 모색</a></td>
                        <td class="source">서울경제</td>
                        <td>2024-07-10</td>
                        <td>150</td>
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
                    <span id="detail-source"></span> <span id="detail-date"></span>
                    <span id="detail-views"></span>
                </div>
                <div class="post-attachments" id="detail-attachments">
                    </div>
                <div class="post-content" id="detail-content">
                    </div>
                <div class="original-link">
                    <a id="detail-original-link" href="#" target="_blank">기사 원문 보기</a>
                </div>
            </div>

            <div class="detail-buttons">
                <button type="button" class="btn-list" onclick="showPostList()">목록으로</button>
                <button type="button" class="btn-edit" onclick="showEditForm()">수정</button>