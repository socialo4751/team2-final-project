<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8" />
  <%@ include file="/WEB-INF/views/include/top.jsp"%>
  <title>만족도 조사</title>
  <style>
    body {
      font-family: "Noto Sans KR", "Malgun Gothic", sans-serif;
      background: #f5f5f5;
      margin: 0;
      padding: 2rem;
    }

    .container {
      max-width: 1000px;
      margin: 0 auto;
      background: #fff;
      padding: 2rem;
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    }

    h2 {
      font-size: 1.5rem;
      margin-bottom: 1rem;
      color: #333;
      display: flex;
      align-items: center;
    }

    h2::before {
      content: "📝";
      margin-right: 0.5rem;
    }

    form h3 {
      font-size: 1.1rem;
      margin: 1.5rem 0 0.5rem;
      color: #333;
    }

    label {
      display: block;
      margin: 0.4rem 0;
      color: #444;
      font-size: 0.95rem;
    }

    input[type="radio"],
    input[type="checkbox"] {
      margin-right: 0.5rem;
    }

    select,
    textarea {
      width: 100%;
      padding: 0.6rem 0.75rem;
      font-size: 0.95rem;
      border: 1px solid #ccc;
      border-radius: 4px;
      background-color: #fff;
      box-sizing: border-box;
      margin-top: 0.4rem;
    }

    textarea {
      resize: vertical;
      height: 120px;
    }

    .submit-btn {
      background: #007bff;
      color: #fff;
      border: none;
      padding: 0.6rem 1.2rem;
      font-size: 0.95rem;
      border-radius: 4px;
      cursor: pointer;
      margin-top: 2rem;
    }

    .submit-btn:hover {
      background: #0056b3;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>만족도 조사</h2>
    <form>
      <h3>1. 상권분석 서비스에 얼마나 만족하시나요?</h3>
      <label><input type="radio" name="satisfaction" value="5"> 매우 만족</label>
      <label><input type="radio" name="satisfaction" value="4"> 만족</label>
      <label><input type="radio" name="satisfaction" value="3"> 보통</label>
      <label><input type="radio" name="satisfaction" value="2"> 불만족</label>
      <label><input type="radio" name="satisfaction" value="1"> 매우 불만족</label>

      <h3>2. 고객님은 현재 어떤 상황인가요?</h3>
      <select name="user_type">
        <option>선택해주세요</option>
        <option>개인사업자</option>
        <option>예비창업자</option>
        <option>일반직장인</option>
        <option>학생</option>
        <option>기타</option>
      </select>

      <h3>3. 어떤 점이 만족스러우셨나요? (중복 선택 가능)</h3>
      <label><input type="checkbox" name="satisfaction_point" value="매출 정보 조회"> 매출 정보 고차 조회</label>
      <label><input type="checkbox" name="satisfaction_point" value="상권 분석"> 인근 경쟁 상권 분석</label>
      <label><input type="checkbox" name="satisfaction_point" value="업종 정보"> 업종별 트렌드 제공</label>
      <label><input type="checkbox" name="satisfaction_point" value="임대료"> 타겟 점포의 임대료 정보</label>
      <label><input type="checkbox" name="satisfaction_point" value="폐업률"> 폐업률 예측 및 점포취소 리스크 분석</label>

      <h3>4. 가장 잘 쓰는 기능은 무엇인가요?</h3>
      <label><input type="radio" name="favorite_feature" value="관심 상권 알림"> 관심 상권 알림</label>
      <label><input type="radio" name="favorite_feature" value="지도 기반 분석"> 지도 기반 상권분석</label>
      <label><input type="radio" name="favorite_feature" value="결제 분석"> 결제 고객 분석</label>
      <label><input type="radio" name="favorite_feature" value="인구 트렌드"> 인구 트렌드 분석</label>

      <h3>5. 추가 의견</h3>
      <textarea name="etc" placeholder="더 개선되었으면 하는 점이나 좋았던 점을 자유롭게 작성해주세요."></textarea>

      <button type="submit" class="submit-btn">📩 설문 제출</button>
    </form>
  </div>
</body>
</html>
