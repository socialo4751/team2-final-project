import React, { useState, useEffect } from 'react';
import api from '../../../api/axios';

export function DesignList({ onSelectDesign, onClose }) {
  const [designs, setDesigns] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
      api.get('/start-up/design/api/my-designs')
      .then(response => {
        if (Array.isArray(response.data)) {
          setDesigns(response.data);
        } else {
          console.error("서버로부터 배열이 아닌 데이터가 수신되었습니다:", response.data);
          setDesigns([]);
          setError("디자인 목록을 가져오는 데 실패했습니다 (데이터 형식 오류).");
        }
      })
      .catch(err => {
        console.error("디자인 목록 로딩 실패:", err);
              if (err?.response?.status === 401) {
        const currentUrl = window.location.href;
        const springServerHost = import.meta.env.VITE_API_URL || "http://localhost:80";
         window.location.href = `${springServerHost}/login?redirect=${encodeURIComponent(currentUrl)}`;
       } else {
         setError("목록을 불러오는 데 실패했습니다.");
       }
      })
      .finally(() => {
        setIsLoading(false);
      });
  }, []);

  const handleDesignClick = (designId) => {
    onSelectDesign(designId);
    if(onClose) onClose();
  };

  if (isLoading) return <p style={{ minWidth: '150px' }}>로딩 중...</p>;
  if (error) return <p style={{ color: 'red', minWidth: '150px' }}>{error}</p>;

  return (
    <ul style={{ listStyle: 'none', padding: 0, margin: 0, display: 'flex', gap: '15px' }}>
      {designs.length === 0 ? (
        <span style={{ color: '#777', minWidth: '150px' }}>저장된 디자인이 없습니다.</span>
      ) : (
        designs.map(design => (
          <div
            key={design.designId}
            onClick={() => handleDesignClick(design.designId)}
            title={design.designName} // ◀◀◀ 1. 마우스를 올리면 전체 이름이 보이도록 title 속성 추가
            onMouseOver={e => e.currentTarget.style.transform = 'scale(1.03)'}
            onMouseOut={e => e.currentTarget.style.transform = 'scale(1)'}
            style={{
              flexShrink: 0,
              width: '180px',
              height: '160px',
              display: 'flex',
              flexDirection: 'column',
              borderRadius: '8px',
              border: '1px solid #eee',
              cursor: 'pointer',
              transition: 'transform 0.2s',
              backgroundColor: '#f8f9fa',
              overflow: 'hidden'
            }}
          >
            {design.screenshotUrl && (
              <img
                src={`${import.meta.env.VITE_API_URL}${design.screenshotUrl}`}
                alt={design.designName}
                style={{
                  width: '100%',
                  height: '120px',
                  objectFit: 'cover'
                }}
              />
            )}
            <div style={{
              flexGrow: 1,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              padding: '0 8px', // 좌우 여백은 유지
              overflow: 'hidden' // overflow도 유지
            }}>
              <span style={{
                fontWeight: 'bold',      // TemplateBar는 600
                fontSize: '14px',
                // 'width'와 'textAlign' 속성을 제거합니다.
                whiteSpace: 'nowrap',
                overflow: 'hidden',
                textOverflow: 'ellipsis'
              }}>
                {design.designName}
              </span>
            </div>
          </div>
        ))
      )}
    </ul>
  );
}