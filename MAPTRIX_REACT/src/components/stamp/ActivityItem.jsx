// src/components/ActivityItem.jsx
import React from 'react';
import './ActivityItem.css'; // ActivityItem 전용 스타일

function ActivityItem({ name, time, status }) {
  return (
    <li className="activity-item">
      <span className="activity-name">{name}</span>
      <span className="activity-time">{time}</span>
      {status && <span className={`activity-status ${status === '방문' ? 'status-visited' : ''}`}>{status}</span>}
    </li>
  );
}

export default ActivityItem;