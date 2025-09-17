// src/components/ui/TopDesignLoader.jsx
import React, { useState } from 'react';
import { DesignList } from './DesignList.jsx';
import TemplateBar from './TemplateBar.jsx';

export function TopDesignLoader({ onSelectDesign, onSave, onReturnToMain }) {
    const [activeList, setActiveList] = useState(null);

    const handleButtonClick = (listType) => {
        setActiveList(prevType => (prevType === listType ? null : listType));
    };

    // --- 스타일 정의 ---
    const baseButtonStyle = {
        padding: '22px 26px',
        border: 'none',
        borderRadius: '8px',
        fontSize: '16px',
        cursor: 'pointer',
        transition: 'all 0.2s ease-in-out',
        fontWeight: '500',
        boxShadow: '0 2px 4px rgba(0,0,0,0.1)',
        backgroundColor: 'white',
        color: '#333',
        outline: 'none',
        boxSizing: 'border-box'
    };

    const activeButtonStyle = {
        ...baseButtonStyle,
        backgroundColor: '#e6f7ff',
        color: '#007bff',
        borderColor: '#91d5ff'
    };

    const actionButtonStyle = {
        ...baseButtonStyle,
        padding: '20px 20px',
        fontSize: '14px',
    };

    const listContainerBaseStyle = {
          position: 'absolute',
          top: 'calc(100% + 2px)',
          left: 0,
          right: 0,
          padding: '16px',
          paddingRight: '24px',
          boxSizing: 'border-box',
          border: '1px solid rgba(255, 255, 255, 0.5)',
          borderRadius: '10px',
          backgroundColor: 'rgba(255,255,255,0.34)',
          boxShadow: '0 4px 12px rgba(0,0,0,0.1)',
          overflowX: 'auto',
          zIndex: 50,
          opacity: 0,
          transform: 'translateY(-10px)',
          pointerEvents: 'none',
          transition: 'opacity 0.3s ease, transform 0.3s ease'
    };

    const listContainerVisibleStyle = {
        opacity: 1,
        transform: 'translateY(0)',
        pointerEvents: 'auto'
    };

    return (
        <div style={{
            padding: '15px 10px 15px 15px',
            borderRadius: '12px',
            backgroundColor: 'rgba(255,255,255,0.34)',
            backdropFilter: 'blur(5px)',
            WebkitBackdropFilter: 'blur(5px)',
            border: '1px solid rgba(255, 255, 255, 0.3)',
            display: 'flex',
            justifyContent: 'space-between',
            alignItems: 'center',
            position: 'relative'
        }}>
            {/* ✨ 이 div의 최소 높이를 지정합니다. */}
            <div style={{ position: 'relative', display: 'flex', alignItems: 'center' }}>
                <div style={{ display: 'flex', gap: '10px' }}>
                    <button
                        onClick={() => handleButtonClick('myLibrary')}
                        style={activeList === 'myLibrary' ? activeButtonStyle : baseButtonStyle}
                        className="top-design-loader-button"
                    >
                        내 라이브러리 도면
                    </button>
                    <button
                        onClick={() => handleButtonClick('admin')}
                        style={activeList === 'admin' ? activeButtonStyle : baseButtonStyle}
                        className="top-design-loader-button"
                    >
                        추천 도면
                    </button>
                </div>
            </div>
            <div style={{ display: 'flex', gap: '10px' }}>
                <button onClick={onSave} style={{...actionButtonStyle, backgroundColor: '#28a745', color: 'white'}}>
                    도면 저장하기
                </button>
                <button onClick={onReturnToMain} style={{...actionButtonStyle, backgroundColor: '#6c757d', color: 'white'}}>
                    메인으로 돌아가기
                </button>
            </div>

                        {/* ✨ 2. 드롭다운 목록을 바깥 div의 직계 자식으로 옮깁니다. */}
            <div style={{
                ...listContainerBaseStyle,
                ...(activeList && listContainerVisibleStyle)
            }}>
                {activeList === 'myLibrary' && ( <DesignList onSelectDesign={onSelectDesign} /> )}
                {activeList === 'admin' && ( <TemplateBar onSelectDesign={onSelectDesign} /> )}
            </div>

        </div>
    );
}