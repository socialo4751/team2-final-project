<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>1:1 문의 관리 - 관리자 페이지</title>
    <style>
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background-color: #f8f9fa;
            color: #333;
            margin: 0;
            padding: 30px;
        }
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px;
            border: 1px solid #e0e0e0;
        }
        h2 {
            font-size: 24px;
            margin-top: 0;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #333;
        }
        .inquiry-wrapper {
            display: flex;
            gap: 30px;
        }
        .inquiry-details { flex: 2; }
        .inquiry-lists { flex: 1; }

        .panel {
            border: 1px solid #e9e9e9;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 25px;
        }
        .panel h3 { margin-top: 0; font-size: 18px; }
        .detail-item { font-size: 14px; margin-bottom: 12px; }
        .detail-item strong { display: inline-block; width: 80px; color: #555; }
        .content-box {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 4px;
            font-size: 14px;
            line-height: 1.6;
            min-height: 100px;
            white-space: pre-wrap;
        }
        .date-stamp { text-align: right; font-size: 12px; color: #888; margin-top: 10px; }

        textarea {
            width: 100%;
            height: 150px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            resize: vertical;
        }
        .button-group { text-align: center; margin-top: 20px; }
        .button-group button {
            padding: 10px 25px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            margin: 0 5px;
        }
        .btn-submit { background-color: #0d6efd; color: white; }
        .btn-delete { background-color: #dc3545; color: white; }

        .list-header { display: flex; justify-content: space-between; align-items: center; }
        .list-header span { font-size: 12px; color: #888; }
        .inquiry-list ul { list-style: none; padding: 0; margin-top: 10px; }
        .inquiry-list li {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            cursor: pointer;
        }
        .inquiry-list li:hover { background-color: #f5f5f5; }
        .inquiry-list li .date { font-size: 12px; color: #888; }

        .pagination { display: flex; justify-content: center; margin-top: 15px; }
        .pagination button { background: none; border: 1px solid #ccc; padding: 5px 10px; margin: 0 2px; }
        .pagination button.active { background-color: #0d6efd; color: white; border-color: #0d6efd; }
    </style>
</head>
<body>
<div class="main-container">
    <h2>1:1 문의 관리</h2>
    <div class="inquiry-wrapper">
        <div class="inquiry-details">
            <div class="panel">
                <h3>문의 상세 / 답변하기</h3>
                <div class="detail-item"><strong>분류:</strong> [지원자 관리 문의]</div>
                <div class="detail-item"><strong>이메일:</strong> bok@example.com</div>
                <div class="detail-item"><strong>이름:</strong> 한국은행</div>
                <div class="detail-item"><strong>회원종류:</strong> 기관회원</div>
                <div class="detail-item"><strong>제목:</strong> 지원자 리스트 엑셀 다운로드 관련 문의</div>
                <div class="detail-item"><strong>내용:</strong></div>
                <div class="content-box">안녕하세요, 회원운영 리사일잘할거같습니다.

                    왠지 글쓰기, 지원자 지원하기, 명단 확인 등의 확인 외에,
                    리스트를 엑셀 파일로 일괄 다운로드할 수 있는 기능이 보이지 않아 문의드립니다.

                    혹시 지원자 정보를 엑셀로 추출할 수 있는 기능이 따로 제공되고 있는지..
                    또는 관리자 화면에서 별도 설정이 필요한지 확인 부탁드립니다.

                    감사합니다.</div>
                <div class="date-stamp">작성일 : 2025-05-07</div>
            </div>
            <div class="panel">
                <h3>관리자 답변</h3>
                <textarea placeholder="답변을 입력하세요..."></textarea>
                <div class="date-stamp">답변일 : 2025-07-14</div>
                <div class="button-group">
                    <button class="btn-submit">답변 등록</button>
                    <button class="btn-delete">문의 삭제</button>
                </div>
            </div>
        </div>
        <div class="inquiry-lists">
            <div class="panel inquiry-list">
                <div class="list-header"><h3>미답변 목록</h3><span>총 7 건</span></div>
                <ul>
                    <li><span>오류발생</span><span class="date">작성일: 2025-05-08</span></li>
                    <li><span>이용 중 오류가 있어서 제보드립니다!</span><span class="date">작성일: 2025-05-07</span></li>
                    <li><span>지원자 리스트 엑셀 다운로드 관련 문의</span><span class="date">작성일: 2025-05-07</span></li>
                    <li><span>학교 전용 채용공고 등록 권한 및 절차 문...</span><span class="date">작성일: 2025-05-07</span></li>
                    <li><span>2025 상반기 채용공고 조회수 및 지원 통...</span><span class="date">작성일: 2025-05-07</span></li>
                </ul>
                <div class="pagination"><button>1</button><button class="active">2</button></div>
            </div>
            <div class="panel inquiry-list">
                <h3>답변완료 목록</h3>
                <ul>
                    <li><span>오류있습니다</span><span class="date">답변일: 2025-05-08</span></li>
                    <li><span>오류발생</span><span class="date">답변일: 2025-05-08</span></li>
                    <li><span>오류있어요</span><span class="date">답변일: 2025-05-07</span></li>
                    <li><span>이름 변경 부탁드려요 ㅠㅠ</span><span class="date">답변일: 2025-05-07</span></li>
                </ul>
                <div class="pagination"><button class="active">1</button></div>
            </div>
        </div>
    </div>
</div>
</body>
</html>