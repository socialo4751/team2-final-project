<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>오픈 API 서비스</title>
    <style>
        /* 기본 스타일 초기화 */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
            background-color: #f8f9fa;
        }
        * { box-sizing: border-box; }

        /* 페이지 컨테이너 */
        .page-container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px;
        }

        /* 페이지 헤더 */
        .page-header h1 { font-size: 28px; margin: 0 0 20px 0; }
        .breadcrumb { font-size: 14px; color: #888; margin-bottom: 20px; text-align: right; }
        .breadcrumb a { color: #888; text-decoration: none; }

        /* 정보 안내 박스 */
        .info-box {
            background-color: #e8f5e9; border: 1px solid #a5d6a7;
            padding: 20px; margin-bottom: 30px; border-radius: 8px;
            font-size: 14px; line-height: 1.6;
        }

        /* 목록 컨트롤 영역 (검색, 총계) */
        .list-controls {
            display: flex; justify-content: space-between;
            align-items: center; margin-bottom: 15px;
        }
        .list-controls .total-count { font-weight: bold; }
        .list-controls .total-count span { color: #19a538; }
        .search-form input { border: 1px solid #ccc; padding: 8px 12px; border-radius: 5px 0 0 5px; }
        .search-form button {
            border: none; background-color: #555; color: white;
            padding: 8px 15px; border-radius: 0 5px 5px 0; font-weight: bold; cursor: pointer;
        }
        
        /* API 목록 테이블 */
        .api-list-table {
            width: 100%; border-collapse: collapse; background-color: white;
            border-radius: 8px; overflow: hidden; border: 1px solid #e0e0e0;
        }
        .api-list-table th, .api-list-table td {
            padding: 15px; text-align: center; border-bottom: 1px solid #f0f0f0; font-size: 14px;
        }
        .api-list-table thead th { background-color: #f8f9fa; font-weight: bold; color: #333; }
        .api-list-table td.api-name { color: #007bff; font-weight: bold; cursor: pointer; }
        .api-list-table td.api-name:hover { text-decoration: underline; }
        .api-list-table .btn-apply {
            background-color: #19a538; color: white; border: none;
            padding: 8px 18px; border-radius: 5px; font-weight: bold; cursor: pointer;
        }

        /* 페이지네이션 */
        .pagination { display: flex; justify-content: center; margin-top: 30px; }
        .pagination a, .pagination strong {
            color: #555; padding: 8px 12px; margin: 0 4px;
            border-radius: 4px; text-decoration: none;
        }
        .pagination a:hover { background-color: #eee; }
        .pagination strong { background-color: #19a538; color: white; font-weight: bold; }

        /* --- 모달 공통 스타일 --- */
        .modal-overlay {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.6); display: none;
            justify-content: center; align-items: center; z-index: 1000;
        }
        .modal-content {
            background: white; padding: 0; border-radius: 8px;
            width: 90%; box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            max-height: 90vh; display: flex; flex-direction: column;
        }
        .modal-header {
            display: flex; justify-content: space-between; align-items: center;
            padding: 20px 25px; border-bottom: 1px solid #eee;
        }
        .modal-header h3 { margin: 0; font-size: 20px; }
        .close-button { background: none; border: none; font-size: 28px; cursor: pointer; color: #aaa; }
        .modal-body { padding: 25px; overflow-y: auto; }
        .modal-footer {
            padding: 20px 25px; border-top: 1px solid #eee;
            text-align: right; background-color: #f8f9fa;
        }
        .modal-footer button {
            background-color: #19a538; color: white; border: none;
            padding: 10px 25px; font-size: 15px; font-weight: bold;
            border-radius: 5px; cursor: pointer;
        }
        
        /* --- 상세정보 모달 스타일 --- */
        #apiDetailModal .modal-content { max-width: 800px; }
        .detail-info-table { width: 100%; border-collapse: collapse; }
        .detail-info-table th, .detail-info-table td { border: 1px solid #ddd; padding: 12px; font-size: 14px; }
        .detail-info-table th { background-color: #f8f9fa; font-weight: bold; width: 20%; text-align: center; }
        #modalRequestUrl { background-color: #222; color: #eee; font-family: monospace; padding: 15px; border-radius: 5px; }
        .preview-image { margin-top: 20px; text-align: center; }
        .preview-image img { max-width: 100%; border: 1px solid #ddd; border-radius: 5px; }
        
        /* --- 신청하기 모달 스타일 --- */
        #applyModal .modal-content { max-width: 700px; }
        .apply-form .notice { color: #d9534f; margin-bottom: 20px; font-size: 14px; font-weight: bold; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .form-group { margin-bottom: 15px; }
        .form-group.full-width { grid-column: 1 / -1; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 8px; font-size: 14px; }
        .form-group label.required::after { content: ' *'; color: #d9534f; }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px;
        }
        .form-group textarea { height: 100px; resize: vertical; }
        .address-group { display: flex; gap: 10px; }
        .address-group input { flex-grow: 1; }
        .address-group button { border: 1px solid #ccc; background: #eee; font-weight: bold; padding: 0 15px; border-radius: 5px; }
        .file-drop-zone {
            border: 2px dashed #ccc; border-radius: 8px; padding: 30px;
            text-align: center; color: #888;
        }
    </style>
</head>
<body>

    <div class="page-container">
        <header class="page-header"><div class="breadcrumb"><a href="#">홈</a> &gt; <a href="#">API 서비스</a> &gt; <strong>오픈 API 신청</strong></div><h1>오픈 API 서비스</h1></header>
        <div class="info-box">맵트릭스에서 제공하는 API는 iFrame 방식으로 제공되며, 다른 방식의 데이터 제공이 필요한 경우 공공데이터포털을 참고해주시기 바랍니다. <br>API를 사용하시려면 먼저 인증키(IKey)를 발급받으셔야 하며, 신청 결과는 메일로 발송됩니다.</div>
        <div class="list-controls"><div class="total-count">총 <span>4</span>종의 API가 있습니다.</div><form class="search-form"><input type="text" placeholder="API명 검색"><button>검색</button></form></div>
        <table class="api-list-table">
            <thead><tr><th>번호</th><th>구분</th><th>API명</th><th>API설명</th><th>신청</th></tr></thead>
            <tbody>
                <tr><td>4</td><td>상권정보</td><td class="api-name" data-api-id="sales">구별 평균 매출 데이터</td><td>선택한 지역(구)의 업종별 월 평균 매출 정보를 제공합니다.</td><td><button class="btn-apply">신청</button></td></tr>
                <tr><td>3</td><td>상권정보</td><td class="api-name" data-api-id="delivery">배달현황 데이터</td><td>선택한 지역의 시간대별, 업종별 배달 주문 건수 현황을 제공합니다.</td><td><button class="btn-apply">신청</button></td></tr>
                <tr><td>2</td><td>트렌드분석</td><td class="api-name" data-api-id="keyword">키워드분석 API</td><td>특정 키워드와 관련된 연관어 및 언급량 순위를 제공합니다.</td><td><button class="btn-apply">신청</button></td></tr>
                <tr><td>1</td><td>상권정보</td><td class="api-name" data-api-id="storeStatus">최근 창폐업 수 API</td><td>선택한 기간 내의 창업 및 폐업 매장 수를 업종별로 제공합니다.</td><td><button class="btn-apply">신청</button></td></tr>
            </tbody>
        </table>
        <div class="pagination"><a href="#">&laquo;</a><strong>1</strong><a href="#">&raquo;</a></div>
    </div>
    
    <div id="apiDetailModal" class="modal-overlay">
        <div class="modal-content"><div class="modal-header"><h3>상세정보조회</h3><button class="close-button">&times;</button></div><div class="modal-body"><table class="detail-info-table"><tbody><tr><th rowspan="4">서비스 정보</th><td>서비스명(국문)</td><td id="modalApiNameKr"></td></tr><tr><td>서비스명(영문)</td><td id="modalApiNameEn"></td></tr><tr><td>서비스 설명</td><td id="modalApiDesc"></td></tr><tr><td>Request URL (사용예시)</td><td><pre id="modalRequestUrl"></pre></td></tr><tr><th rowspan="2">서비스 보안</th><td>서비스 인증/권한</td><td id="modalAuth"></td></tr><tr><td>전송 포맷</td><td>JSON, XML</td></tr></tbody></table><div class="preview-image"><img id="modalPreviewImg" src="" alt="서비스 미리보기"></div></div><div class="modal-footer"><button>iFrame 복사</button></div></div>
    </div>
    
    <div id="applyModal" class="modal-overlay">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="applyModalTitle">API 활용 인증키 신청</h3>
                <button class="close-button">&times;</button>
            </div>
            <div class="modal-body">
                <form class="apply-form">
                    <p class="notice">※ 발급된 인증키는 작성된 이메일주소로 발송됩니다.</p>
                    <div class="form-grid">
                        <div class="form-group"><label for="appName" class="required">신청자명</label><input type="text" id="appName"></div>
                        <div class="form-group"><label for="appContact" class="required">연락처</label><input type="text" id="appContact"></div>
                        <div class="form-group full-width"><label for="appEmail" class="required">이메일주소</label><input type="email" id="appEmail"></div>
                        <div class="form-group"><label for="appOrgType" class="required">기관구분코드 선택</label><select id="appOrgType"><option>선택</option><option>개인</option><option>기관</option></select></div>
                        <div class="form-group"><label for="appOrgName" class="required">소속명</label><input type="text" id="appOrgName"></div>
                        <div class="form-group full-width">
                            <label for="appAddress">주소 (정확한 위치 정보가 필요한 경우)</label>
                            <div class="address-group"><input type="text" id="appAddress" readonly><button type="button">주소검색</button></div>
                        </div>
                        <div class="form-group full-width">
                            <label for="appPurpose" class="required">활용목적설명</label>
                            <textarea id="appPurpose"></textarea>
                        </div>
                        <div class="form-group full-width">
                            <label>파일 첨부</label>
                            <div class="file-drop-zone">파일을 드래그하여 첨부할 수 있습니다.</div>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer"><button type="submit">신청</button></div>
        </div>
    </div>

    <script>
        // --- 기존 스크립트 (상세정보 모달) ---
        const apiDetails = {
            sales: { nameKr: '구별 평균 매출 데이터', nameEn: 'AvgSalesByDistrict', desc: '선택한 지역(구)의 업종별 월 평균 매출 정보를 제공합니다.', requestUrl: '<iframe src=".../api/sales?region=유성구&ikey=발급받은인증키"></iframe>', auth: '[ ] 서비스 인증 Key (IKey) [*필수]', preview: 'https://i.imgur.com/G4Y2K7X.png' },
            delivery: { nameKr: '배달현황 데이터', nameEn: 'DeliveryStatus', desc: '선택한 지역의 시간대별, 업종별 배달 주문 건수 현황을 제공합니다.', requestUrl: '<iframe src=".../api/delivery?region=서구&ikey=발급받은인증키"></iframe>', auth: '[ ] 서비스 인증 Key (IKey) [*필수]', preview: 'https://i.imgur.com/G4Y2K7X.png' },
            keyword: { nameKr: '키워드분석 API', nameEn: 'KeywordAnalysis', desc: '특정 키워드와 관련된 연관어 및 언급량 순위를 제공합니다.', requestUrl: '<iframe src=".../api/keyword?query=소상공인&ikey=발급받은인증키"></iframe>', auth: '[ ] 서비스 인증 Key (IKey) [*필수]', preview: 'https://i.imgur.com/8zR5k2R.png' },
            storeStatus: { nameKr: '최근 창폐업 수 API', nameEn: 'StoreStatus', desc: '선택한 기간 내의 창업 및 폐업 매장 수를 업종별로 제공합니다.', requestUrl: '<iframe src=".../api/store?type=new&period=1m&ikey=발급받은인증키"></iframe>', auth: '[ ] 서비스 인증 Key (IKey) [*필수]', preview: 'https://i.imgur.com/G4Y2K7X.png' }
        };

        const apiNameCells = document.querySelectorAll('.api-name');
        const detailModal = document.getElementById('apiDetailModal');
        apiNameCells.forEach(cell => {
            cell.addEventListener('click', () => {
                const apiId = cell.getAttribute('data-api-id');
                const data = apiDetails[apiId];
                if (data) {
                    detailModal.querySelector('#modalApiNameKr').textContent = data.nameKr;
                    detailModal.querySelector('#modalApiNameEn').textContent = data.nameEn;
                    detailModal.querySelector('#modalApiDesc').textContent = data.desc;
                    detailModal.querySelector('#modalRequestUrl').textContent = data.requestUrl;
                    detailModal.querySelector('#modalAuth').textContent = data.auth;
                    detailModal.querySelector('#modalPreviewImg').src = data.preview;
                    detailModal.style.display = 'flex';
                }
            });
        });
        detailModal.querySelector('.close-button').addEventListener('click', () => { detailModal.style.display = 'none'; });
        detailModal.addEventListener('click', (e) => { if (e.target === detailModal) detailModal.style.display = 'none'; });

        // --- 신청하기 모달 스크립트 추가 ---
        const applyButtons = document.querySelectorAll('.btn-apply');
        const applyModal = document.getElementById('applyModal');
        const applyModalTitle = document.getElementById('applyModalTitle');

        applyButtons.forEach(button => {
            button.addEventListener('click', (event) => {
                // 클릭된 버튼이 속한 행(tr)에서 API 이름(api-name)을 찾습니다.
                const apiRow = event.currentTarget.closest('tr');
                const apiName = apiRow.querySelector('.api-name').textContent;
                
                // 모달 제목을 설정합니다.
                applyModalTitle.textContent = `API 활용 인증키 신청 - ${apiName}`;
                
                // 모달을 표시합니다.
                applyModal.style.display = 'flex';
            });
        });

        // 신청 모달 닫기
        applyModal.querySelector('.close-button').addEventListener('click', () => { applyModal.style.display = 'none'; });
        applyModal.addEventListener('click', (e) => { if (e.target === applyModal) applyModal.style.display = 'none'; });
    </script>
</body>
</html>