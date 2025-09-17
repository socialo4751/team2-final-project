<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>오픈 채팅방 - 화면정의서</title>
    <style>
        /* 기본 스타일링 (이전 게시판에서 재사용) */
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 0;
            padding: 20px;
            display: flex;
            flex-direction: column;
            min-height: 100vh; /* 전체 화면 높이 사용 */
        }
        .container {
            max-width: 800px; /* 채팅방에 맞게 너비 조정 */
            margin: 0 auto;
            background-color: #fff;
            padding: 20px 30px; /* 상하 패딩 조정 */
            border: 1px solid #ddd;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            flex-grow: 1; /* 컨테이너가 가능한 모든 공간을 차지하도록 */
            overflow: hidden; /* 내부 스크롤 처리 */
        }
        .chat-header {
            text-align: center;
            margin-bottom: 20px;
        }
        .chat-header h2 {
            font-size: 24px;
            margin-bottom: 10px;
        }

        /* 채팅방 고유 스타일 */
        .chat-messages {
            flex-grow: 1; /* 메시지 영역이 확장되도록 */
            border: 1px solid #e0e0e0;
            padding: 15px;
            overflow-y: auto; /* 메시지가 많아지면 스크롤 */
            margin-bottom: 15px;
            background-color: #f9f9f9;
            border-radius: 5px;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .message-item {
            display: flex;
            align-items: flex-start;
        }
        .message-item.own { /* 내가 보낸 메시지 */
            justify-content: flex-end;
        }
        .message-item.other { /* 다른 사람이 보낸 메시지 */
            justify-content: flex-start;
        }

        .message-content {
            max-width: 70%;
            padding: 10px 15px;
            border-radius: 18px; /* 말풍선 모양 */
            line-height: 1.4;
            word-wrap: break-word; /* 긴 단어 줄바꿈 */
        }
        .message-item.other .message-content {
            background-color: #e0e0e0;
            color: #333;
            border-bottom-left-radius: 3px; /* 꼬리 부분 */
        }
        .message-item.own .message-content {
            background-color: #00695c; /* 테마 색상 사용 */
            color: white;
            border-bottom-right-radius: 3px; /* 꼬리 부분 */
        }

        .message-meta {
            font-size: 11px;
            color: #888;
            margin-top: 5px;
            display: block; /* 시간도 줄바꿈 */
        }
        .message-item.own .message-meta {
            text-align: right;
            margin-right: 10px;
        }
        .message-item.other .message-meta {
            text-align: left;
            margin-left: 10px;
        }

        .message-sender {
            font-weight: bold;
            font-size: 12px;
            margin-bottom: 3px;
        }

        .chat-input-area {
            display: flex;
            gap: 10px;
            padding-top: 10px;
            border-top: 1px solid #eee;
        }
        .chat-input-area #message-input {
            flex-grow: 1;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }
        .chat-input-area button {
            background-color: #00695c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            white-space: nowrap; /* 버튼 텍스트 줄바꿈 방지 */
        }
        .chat-input-area button:hover {
            opacity: 0.9;
        }

        /* 접속 상태 메시지 */
        .status-message {
            text-align: center;
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<div class="container">
    <header class="chat-header">
        <h2>오픈 채팅방</h2>
        <p class="status-message" id="connection-status">연결 중...</p>
    </header>

    <main class="chat-main">
        <div class="chat-messages" id="chat-messages">
            <div class="message-item other">
                <div>
                    <div class="message-sender">운영자</div>
                    <div class="message-content">안녕하세요! 오픈 채팅방에 오신 것을 환영합니다.</div>
                    <span class="message-meta">2024-07-14 10:00</span>
                </div>
            </div>
            <div class="message-item other">
                <div>
                    <div class="message-sender">김철수</div>
                    <div class="message-content">반갑습니다! 여기서 창업 관련 질문해도 되나요?</div>
                    <span class="message-meta">2024-07-14 10:05</span>
                </div>
            </div>
            <div class="message-item own">
                <div>
                    <div class="message-content">네, 자유롭게 질문하고 정보 공유해주세요!</div>
                    <span class="message-meta">2024-07-14 10:06</span>
                </div>
            </div>
        </div>

        <div class="chat-input-area">
          
            <input type="text" id="message-input" placeholder="메시지를 입력하세요..." autofocus>
            <button id="send-button">전송</button>
        </div>
    </main>
</div>

<script>
    const chatMessages = document.getElementById('chat-messages');
    const messageInput = document.getElementById('message-input');
    const usernameInput = document.getElementById('username-input');
    const sendButton = document.getElementById('send-button');
    const connectionStatus = document.getElementById('connection-status');

    // WebSocket 서버 주소 (실제 서버 주소로 변경해야 합니다)
    const WS_URL = 'ws://localhost:8080'; // 예시: 로컬에서 실행되는 서버

    let socket;

    function connectWebSocket() {
        socket = new WebSocket(WS_URL);

        socket.onopen = (event) => {
            console.log('WebSocket 연결 성공:', event);
            connectionStatus.textContent = '연결됨';
            connectionStatus.style.color = '#00695c';
            // 사용자 이름 기본값 설정 (브라우저 저장 기능 등 활용 가능)
            if (!usernameInput.value) {
                usernameInput.value = '익명' + Math.floor(Math.random() * 1000);
            }
            messageInput.focus();
        };

        socket.onmessage = (event) => {
            console.log('메시지 수신:', event.data);
            try {
                const messageData = JSON.parse(event.data);
                displayMessage(messageData.sender, messageData.content, messageData.timestamp, messageData.isOwn);
            } catch (e) {
                console.error('메시지 파싱 오류:', e);
                displayMessage('시스템', event.data, new Date().toLocaleTimeString(), false); // 파싱 실패 시 일반 텍스트로 표시
            }
        };

        socket.onclose = (event) => {
            console.log('WebSocket 연결 종료:', event);
            connectionStatus.textContent = '연결 끊김. 재연결 시도 중...';
            connectionStatus.style.color = '#dc3545';
            // 일정 시간 후 재연결 시도
            setTimeout(connectWebSocket, 3000);
        };

        socket.onerror = (error) => {
            console.error('WebSocket 오류:', error);
            connectionStatus.textContent = '오류 발생! 재연결 시도 중...';
            connectionStatus.style.color = '#dc3545';
            socket.close(); // 오류 발생 시 강제 종료 후 재연결 시도
        };
    }

    function sendMessage() {
        const username = usernameInput.value.trim();
        const message = messageInput.value.trim();

        if (username === '') {
            alert('사용자 이름을 입력해주세요.');
            usernameInput.focus();
            return;
        }

        if (message === '') {
            alert('메시지를 입력해주세요.');
            messageInput.focus();
            return;
        }

        if (socket.readyState === WebSocket.OPEN) {
            const messagePayload = {
                sender: username,
                content: message,
                timestamp: new Date().toISOString(), // ISO 형식으로 전송
                // isOwn: true // 서버에서 누가 보냈는지 식별하여 isOwn을 설정하는 것이 더 좋음
            };
            socket.send(JSON.stringify(messagePayload));
            messageInput.value = '';
            messageInput.focus();
        } else {
            alert('WebSocket 연결이 끊어졌습니다. 잠시 후 다시 시도해주세요.');
            console.warn('WebSocket이 연결되지 않음. ReadyState:', socket.readyState);
        }
    }

    function displayMessage(sender, content, timestamp, isOwn) {
        const messageItem = document.createElement('div');
        messageItem.classList.add('message-item');
        messageItem.classList.add(isOwn ? 'own' : 'other');

        const messageContentWrapper = document.createElement('div');

        if (!isOwn) { // 다른 사람이 보낸 메시지에만 발신자 표시
            const senderSpan = document.createElement('div');
            senderSpan.classList.add('message-sender');
            senderSpan.textContent = sender;
            messageContentWrapper.appendChild(senderSpan);
        }

        const contentDiv = document.createElement('div');
        contentDiv.classList.add('message-content');
        contentDiv.textContent = content;
        messageContentWrapper.appendChild(contentDiv);

        const timeSpan = document.createElement('span');
        timeSpan.classList.add('message-meta');
        // ISO 시간을 읽기 좋은 형식으로 변환
        const date = new Date(timestamp);
        timeSpan.textContent = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')} ${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`;
        messageContentWrapper.appendChild(timeSpan);


        messageItem.appendChild(messageContentWrapper);
        chatMessages.appendChild(messageItem);

        // 스크롤을 항상 최하단으로 유지
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }

    // 이벤트 리스너
    sendButton.addEventListener('click', sendMessage);
    messageInput.addEventListener('keypress', (event) => {
        if (event.key === 'Enter') {
            sendMessage();
        }
    });

    // 페이지 로드 시 WebSocket 연결 시도
    window.addEventListener('load', connectWebSocket);
</script>

</body>
</html>