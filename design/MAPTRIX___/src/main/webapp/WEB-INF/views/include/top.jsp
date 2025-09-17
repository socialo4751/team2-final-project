<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="member" value="${sessionScope.member}" />
<c:if test="${not empty member}">
    <c:set var="memEmail" value="${member.EMAIL}" scope="request" />
    <c:set var="role" value="${member.ROLE}" scope="request" />
    <c:set var="imgUrl" value="${member.PROFILE_IMG}" scope="request" />
</c:if>

<head>
	<link rel="preload" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable.min.css" crossorigin="anonymous"/>
	<link rel="stylesheet" href="/css2/header.css">
	<!-- <link rel="stylesheet" href="/css2/common.css"> -->
	<link rel="stylesheet" href="/css2/main.css">
	<style>
		body, html {
            margin: 0;
            padding: 0;
            font-family: 'Pretendard Variable', Pretendard, sans-serif;
        }
	</style>
</head>
<header class="header">
    <div class="inner">
      <div class="logo">
        <a href="/TeamFirst/main.jsp" style="display: flex">
          <img src="/TeamFirst/resource/img/logo.png" alt="로고">
        </a>
      </div>
    
      <div class="search-area">
        <input id="searchInput" class="search-button" type="text" placeholder="지역/가게를 검색해보세요!"></input>
      </div>
    
      <div class="auth-area">
        <c:choose>
          <c:when test="${empty member}">
            <a href="/TeamFirst/login.do">로그인</a>
            <a href="/TeamFirst/signUp/signUpSel.html">회원가입</a>
            <div class="button-wrap">
              <button type="button">분석서비스바로가기</button>
            </div>
          </c:when>
          <c:otherwise>
            <div class="header-profile">
				<c:if test="${role eq 'SEEKER' and not empty imgUrl}">
					<img src="/TeamFirst/profileImg.do?name=${imgUrl}" alt="프로필 이미지" class="profile-img">
				</c:if>
              <div class="greeting">
                <span class="welcome">환영합니다,</span>
                <strong class="username">${memEmail}님</strong>
              </div>
            </div>
            <a href="/TeamFirst/login.do" class="logout">로그아웃</a>
            <div class="button-wrap">
              <button type="button">기업서비스</button>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
    <div class="navigation">
        <button type="button" class="btn_menu" aria-haspopup="true" aria-expanded="false" id="btn_menu">
            <img src="/TeamFirst/resource/img/listLogo.png" alt="" class="icon-off">
            <span class="blind">전체메뉴</span>
        </button>
	    <div class="Allmenu">
	        <ul class="all-menu">
	          <li>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/view/post/postList.do">소개</a>
	            <ul>
	              <li><a href="/TeamFirst/view/post/postList.do">사이트소개</a></li>
	              <li><a href="/TeamFirst/view/post/orgInfo.do">차별점</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/comqna/comqnalist">상권분석</a>
	            <ul>
	              <li><a href="/TeamFirst/comqna/comqnalist">상권분석</a></li>
	              <li><a href="/TeamFirst/comChat/comChatListView.do">상권통계</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/chartView.do">창업지원 서비스</a>
	            <ul>
	              <li><a href="/TeamFirst/chartView.do">창업시뮬레이션</a></li>
	              <li><a href="/TeamFirst/chartView2.do">창업서비스</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/FAQ/FAQ.jsp">창업계산기</a>
	            <ul>
	              <li><a href="/TeamFirst/FAQ/FAQ.jsp">창업비용계산기</a></li>
	              <li><a href="/TeamFirst/qnaList.do">창업수익예측</a></li>
	              <li><a href="/TeamFirst/noticeList.do">계절별 매출변동</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/wordcnt.do" >지역 특화 정보</a>
	            <ul>
	              <li><a href="/TeamFirst/wordcnt.do">축제 검색</a></li>
	              <li><a href="/TeamFirst/salaryCal.do">온누리 지역화폐?</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">관심/인기가게</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">내 스탬프/동선로그</a></li>
	              <li><a href="/TeamFirst/unemploymentcal.do">스탬프가맹신청</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/wordcnt.do" >고객센터</a>
	            <ul>
	              <li><a href="/TeamFirst/wordcnt.do">Q & A</a></li>
	              <li><a href="/TeamFirst/salaryCal.do">조직도 검색</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">칭찬게시판</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">만족도조사</a></li>
	              <li><a href="/TeamFirst/unemploymentcal.do">공지사항</a></li>
	            </ul>
	          </li>
	          <li>
	            <a class="menuN" href="/TeamFirst/wordcnt.do" >마이페이지</a>
	            <ul>
	              <li><a href="/TeamFirst/wordcnt.do">회원정보관리</a></li>
	              <li><a href="/TeamFirst/salaryCal.do">상업분석조회/리포트 다운로드</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">내 스탬프 현황</a></li>
	              <li><a href="/TeamFirst/outplaycal.do">내 관심가게 리스트 조회</a></li>
	              <li><a href="/TeamFirst/unemploymentcal.do">인테리어도면 조회 및 다운로드</a></li>
	              <li><a href="/TeamFirst/unemploymentcal.do">나의 문의</a></li>
	            </ul>
	          </li>
	          <c:if test="${member != null}">
	            <li>
	             <c:choose>
	                <c:when test="${role eq 'ORG'}">
	                	<a class="menuN" href="/TeamFirst/org/info.do">마이페이지</a>
	                </c:when>
	                <c:when test="${role eq 'SEEKER'}">
	                	<a class="menuN" href="/TeamFirst/seeker/info.do">마이페이지</a>
	                </c:when>
	                <c:when test="${role eq 'ADMIN'}">
	                	 <a class="menuN" href="/TeamFirst/admin/info.do">마이페이지</a>
	                </c:when>
	              </c:choose>
	              <c:choose>
	                <c:when test="${role eq 'ORG'}">
	                  <ul>
	                    <li><a href="/TeamFirst/org/post/insert.do">채용 공고 등록</a></li>
	                    <li><a href="/TeamFirst/org/post/list.do">채용 공고 조회</a></li>
	                    <li><a href="/TeamFirst/org/update.do">기관 정보 수정</a></li>
	                  </ul>
	                </c:when>
	                <c:when test="${role eq 'SEEKER'}">
	                  <ul>
	                    <li><a href="/TeamFirst/seeker/resume/list.do">나의 이력서 목록</a></li>
	                    <li><a href="/TeamFirst/seeker/scrapList.do">채용 공고 스크랩</a></li>
	                    <li><a href="/TeamFirst/seeker/apply/applyList.do">내가 지원한 공고</a></li>
	                    <li><a href="/TeamFirst/seeker/update.do">개인 정보 수정</a></li>
	                  </ul>
	                </c:when>
	                <c:when test="${role eq 'ADMIN'}">
	                  <ul>
	                    <li><a href="/TeamFirst/admin/postList.do">채용공고 승인/반려</a></li>
	                    <li><a href="/TeamFirst/admin/memberList.do">회원 관리</a></li>
	                    <li><a href="/TeamFirst/admin/logView.do">로그 조회</a></li>
	                    <li><a href="/TeamFirst/admin/userStat.do">사용자 통계</a></li>
	                  </ul>
	                </c:when>
	              </c:choose>
	            </li>
	          </c:if>
	        </ul>
	        <div class="close" id="close"><img src="/TeamFirst/resource/img/x-symbol.png" alt="" class="icon-del"></div>
	      </div>
      
      
	    <div class="wrap_gnb" style="display: flex; align-items: center;">
	        <div class="major recruit">
	            <a class="depth1" href="/TeamFirst/view/post/postList.do" >
	                <span class="txt">사이트소개</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/view/post/postList.do" >
	                        <span class="txt">사이트소개</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/view/post/orgInfo.do">
	                        <span class="txt">공공기관 프로필</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <div class="major">
	            <a class="depth1" href="/TeamFirst/comqna/comqnalist">
	                <span class="txt">상권분석</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/comqna/comqnalist" >
	                        <span class="txt">커뮤니티 게시판</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/comChat/comChatListView.do">
	                        <span class="txt">채팅 게시판</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <div class="major">
	            <a class="depth1" href="/TeamFirst/chartView.do">
	                <span class="txt">창업지원서비스</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/chartView.do" >
	                        <span class="txt">신규채용현황</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/chartView2.do">
	                        <span class="txt">복리후생비</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/chartView3.do">
	                        <span class="txt">직원평균보수</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <div class="major">
	            <a class="depth1" href="/TeamFirst/FAQ/FAQ.jsp">
	                <span class="txt">창업계산기</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/FAQ/FAQ.jsp">
	                        <span class="txt">자주묻는질문</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/qnaList.do">
	                        <span class="txt">1대1 문의</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/noticeList.do">
	                        <span class="txt">공지사항</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <div class="major">
	            <a class="depth1" href="/TeamFirst/wordcnt.do" >
	                <span class="txt">지역특화정보</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/wordcnt.do">
	                        <span class="txt">AI 자소서 코칭</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/salaryCal.do">
	                        <span class="txt">연봉계산기</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/outplaycal.do">
	                        <span class="txt">퇴직금계산기</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/unemploymentcal.do">
	                        <span class="txt">실업급여계산기</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <div class="major">
	            <a class="depth1" href="/TeamFirst/wordcnt.do" >
	                <span class="txt">고객센터</span>
	            </a>
	            <ul class="depth2">
	                <li>
	                    <a href="/TeamFirst/wordcnt.do">
	                        <span class="txt">AI 자소서 코칭</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/salaryCal.do">
	                        <span class="txt">연봉계산기</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/outplaycal.do">
	                        <span class="txt">퇴직금계산기</span>
	                    </a>
	                </li>
	                <li>
	                    <a href="/TeamFirst/unemploymentcal.do">
	                        <span class="txt">실업급여계산기</span>
	                    </a>
	                </li>
	            </ul>
	        </div>
	        <c:if test="${member != null}">
	        	<div class="major">
	        		<c:choose>
			            <c:when test="${role eq 'ORG'}">
				            <a class="depth1" href="/TeamFirst/org/info.do">
				                <span class="txt">마이페이지</span>
				            </a>
			            </c:when>
			            <c:when test="${role eq 'SEEKER'}">
				            <a class="depth1" href="/TeamFirst/seeker/info.do">
				                <span class="txt">마이페이지</span>
				            </a>
			            </c:when>
			            <c:when test="${role eq 'ADMIN'}">
				            <a class="depth1" href="/TeamFirst/admin/info.do">
				                <span class="txt">마이페이지</span>
				            </a>
			            </c:when>
			        </c:choose>
		            <c:choose>
			            <c:when test="${role eq 'ORG'}">
			            	<ul class="depth2">
	                            <li>
				                    <a href="/TeamFirst/org/post/insert.do" >
				                        <span class="txt">채용 공고 등록</span>
				                    </a>
				                </li>
	                            <li>
				                    <a href="/TeamFirst/org/post/list.do" >
				                        <span class="txt">채용 공고 조회</span>
				                    </a>
				                </li>
				                <li>
				                    <a href="/TeamFirst/org/update.do" >
				                        <span class="txt">기관 정보 수정</span>
				                    </a>
				                </li>
				            </ul>
			            </c:when>
						<c:when test="${role eq 'SEEKER'}">
							<ul class="depth2">
	                            <li>
							        <a href="/TeamFirst/seeker/resume/list.do" >
							            <span class="txt">나의 이력서 목록</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/seeker/scrapList.do" >
							            <span class="txt">채용 공고 스크랩</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/seeker/apply/applyList.do" >
							            <span class="txt">내가 지원한 공고</span>
							        </a>
							    </li>
	                            <li>
							        <a href="/TeamFirst/seeker/update.do" >
							            <span class="txt">개인 정보 수정</span>
							        </a>
							    </li>
							</ul>
						</c:when>
						<c:when test="${role eq 'ADMIN'}">
							<ul class="depth2">
							    <li>
							        <a href="/TeamFirst/admin/postList.do"  >
							            <span class="txt">공고 승인/반려</span>
							        </a>
							    </li>
	                            <li>
							        <a href="/TeamFirst/admin/memberList.do"  >
							            <span class="txt">회원 관리</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/admin/logView.do"  >
							            <span class="txt">로그 조회</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/admin/userStat.do"  >
							            <span class="txt">사용자 통계</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/admin/noticeList.do" >
							            <span class="txt">공지사항작성</span>
							        </a>
							    </li>
							    <li>
							        <a href="/TeamFirst/admin/qnaList.do" >
							            <span class="txt">1대1 문의 답변</span>
							        </a>
							    </li>
							</ul>
						</c:when>
			        </c:choose>
		        </div>
	        </c:if>
	        
	        <!-- <div class="KoreanVotingStamp" style="
			  margin-left: auto;
			  margin-right: -100px;
			  align-self: center; /* 핵심! */
			  display: flex;
			  align-items: center; /* 내부 img 수직 중앙 정렬 */
			">
			  <img src="/TeamFirst/resource/img/KoreanVotingStamp.png" alt="투표독려"
			       style="width: 350px; height: auto;" />
			</div> -->
	        
	    </div>
    </div>
  </header>
<!--   <div id="calculatorModal">
	<div class="calculator-modal-content">
	  1) 헤더
	  <div class="calculator-modal-header">
		<span id="calculatorModalTitle">계산기</span>
		<span class="calculator-modal-close" onclick="closeCalcModal()">×</span>
	  </div>
  
	  2) 본문 (iframe 래퍼)
	  <div class="calculator-modal-body">
		<iframe id="calculatorModalIframe"></iframe>
	  </div>
	</div>
  </div> -->
  	<script>
	    document.getElementById('btn_menu').addEventListener("click", function() {
	        var menu = document.querySelector('.Allmenu');
	        if (menu.style.display === "block") {
	            menu.style.display = "none";
	        } else {
	            menu.style.display = "block";
	        }
	    });
	    
	    document.getElementById('close').addEventListener("click", function() {
	        var menu = document.querySelector('.Allmenu');
	        if (menu.style.display === "none") {
	            menu.style.display = "block";
	        } else {
	            menu.style.display = "none";
	        }
	    });
	    
	    document.getElementById('searchInput').addEventListener('keydown', function(event) {
	        if (event.key === 'Enter') {
	          const keyword = this.value.trim();
	          if (keyword) {
	            // GET 방식으로 이동
	            const encodedKeyword = encodeURIComponent(keyword);
	            window.location.href = '/TeamFirst/integratedSearch.do?search=' + encodedKeyword;
	          }
	        }
	      });
	</script>