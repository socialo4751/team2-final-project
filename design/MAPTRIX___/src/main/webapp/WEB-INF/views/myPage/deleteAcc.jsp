<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <%@ include file="/WEB-INF/views/include/topBar.jsp" %>
    <title>회원 탈퇴</title>
    <style>
        /* --- 상단바(topBar) CSS --- */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        ul {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        header {
            width: 100%;
            border-bottom: 1px solid #e0e0e0;
        }

        .top-utility-bar {
            background-color: #f8f9fa;
            padding: 4px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 12px;
            color: #555;
            border-bottom: 1px solid #e9ecef;
        }

        .top-utility-bar .left-links a,
        .top-utility-bar .right-links a,
        .top-utility-bar .right-links span {
            margin: 0 10px;
            display: inline-block;
        }
        
        .btn-consult {
            background-color: #19a538;
            color: white;
            font-weight: bold;
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 13px;
        }

        .main-navigation-bar {
            background-color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 50px;
        }

        .logo {
            display: flex;
            align-items: center;
            font-weight: bold;
        }
        .logo .main-title {
            font-size: 28px;
            color: #2c2f79;
        }
        .logo .sub-title {
            font-size: 28px;
            color: #19a538;
            margin-left: 8px;
        }

        .main-menu {
            display: flex;
        }

        .main-menu li a {
            padding: 10px 20px;
            font-size: 18px;
            font-weight: bold;
            color: #333;
            transition: color 0.2s ease-in-out;
        }
        .main-menu li a:hover {
            color: #19a538;
        }

        /* --- 본문 중앙 컨테이너 배치 관련 CSS --- */
        body {
            display: flex;
            flex-direction: column;    /* 세로 방향! */
            align-items: center;       /* 가로 중앙 정렬 */
            min-height: 100vh;
            background-color: #f4f7f6;
            color: #333;
        }

        /* 회원 탈퇴 폼 컨테이너 */
        .container {
            max-width: 600px;
            width: 90%;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            padding: 40px;
            text-align: center;
            margin: 40px auto 0 auto;
        }
        .header {
            margin-bottom: 30px;
            border-bottom: 1px solid #eee;
            padding-bottom: 20px;
        }
        .header h2 {
            font-size: 2.2em;
            color: #e74c3c;
            margin-bottom: 10px;
        }
        .header p {
            font-size: 1.1em;
            color: #7f8c8d;
        }
        .warning-section {
            background-color: #fceaea;
            border: 1px solid #e74c3c;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 30px;
            text-align: left;
        }
        .warning-section ul {
            list-style-type: disc;
            padding-left: 20px;
            margin: 0;
            color: #c0392b;
            font-size: 0.95em;
            line-height: 1.6;
        }
        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }
        .form-group select,
        .form-group input[type="password"],
        .form-group textarea {
            width: calc(100% - 22px);
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1em;
            box-sizing: border-box;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }
        .form-actions {
            margin-top: 30px;
        }
        .form-actions button {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1.1em;
            margin: 0 10px;
            transition: background-color 0.2s ease;
        }
        .btn-withdraw {
            background-color: #e74c3c;
            color: white;
        }
        .btn-withdraw:hover {
            background-color: #c0392b;
        }
        .btn-cancel {
            background-color: #95a5a6;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #7f8c8d;
        }

        /* (선택) 모바일 대응 */
        @media (max-width: 700px) {
            .main-navigation-bar, .top-utility-bar, .container {
                padding-left: 10px !important;
                padding-right: 10px !important;
            }
            .main-menu li a {
                padding: 10px 10px;
                font-size: 15px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>회원 탈퇴 😢</h2>
        <p>서비스를 탈퇴하시기 전에 아래 내용을 확인해 주세요.</p>
    </div>

    <div class="warning-section">
        <h3>탈퇴 전 주의사항</h3>
        <ul>
            <li>회원 탈퇴 시 모든 개인 정보 및 서비스 이용 기록이 즉시 삭제됩니다.</li>
            <li>삭제된 정보는 복구할 수 없으니 신중하게 결정해 주세요.</li>
            <li>보유하신 포인트, 쿠폰, 이용권 등은 모두 소멸됩니다.</li>
            <li>작성하신 게시물(게시글, 댓글 등)은 삭제되지 않으며, 탈퇴 후에는 수정 또는 삭제가 불가능합니다.</li>
            <li>서비스 재가입은 가능하나, 탈퇴 전 정보는 연동되지 않습니다.</li>
        </ul>
    </div>

    <form id="withdrawForm">
        <div class="form-group">
            <label for="reason">탈퇴 사유 (선택)</label>
            <select id="reason">
                <option value="">선택해 주세요</option>
                <option value="개인 정보 보호">개인 정보 보호</option>
                <option value="서비스 불만족">서비스 불만족</option>
                <option value="잦은 알림">잦은 알림/광고</option>
                <option value="다른 서비스 이용">다른 서비스 이용</option>
                <option value="사용 빈도 낮음">사용 빈도 낮음</option>
                <option value="기타">기타</option>
            </select>
        </div>
        <div class="form-group">
            <label for="reasonDetail">기타 사유 (자세히)</label>
            <textarea id="reasonDetail" placeholder="탈퇴 사유를 자세히 알려주시면 서비스 개선에 큰 도움이 됩니다." rows="3"></textarea>
        </div>
        <div class="form-group">
            <label for="password">비밀번호 확인</label>
            <input type="password" id="password" required placeholder="비밀번호를 입력하여 본인 확인">
        </div>
        <div class="form-actions">
            <button type="submit" class="btn-withdraw">회원 탈퇴</button>
            <button type="button" class="btn-cancel" onclick="history.back()">취소</button>
        </div>
    </form>
</div>

<script>
    document.getElementById('withdrawForm').addEventListener('submit', function(event) {
        event.preventDefault();

        const password = document.getElementById('password').value;
        const reason = document.getElementById('reason').value;
        const reasonDetail = document.getElementById('reasonDetail').value;

        if (password === '') {
            alert('비밀번호를 입력해주세요.');
            return;
        }

        if (confirm('정말로 회원 탈퇴를 진행하시겠습니까?\n모든 데이터는 삭제되며 복구할 수 없습니다.')) {
            alert('회원 탈퇴가 완료되었습니다.\n서비스를 이용해 주셔서 감사합니다.');
            window.location.href = '/';
        }
    });
</script>
</body>
</html>
