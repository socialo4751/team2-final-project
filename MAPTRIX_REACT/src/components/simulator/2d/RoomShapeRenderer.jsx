// src/components/RoomShapeRenderer.jsx
import React from 'react';

// =========================================================
// 상수 정의
// =========================================================
const WALL_THICKNESS = 15;

function RoomShapeRenderer({ points, selectedTileOption, sideLengths, draggingPointIndex, hoveredPointIndex }) {
    // 점(points) 데이터를 기반으로 SVG 경로를 생성하는 부분
    const pathData = points.length > 0 ? points.map((p, i) => `${i === 0 ? 'M' : 'L'} ${p.x},${p.y}`).join(' ') + ' Z' : '';

    // =========================================================
    // 렌더링
    // =========================================================
    return (
        <>
            <path
                d={pathData}
                fill={selectedTileOption.src ? "url(#tilePattern)" : "#f0e68c"}
                stroke="#333"
                strokeWidth={WALL_THICKNESS}
                strokeLinejoin="round"
                strokeLinecap="round"
            />

            {/* 각 변의 길이 표시 */}
            {points.length >= 2 && sideLengths.map((length, i) => {
                const p1 = points[i];
                const p2 = points[(i + 1) % points.length];
                const midX = (p1.x + p2.x) / 2;
                const midY = (p1.y + p2.y) / 2;

                const angleRad = Math.atan2(p2.y - p1.y, p2.x - p1.x);
                const angleDeg = angleRad * 180 / Math.PI;

                const offsetDistance = 15;
                const offsetX = offsetDistance * Math.sin(angleRad);
                const offsetY = -offsetDistance * Math.cos(angleRad);

                return (
                    <text
                        key={i}
                        x={midX + offsetX}
                        y={midY + offsetY}
                        textAnchor="middle"
                        alignmentBaseline="middle"
                        fontSize="20"
                        fill="red"
                        transform={`rotate(${angleDeg < -90 || angleDeg > 90 ? angleDeg + 180 : angleDeg}, ${midX + offsetX}, ${midY + offsetY})`}
                    >
                        {length} m
                    </text>
                );
            })}

            {/* 점들 */}
            {points.length > 0 && points.map((p, i) => (
                <circle
                    key={i}
                    cx={p.x}
                    cy={p.y}
                    r={draggingPointIndex === i || hoveredPointIndex === i ? 12 : 10} // 벽 두께에 맞춰 반지름을 10, 호버 시 12로 확대
                    fill={draggingPointIndex === i ? "blue" : (hoveredPointIndex === i ? "lightblue" : "gray")}
                    stroke="white"
                    strokeWidth="3" // 점 테두리의 두께도 3으로 확대
                    style={{ cursor: 'pointer' }}
                />
            ))}
        </>
    );
}

export default RoomShapeRenderer;
