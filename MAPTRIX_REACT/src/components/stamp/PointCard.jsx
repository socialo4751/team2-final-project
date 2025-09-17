// src/components/PointCard.jsx
import React from 'react';
import './PointCard.css'; // 별도 CSS 파일 생성

function PointCard({ points, onOpenHistory }) {
  return (
<div className="point-card-container">
      <div className="point-icon">💰</div>
      <div className="point-info">
        <span className="point-label">내 포인트</span>
        <span className="point-value">{points.toLocaleString()} P</span>
      </div>
      {/* <div>를 버튼 스타일의 링크로 변경 */}
      <a 
          href="#" 
          className="point-history-btn" 
          onClick={(e) => {
              e.preventDefault(); // 기본 링크 동작 방지
              if (onOpenHistory) {
                  onOpenHistory();
              }
          }}
      >
          내 포인트 이력
      </a>
    </div>
  );
}

export default PointCard;