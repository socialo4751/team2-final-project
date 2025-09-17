
// 공간 생성 분류 프리셋 정의 (도형, 타일, 문/창문)

//=================================================================
//                            도형 평면도
//=================================================================

// 초기 사각형 도형의 포인트
export const INITIAL_RECTANGLE_POINTS = [
    { x: 400, y: 250 },
    { x: 800, y: 250 },
    { x: 800, y: 550 },
    { x: 400, y: 550 },
];

// 초기 L자형 도형의 포인트
export const INITIAL_L_SHAPE_POINTS = [
    { x: 450, y: 300 },
    { x: 850, y: 300 },
    { x: 850, y: 500 },
    { x: 650, y: 500 },
    { x: 650, y: 600 },
    { x: 450, y: 600 },
];

// 초기 U자형 도형의 포인트
export const INITIAL_U_SHAPE_POINTS = [
    { x: 450, y: 250 },
    { x: 850, y: 250 },
    { x: 850, y: 550 },
    { x: 750, y: 550 },
    { x: 750, y: 350 },
    { x: 550, y: 350 },
    { x: 550, y: 550 },
    { x: 450, y: 550 },
];

// 초기 T자형 도형의 포인트
export const INITIAL_T_SHAPE_POINTS = [
    { x: 400, y: 200 },
    { x: 800, y: 200 },
    { x: 800, y: 300 },
    { x: 650, y: 300 },
    { x: 650, y: 500 },
    { x: 550, y: 500 },
    { x: 550, y: 300 },
    { x: 400, y: 300 },
];

// 모든 도형을 한 객체로 묶어 내보냅니다.
export const SHAPE_PRESETS = {
    rectangle: {
        points: INITIAL_RECTANGLE_POINTS,
        svgPath: "M 20 20 L 80 20 L 80 80 L 20 80 Z"
    },
    'l-shape': {
        points: INITIAL_L_SHAPE_POINTS,
        svgPath: "M 20 20 L 80 20 L 80 50 L 50 50 L 50 80 L 20 80 Z"
    },
    'u-shape': {
        points: INITIAL_U_SHAPE_POINTS,
        svgPath: "M 20 20 L 80 20 L 80 80 L 70 80 L 70 30 L 30 30 L 30 80 L 20 80 Z"
    },
    't-shape': {
        points: INITIAL_T_SHAPE_POINTS,
        svgPath: "M 20 20 L 80 20 L 80 30 L 60 30 L 60 80 L 40 80 L 40 30 L 20 30 Z"
    },
    none: { // 'none' 타입 추가: 빈 화면을 위한 도형
        points: [],
        svgPath: "" // 빈 화면은 SVG path가 없음
    }
};

// =========================================================
//                         타일 이미지
// =========================================================
export const TILE_OPTIONS = [
{ id: 'default', name: '기본 색상', src: null, patternWidth: 100, patternHeight: 100 },
{ id: '1',  name: '밝은 나무무늬',       src: '/data/models_planview/floor/1.png',  patternWidth: 100, patternHeight: 100 },
{ id: '2',  name: '중간 나무무늬',       src: '/data/models_planview/floor/2.png',  patternWidth: 100, patternHeight: 100 },
{ id: '3',  name: '회색 체크',           src: '/data/models_planview/floor/3.png',  patternWidth: 100, patternHeight: 100 },
{ id: '4',  name: '연베이지 단색',       src: '/data/models_planview/floor/4.png',  patternWidth: 100, patternHeight: 100 },
{ id: '5',  name: '흰색 단색',           src: '/data/models_planview/floor/5.png',  patternWidth: 100, patternHeight: 100 },
{ id: '6',  name: '베이지 줄무늬',       src: '/data/models_planview/floor/6.png',  patternWidth: 100, patternHeight: 100 },
{ id: '7',  name: '연베이지 줄무늬',     src: '/data/models_planview/floor/7.png',  patternWidth: 100, patternHeight: 100 },
{ id: '8',  name: '어두운 나무무늬',     src: '/data/models_planview/floor/8.png',  patternWidth: 100, patternHeight: 100 },
{ id: '9',  name: '짙은 회색 나무무늬',  src: '/data/models_planview/floor/9.png',  patternWidth: 100, patternHeight: 100 },
{ id: '10', name: '갈색 줄무늬',         src: '/data/models_planview/floor/10.png', patternWidth: 100, patternHeight: 100 },
{ id: '11', name: '모래색 줄무늬',       src: '/data/models_planview/floor/11.png', patternWidth: 100, patternHeight: 100 },
{ id: '12', name: '모래색 단색',         src: '/data/models_planview/floor/12.png', patternWidth: 100, patternHeight: 100 },
{ id: '13', name: '밝은 흰색',           src: '/data/models_planview/floor/13.png', patternWidth: 100, patternHeight: 100 },
{ id: '14', name: '짙은 나무무늬',       src: '/data/models_planview/floor/14.png', patternWidth: 100, patternHeight: 100 },
{ id: '15', name: '짙은 회색 단색',      src: '/data/models_planview/floor/15.png', patternWidth: 100, patternHeight: 100 },
{ id: '16', name: '연회색 체크',         src: '/data/models_planview/floor/16.png', patternWidth: 100, patternHeight: 100 },
{ id: '17', name: '흰색 체크',           src: '/data/models_planview/floor/17.png', patternWidth: 100, patternHeight: 100 },
];

