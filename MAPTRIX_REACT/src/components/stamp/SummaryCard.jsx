// src/components/SummaryCard.jsx
import React from 'react';
import './SummaryCard.css'; // SummaryCard 전용 스타일

function SummaryCard({ title, value, icon, className }) {
  return (
    <div className={`summary-card ${className}`}>
      <div className="card-icon">{icon}</div>
      <div className="card-content">
        <p className="card-title">{title}</p>
        <p className="card-value">{value}</p>
      </div>
    </div>
  );
}

export default SummaryCard;