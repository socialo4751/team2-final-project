// src/utils/geometry.js

// =========================================================
// 기존 함수: 두 선분의 교차점을 구하는 유틸 함수
// =========================================================
export function calculateIntersectionPoint(x1, y1, x2, y2, x3, y3, x4, y4) {
  const A1 = y2 - y1;
  const B1 = x1 - x2;
  const C1 = A1 * x1 + B1 * y1;

  const A2 = y4 - y3;
  const B2 = x3 - x4;
  const C2 = A2 * x3 + B2 * y3;

  const determinant = A1 * B2 - A2 * B1;

  if (determinant === 0) {
    // 평행하거나 일치함
    return null;
  }

  const x = (B2 * C1 - B1 * C2) / determinant;
  const y = (A1 * C2 - A2 * C1) / determinant;
  return { x, y };
}

// 다각형의 점 순서(방향)를 찾는 함수
function getWindingOrder(polygonPoints) {
    let area = 0;
    for (let i = 0; i < polygonPoints.length; i++) {
        const p1 = polygonPoints[i];
        const p2 = polygonPoints[(i + 1) % polygonPoints.length];
        area += (p1.x * p2.y - p2.x * p1.y);
    }
    return Math.sign(area);
}

// 메인 로직: 다각형을 안쪽으로 줄여주는 함수
export function calculateInsetPolygon(points, insetAmount) {
    if (!points || points.length < 3) return [];

    const windingOrder = getWindingOrder(points);
    if (windingOrder === 0) return points; // 유효하지 않으면 원래 포인트 반환

    return points.map((p_current, i) => {
        const p_prev = points[(i - 1 + points.length) % points.length];
        const p_next = points[(i + 1) % points.length];

        const v1 = { x: p_current.x - p_prev.x, y: p_current.y - p_prev.y };
        const n1_raw = { x: -v1.y, y: v1.x };
        const n1 = { x: n1_raw.x * windingOrder, y: n1_raw.y * windingOrder };
        const n1_len = Math.sqrt(n1.x * n1.x + n1.y * n1.y);
        if (n1_len === 0) return p_current;
        const n1_norm = { x: n1.x / n1_len, y: n1.y / n1_len };

        const p1_offset = { x: p_prev.x + n1_norm.x * insetAmount, y: p_prev.y + n1_norm.y * insetAmount };
        const p2_offset = { x: p_current.x + n1_norm.x * insetAmount, y: p_current.y + n1_norm.y * insetAmount };

        const v2 = { x: p_next.x - p_current.x, y: p_next.y - p_current.y };
        const n2_raw = { x: -v2.y, y: v2.x };
        const n2 = { x: n2_raw.x * windingOrder, y: n2_raw.y * windingOrder };
        const n2_len = Math.sqrt(n2.x * n2.x + n2.y * n2.y);
        if (n2_len === 0) return p_current;
        const n2_norm = { x: n2.x / n2_len, y: n2.y / n2_len };

        const p3_offset = { x: p_current.x + n2_norm.x * insetAmount, y: p_current.y + n2_norm.y * insetAmount };
        const p4_offset = { x: p_next.x + n2_norm.x * insetAmount, y: p_next.y + n2_norm.y * insetAmount };

        return calculateIntersectionPoint(
            p1_offset.x, p1_offset.y, p2_offset.x, p2_offset.y,
            p3_offset.x, p3_offset.y, p4_offset.x, p4_offset.y
        ) || p_current;
    });
}

// =========================================================
// 새로 추가된 함수들: 가구 충돌 감지 및 회전 사각형 계산
// =========================================================

/**
 * 주어진 사각형의 중심, 너비, 높이, 회전 각도를 바탕으로 네 모서리 좌표를 계산합니다.
 * Calculates the four corner coordinates of a rectangle based on its center, width, height, and rotation angle.
 *
 * @param {number} cx - 사각형 중심의 X 좌표. X coordinate of the rectangle's center.
 * @param {number} cy - 사각형 중심의 Y 좌표. Y coordinate of the rectangle's center.
 * @param {number} width - 사각형의 너비. Width of the rectangle.
 * @param {number} height - 사각형의 높이. Height of the rectangle.
 * @param {number} angleDeg - 회전 각도 (도). Rotation angle in degrees.
 * @returns {Array<Object>} - 네 모서리 좌표를 담은 배열. Array containing the four corner coordinates.
 */
export const getRotatedRectCorners = (cx, cy, width, height, angleDeg) => {
    const angleRad = angleDeg * Math.PI / 180; // 각도를 라디안으로 변환. Convert angle to radians.
    const halfWidth = width / 2;
    const halfHeight = height / 2;

    // 회전 전 각 모서리 좌표 (중심 기준). Corners before rotation (relative to center).
    const corners = [
        { x: -halfWidth, y: -halfHeight }, // Top-left
        { x: halfWidth, y: -halfHeight },  // Top-right
        { x: halfWidth, y: halfHeight },   // Bottom-right
        { x: -halfWidth, y: halfHeight }   // Bottom-left
    ];

    // 각 모서리를 회전하고 중심 좌표를 더합니다. Rotate each corner and add center coordinates.
    return corners.map(p => {
        const rotatedX = p.x * Math.cos(angleRad) - p.y * Math.sin(angleRad);
        const rotatedY = p.x * Math.sin(angleRad) + p.y * Math.cos(angleRad);
        return { x: rotatedX + cx, y: rotatedY + cy };
    });
};

/**
 * 두 선분(p1-p2와 p3-p4)이 교차하는지 확인합니다.
 * Checks if two line segments (p1-p2 and p3-p4) intersect.
 *
 * @param {Object} p1 - 첫 번째 선분의 시작점. Start point of the first segment.
 * @param {Object} p2 - 첫 번째 선분의 끝점. End point of the first segment.
 * @param {Object} p3 - 두 번째 선분의 시작점. Start point of the second segment.
 * @param {Object} p4 - 두 번째 선분의 끝점. End point of the second segment.
 * @returns {boolean} - 교차하면 true, 아니면 false. True if intersects, false otherwise.
 */
export const lineIntersectsLine = (p1, p2, p3, p4) => {
    // 방향 벡터. Direction vectors.
    const s1_x = p2.x - p1.x;
    const s1_y = p2.y - p1.y;
    const s2_x = p4.x - p3.x;
    const s2_y = p4.y - p3.y;

    const denominator = (-s2_x * s1_y + s1_x * s2_y);
    if (denominator === 0) { // 선분들이 평행하거나 동일선상에 있음. Segments are parallel or collinear.
        return false;
    }

    const s = (-s1_y * (p1.x - p3.x) + s1_x * (p1.y - p3.y)) / denominator;
    const t = (s2_x * (p1.y - p3.y) - s2_y * (p1.x - p3.x)) / denominator;

    // 교차점이 두 선분 안에 있는지 확인. Check if intersection point lies within both segments.
    return (s >= 0 && s <= 1 && t >= 0 && t <= 1);
};

/**
 * 두 회전된 사각형이 겹치는지 확인합니다 (Separating Axis Theorem - SAT 기반).
 * Checks if two rotated rectangles overlap (based on Separating Axis Theorem - SAT).
 *
 * @param {Array<Object>} rect1Corners - 첫 번째 사각형의 네 모서리 좌표. Four corner coordinates of the first rectangle.
 * @param {Array<Object>} rect2Corners - 두 번째 사각형의 네 모서리 좌표. Four corner coordinates of the second rectangle.
 * @returns {boolean} - 겹치면 true, 아니면 false. True if overlaps, false otherwise.
 */
export const rotatedRectsOverlap = (rect1Corners, rect2Corners) => {
    const axes = [];

    // rect1의 각 변에 수직인 축을 추가. Add axes perpendicular to each side of rect1.
    for (let i = 0; i < rect1Corners.length; i++) {
        const p1 = rect1Corners[i];
        const p2 = rect1Corners[(i + 1) % rect1Corners.length];
        const edgeX = p2.x - p1.x;
        const edgeY = p2.y - p1.y;
        axes.push({ x: -edgeY, y: edgeX }); // 수직 벡터. Perpendicular vector.
    }

    // rect2의 각 변에 수직인 축을 추가. Add axes perpendicular to each side of rect2.
    for (let i = 0; i < rect2Corners.length; i++) {
        const p1 = rect2Corners[i];
        const p2 = rect2Corners[(i + 1) % rect2Corners.length];
        const edgeX = p2.x - p1.x;
        const edgeY = p2.y - p1.y;
        axes.push({ x: -edgeY, y: edgeX });
    }

    // 각 축에 대해 투영하여 겹치는지 확인. Project onto each axis and check for overlap.
    for (const axis of axes) {
        // 축의 길이를 1로 정규화. Normalize axis to unit length.
        const length = Math.sqrt(axis.x * axis.x + axis.y * axis.y);
        const normalizedAxis = { x: axis.x / length, y: axis.y / length };

        // 각 사각형의 투영된 범위 계산. Calculate projected ranges for each rectangle.
        let min1 = Infinity, max1 = -Infinity;
        for (const p of rect1Corners) {
            const projection = p.x * normalizedAxis.x + p.y * normalizedAxis.y;
            min1 = Math.min(min1, projection);
            max1 = Math.max(max1, projection);
        }

        let min2 = Infinity, max2 = -Infinity;
        for (const p of rect2Corners) {
            const projection = p.x * normalizedAxis.x + p.y * normalizedAxis.y;
            min2 = Math.min(min2, projection);
            max2 = Math.max(max2, projection);
        }

        // 투영된 범위가 겹치지 않으면 분리 축이 존재하므로 겹치지 않음.
        // If projected ranges do not overlap, a separating axis exists, meaning no overlap.
        if (max1 < min2 || max2 < min1) {
            return false;
        }
    }
    // 모든 축에서 겹치면 사각형들이 겹침. If overlaps on all axes, rectangles overlap.
    return true;
};

/**
 * 점이 다각형 내부에 있는지 확인합니다 (레이 캐스팅 알고리즘).
 * Checks if a point is inside a polygon (ray casting algorithm).
 * @param {Object} point - 확인할 점 {x, y}. Point to check {x, y}.
 * @param {Array<Object>} polygon - 다각형의 꼭짓점 배열 [{x, y}, ...]. Array of polygon vertices [{x, y}, ...].
 * @returns {boolean} - 점이 내부에 있으면 true, 아니면 false. True if point is inside, false otherwise.
 */
export const isPointInPolygon = (point, polygon) => {
    let inside = false;
    for (let i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
        const xi = polygon[i].x, yi = polygon[i].y;
        const xj = polygon[j].x, yj = polygon[j].y;

        const intersect = ((yi > point.y) !== (yj > point.y)) &&
            (point.x < (xj - xi) * (point.y - yi) / (yj - yi) + xi);
        if (intersect) inside = !inside;
    }
    return inside;
};

/**
 * 사각형이 다각형 내부에 완전히 포함되는지 확인합니다.
 * Checks if a rectangle is completely contained within a polygon.
 * @param {Array<Object>} rectCorners - 사각형의 네 모서리 좌표. Four corner coordinates of the rectangle.
 * @param {Array<Object>} polygon - 다각형의 꼭짓점 배열. Array of polygon vertices.
 * @returns {boolean} - 사각형이 다각형 내부에 완전히 포함되면 true, 아니면 false. True if rectangle is fully contained, false otherwise.
 */
export const isRectInsidePolygon = (rectCorners, polygon) => {
    // 사각형의 모든 모서리가 다각형 내부에 있는지 확인. Check if all corners of the rectangle are inside the polygon.
    for (const corner of rectCorners) {
        if (!isPointInPolygon(corner, polygon)) {
            return false;
        }
    }
    return true;
};
