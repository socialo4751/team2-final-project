import React, { useState, useEffect } from 'react';
import './PointHistoryPopup.css';

const apiUrl = import.meta.env.VITE_API_URL;

const PointHistoryPopup = ({ onClose }) => {
    const [history, setHistory] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    useEffect(() => {
        fetch(apiUrl + "/attraction/point-history", {
            method: 'GET',
            credentials: 'include'
        })
        .then(response => {
            if (!response.ok) {
                throw new Error("네트워크 응답이 실패했습니다.");
            }
            return response.json();
        })
        .then(data => {
            setHistory(data || []);
            console.log("포인트 이력 데이터:", data);
            setLoading(false);
        })
        .catch(error => {
            console.error("포인트 이력 조회 실패:", error);
            setError("포인트 이력을 불러오는 데 실패했습니다.");
            setLoading(false);
        });
    }, []);

    // 날짜 포맷 함수
    const formatDate = (dateString) => {
        if (!dateString) {
            return '0000/00/00';
        }
        const date = new Date(dateString);
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        return `${year}/${month}/${day}`;
    };

    return (
        <div className="point-history-popup-overlay">
            <div className="point-history-popup-content">
                <button className="close-button" onClick={onClose}>&times;</button>
                <h3>포인트 이력</h3>
                
                {loading && <p>이력을 불러오는 중...</p>}
                {error && <p className="error-message">{error}</p>}
                
                {!loading && !error && (
                    <ul className="history-list">
                        {history.length > 0 ? (
                            history.map((item, index) => (
                                <li key={index} className="history-item">
                                    <span className="history-type">{item.changeType}</span>
                                    <span className="history-points">{item.changeAmount} P</span>
                                    <span className="history-date">
                                        {formatDate(item.createdAt)}
                                    </span>
                                </li>
                            ))
                        ) : (
                            <p>포인트 이력이 없습니다.</p>
                        )}
                    </ul>
                )}
            </div>
        </div>
    );
};

export default PointHistoryPopup;