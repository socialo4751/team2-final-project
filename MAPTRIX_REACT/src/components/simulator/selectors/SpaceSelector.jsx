import React, { useRef } from 'react';
import { TILE_OPTIONS,SHAPE_PRESETS } from '../../../utils/spaceDefinitions.js';

// SVG 아이콘 스타일
const iconStyle = {
    width: '40px',
    height: '40px',
    display: 'block',
    margin: '0 auto 5px auto',
    border: '1px solid #ddd',
    boxSizing: 'border-box'
};
const pathStyle = {
    fill: '#666',
    stroke: '#333',
    strokeWidth: '1'
};

// =========================================================
// SpaceSelector 컴포넌트 (통합 버전)
// dataType prop에 따라 도형, 타일, 문/창문을 필터링하여 표시합니다.
// =========================================================
function SpaceSelector({ dataType, onSelectItem, selectedItemId }) {
    const scrollRef = useRef(null);

    let itemsToRender = [];
    let columns = 'repeat(3, 1fr)'; // 기본 3열
    let imgWidth = '40px'; // 이미지 기본 너비
    let imgHeight = '40px'; // 이미지 기본 높이

    // dataType에 따라 데이터 소스, 레이아웃, 이미지 크기를 결정
    switch (dataType) {
        case 'shape':
            itemsToRender = Object.keys(SHAPE_PRESETS).map(key => ({
                id: key,
                name: key === 'rectangle' ? '직사각형' :
                      key === 'l-shape' ? 'L자형' :
                      key === 'u-shape' ? 'U자형' :
                      key === 't-shape' ? 'T자형' : '빈 화면',
                type: 'shape'
            }));
            columns = 'repeat(3, 1fr)'; // 3열
            imgWidth = '40px'; // SVG 아이콘 크기
            imgHeight = '40px';
            break;
        case 'tile':
            itemsToRender = TILE_OPTIONS;
            columns = 'repeat(3, 1fr)'; // 3열
            imgWidth = '40px'; // 타일 이미지 크기
            imgHeight = '40px';
            break;
        default:
            itemsToRender = [];
    }

    return (
        <div style={{ marginBottom: '20px', backgroundColor: '#fff', borderRadius: '8px'}}>
            <div
                ref={scrollRef}
                className="custom-scrollbar"
                style={{
                    display: 'grid', // grid로 변경하여 열 개수 제어
                    gridTemplateColumns: columns, // 동적 열 개수 적용
                    gap: '15px',
                    maxHeight: '300px',
                    overflowY: 'scroll',
                    cursor: 'grab',
                    // 스크롤바를 오른쪽 끝에 붙이기 위해 paddingRight 음수 값 조정
                    // 내부 콘텐츠의 좌우 패딩을 paddingLeft로 통합하고, paddingRight는 스크롤바 공간을 상쇄
                    padding: '15px 15px 15px 15px', // 상단 15, 우측 15, 하단 15, 좌측 15
                    marginRight: '-15px', // 스크롤바 너비만큼 음수 마진
                }}
            >
                {itemsToRender.map(item => (
                    <button
                        key={item.id}
                        onClick={(e) => {
                            e.stopPropagation();
                            onSelectItem(item.id, dataType); // dataType도 함께 전달
                        }}
                        style={{
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'center',
                            justifyContent: 'center',
                            padding: '10px',
                            border: '1px solid rgb(221, 221, 221)',
                            borderRadius: '5px',
                            backgroundColor: selectedItemId === item.id ? '#e0f7fa' : 'rgb(240, 240, 240)',
                            cursor: 'pointer',
                            fontSize: '12px',
                            color: 'rgb(85, 85, 85)',
                            transition: 'background-color 0.2s, border-color 0.2s',
                            // width 속성 제거 (grid의 1fr이 너비를 결정하도록 함)
                            minHeight: '80px',
                            boxSizing: 'border-box'
                        }}
                        onMouseOver={(e) => {
                            e.currentTarget.style.backgroundColor = '#e0e0e0';
                            e.currentTarget.style.borderColor = '#bbb';
                        }}
                        onMouseOut={(e) => {
                            e.currentTarget.style.backgroundColor = 'rgb(240, 240, 240)';
                            e.currentTarget.style.borderColor = 'rgb(221, 221, 221)';
                        }}
                    >
                        {/* dataType에 따라 렌더링 방식 분기 */}
                        {dataType === 'shape' && (
                            <svg viewBox="0 0 100 100" style={iconStyle}>
                                {/* SVG 도형의 좌표와 크기를 조정하여 더 크게 보이도록 함 */}
                                {item.id === 'rectangle' && <rect x="5" y="5" width="90" height="90" style={pathStyle} />}
                                {item.id === 'l-shape' && <path d="M 5 5 L 95 5 L 95 50 L 50 50 L 50 95 L 5 95 Z" style={pathStyle} />}
                                {item.id === 'u-shape' && <path d="M 5 5 L 95 5 L 95 95 L 80 95 L 80 20 L 20 20 L 20 95 L 5 95 Z" style={pathStyle} />}
                                {item.id === 't-shape' && <path d="M 5 5 L 95 5 L 95 20 L 60 20 L 60 95 L 40 95 L 40 20 L 5 20 Z" style={pathStyle} />}
                                {item.id === 'none' && (
                                    <>
                                        <circle cx="50" cy="50" r="40" stroke="#ccc" strokeWidth="2" fill="none" />
                                        <line x1="15" y1="15" x2="85" y2="85" stroke="#ccc" strokeWidth="2" />
                                        <line x1="85" y1="15" x2="15" y2="85" stroke="#ccc" strokeWidth="2" />
                                    </>
                                )}
                            </svg>
                        )}
                        {dataType === 'tile' && (
                            item.src ? (
                                <img
                                    src={item.src}
                                    alt={item.name}
                                    style={{ width: imgWidth, height: imgHeight, objectFit: 'cover', borderRadius: '3px', marginBottom: '5px' }}
                                />
                            ) : (
                                <div style={{ width: imgWidth, height: imgHeight, backgroundColor: item.color, borderRadius: '3px', marginBottom: '5px', border: '1px solid #ddd' }}></div>
                            )
                        )}
                        <span>{item.name}</span>
                    </button>
                ))}
            </div>
        </div>
    );
}

export default SpaceSelector;

