// src/components/selectors/FurnitureSelector.jsx
import React, { useRef } from 'react';
import { FURNITURE_PRESETS } from '../../../utils/furnitureDefinitions'; // FURNITURE_PRESETS 임포트

// =========================================================
// FurnitureSelector 컴포넌트 (통합 버전) -> 각각의 selector 를 합침 ( chairselector + tableselector ... )
// filterType prop에 따라 가구를 필터링하여 표시합니다.
// =========================================================
function FurnitureSelector({ onSelectFurniture, selectedFurnitureId, filterType }) {
    const scrollRef = useRef(null);

    // ==================================================================
    // filterType prop에 따라 필터링
    // ==================================================================

    const filteredFurnitureItems = FURNITURE_PRESETS.filter(item => {
        if (filterType) {
            // item의 type이 filterType과 정확히 일치하는 경우만 포함합니다.
            return item.type === filterType;
        }
        return true; // filterType이 없으면 모든 가구를 반환 (이 경우는 App.jsx에서 제어)
    });

    return (
        <div style={{ marginBottom: '20px', backgroundColor: '#fff', borderRadius: '8px'}}>
            <div
                ref={scrollRef}
                className="custom-scrollbar"
                style={{
                    display: 'grid', // 2열 그리드 레이아웃
                    gridTemplateColumns: 'repeat(2, 1fr)',
                    gap: '15px',
                    maxHeight: '300px',
                    overflowY: 'scroll',
                    cursor: 'grab',
                    paddingRight: '-15px',
                    paddingLeft: '15px',
                    paddingBottom: '15px',
                    paddingTop: '15px',
                }}
            >
                {filteredFurnitureItems.map(furniture => ( // 필터링된 가구 목록 사용
                    <button
                        key={furniture.id}
                        onClick={(e) => {
                            e.stopPropagation(); // 이벤트 버블링 중단
                            onSelectFurniture(furniture.id);
                        }}
                        style={{
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'center',
                            justifyContent: 'center',
                            padding: '10px',
                            border: '1px solid #ddd',
                            borderRadius: '5px',
                            backgroundColor: selectedFurnitureId === furniture.id ? '#e0f7fa' : '#f0f0f0', // 선택된 버튼 강조
                            cursor: 'pointer',
                            fontSize: '12px',
                            color: '#555',
                            transition: 'background-color 0.2s, border-color 0.2s',
                        }}
                        onMouseOver={(e) => {
                            e.currentTarget.style.backgroundColor = '#e0e0e0';
                            e.currentTarget.style.borderColor = '#bbb';
                        }}
                        onMouseOut={(e) => {
                            e.currentTarget.style.backgroundColor = '#f0f0f0';
                            e.currentTarget.style.borderColor = '#ddd';
                        }}
                    >
                        <img
                            src={furniture.thumbnail}
                            alt={furniture.name}
                            style={{ width: '60px', height: '60px', marginBottom: '5px', objectFit: 'contain' }}
                            onError={(e) => { e.target.onerror = null; e.target.src = 'https://placehold.co/60x60/cccccc/000000?text=가구'; }}
                        />
                        {furniture.name}
                    </button>
                ))}
            </div>
        </div>
    );
}

export default FurnitureSelector;
