// src/utils/snapUtils.js

// 부동 소수점 오차를 고려하여 두 점이 같은지 확인
export const arePointsEqual = (p1, p2, epsilon = 0.001) => {
    return Math.abs(p1.x - p2.x) < epsilon && Math.abs(p1.y - p2.y) < epsilon;
};

// 점 o, a, b의 방향성 계산 (Collinear, Clockwise, Counterclockwise)
// 0: 콜리니어(일직선), 1: 시계 방향, 2: 반시계 방향
export const orientation = (p, q, r) => {
    // Math.fround 제거 및 r.y - p.y 로 수정
    const val = (q.y - p.y) * (r.x - q.x) - (q.x - p.x) * (r.y - p.y);
    if (Math.abs(val) < 0.001) return 0; // 충분히 작으면 콜리니어로 간주
    return (val > 0) ? 1 : 2; // clockwise or counterclockwise
};

// 점 q가 선분 'pr' 위에 있는지 확인 (콜리니어 조건에서)
export const onSegment = (p, q, r) => {
    return (
        q.x <= Math.max(p.x, r.x) + 0.001 && q.x >= Math.min(p.x, r.x) - 0.001 &&
        q.y <= Math.max(p.y, r.y) + 0.001 && q.y >= Math.min(p.y, r.y) - 0.001
    );
};

// 두 선분 (p1, q1)과 (p2, q2)가 교차하는지 확인하는 함수
export const doIntersect = (p1, q1, p2, q2) => {
    if (arePointsEqual(p1, q1) || arePointsEqual(p2, q2)) return false;

    const o1 = orientation(p1, q1, p2);
    const o2 = orientation(p1, q1, q2);
    const o3 = orientation(p2, q2, p1);
    const o4 = orientation(p2, q2, q1);

    // 일반적인 경우
    if (o1 !== 0 && o2 !== 0 && o3 !== 0 && o4 !== 0 && o1 !== o2 && o3 !== o4) {
        return true;
    }

    // 특수한 경우 (콜리니어 상황에서 겹치는 경우)
    if (o1 === 0 && onSegment(p1, p2, q1)) return true;
    if (o2 === 0 && onSegment(p1, q2, q1)) return true;
    if (o3 === 0 && onSegment(p2, p1, q2)) return true;
    if (o4 === 0 && onSegment(p2, q1, q2)) return true;

    return false;
};

// 다각형이 스스로 교차하는지 확인하는 함수
export const isSelfIntersecting = (points) => {
    const n = points.length;
    if (n < 4) return false;

    for (let i = 0; i < n; i++) {
        const p1 = points[i];
        const q1 = points[(i + 1) % n];

        for (let j = i + 1; j < n; j++) {
            const p2 = points[j];
            const q2 = points[(j + 1) % n];

            const sharedEndpoints =
                (arePointsEqual(p1, p2) ? 1 : 0) +
                (arePointsEqual(p1, q2) ? 1 : 0) +
                (arePointsEqual(q1, p2) ? 1 : 0) +
                (arePointsEqual(q1, q2) ? 1 : 0);

            if (sharedEndpoints === 0) {
                if (doIntersect(p1, q1, p2, q2)) {
                    return true;
                }
            }
        }
    }
    return false;
};

// 스냅 로직 함수
export const getSnappedPoint = (currentX, currentY, points, draggingPointIndex, snappingThreshold) => {
    let snappedX = currentX;
    let snappedY = currentY;

    if (!points || points.length === 0 || draggingPointIndex === null) {
        return { x: snappedX, y: snappedY };
    }

    const n = points.length;
    const prevPointIndex = (draggingPointIndex - 1 + n) % n;
    const nextPointIndex = (draggingPointIndex + 1) % n;

    const prevPoint = points[prevPointIndex];
    const nextPoint = points[nextPointIndex];

    // 1. 인접한 점의 X 또는 Y 좌표에 스냅
    if (Math.abs(currentX - prevPoint.x) < snappingThreshold) {
        snappedX = prevPoint.x;
    }
    if (Math.abs(currentY - prevPoint.y) < snappingThreshold) {
        snappedY = prevPoint.y;
    }
    if (Math.abs(currentX - nextPoint.x) < snappingThreshold) {
        snappedX = nextPoint.x;
    }
    if (Math.abs(currentY - nextPoint.y) < snappingThreshold) {
        snappedY = nextPoint.y;
    }

    // 2. 다른 모든 점들의 X 또는 Y 좌표에 스냅
    points.forEach((p, index) => {
        if (index === draggingPointIndex || index === prevPointIndex || index === nextPointIndex) {
            return;
        }
        if (Math.abs(currentX - p.x) < snappingThreshold) {
            snappedX = p.x;
        }
        if (Math.abs(currentY - p.y) < snappingThreshold) {
            snappedY = p.y;
        }
    });

    return { x: snappedX, y: snappedY };
};