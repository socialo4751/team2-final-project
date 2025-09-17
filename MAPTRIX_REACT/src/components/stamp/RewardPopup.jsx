// src/components/RewardPopup.jsx
import React from 'react';
import Swal from 'sweetalert2';
import './RewardPopup.css'; // You'll need to create this CSS file

const RewardPopup = ({ 
  onClose, 
  onClaim, 
  totalDistance, 
  claimedDistance, 
  points 
}) => {
  const handleClaimReward = () => {
    // Check if the difference is at least 1km
    //if (1 >= 1) {
    if (totalDistance - claimedDistance >= 1) {
      onClaim();
    } else {
      Swal.fire({
        icon: 'warning',
        title: '정산 불가',
        text: '1km 이상 이동해야 포인트를 정산할 수 있습니다.',
        scrollbarPadding: false,
      });
    }
  };

  return (
    <div className="popup-overlay">
      <div className="popup-content">
        <button className="close-button" onClick={onClose}>&times;</button>
        <h3>이동 거리 & 포인트</h3>
        
        <div className="info-card">
          <h4>총 이동 거리</h4>
          <p>{totalDistance.toFixed(2)} km</p>
        </div>

        <div className="info-card">
          <h4>정산받은 이동 거리</h4>
          <p>{claimedDistance.toFixed(2)} km</p>
{/*           <a href="/point-history" className="history-link">
            포인트 이력 보기
          </a> */}
        </div>
        
        <div className="info-card">
            <h4>현재 정산 가능 포인트</h4>
            <p>
                {(totalDistance - claimedDistance) >= 1
                ? `${Math.floor(totalDistance - claimedDistance)} P`
                : '없음'}
            </p>
        </div>

        <button className="claim-button" onClick={handleClaimReward}>
          포인트 정산받기
        </button>
      </div>
    </div>
  );
};

export default RewardPopup;