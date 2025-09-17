import { useState, useRef, useEffect, useCallback } from 'react';
import { isSelfIntersecting, getSnappedPoint } from '../utils/snapUtil.js';
import { FURNITURE_PRESETS } from '../utils/furnitureDefinitions';
import { getRotatedRectCorners, rotatedRectsOverlap } from '../utils/geometry.js';
import { v4 as uuidv4 } from 'uuid';

const PIXEL_TO_METER_SCALE = 0.01;
const SNAPPING_THRESHOLD = 15;
const SMALL_GRID_SIZE = 10;
const LARGE_SNAP_THRESHOLD = 10;

const safeMod = (n, m) => ((n % m) + m) % m;

const moveItemToFront = (items, itemId) => {
  const idx = items.findIndex(item => item.id === itemId);
  if (idx === -1) return items;
  const copy = [...items];
  const [picked] = copy.splice(idx, 1);
  copy.push(picked);
  return copy;
};

export const useRoomEditorInteractions = (
  points, setPoints, toolMode, setToolMode,
  placedFurnitureItems, setPlacedFurnitureItems,
  placedWallItems, setPlacedWallItems,
  selectedFurnitureId, svgRef, svgPan, setSvgPan, viewBox, selectedTileOption,
  selectedPlacedFurnitureId, setSelectedPlacedFurnitureId
) => {
  const [draggingPointIndex, setDraggingPointIndex] = useState(null);
  const [hoveredPointIndex, setHoveredPointIndex] = useState(null);
  const [draggingSvg, setDraggingSvg] = useState(false);
  const lastMousePos = useRef({ x: 0, y: 0 });

  const [ghostFurniture, setGhostFurniture] = useState(null);
  const [draggingFurnitureId, setDraggingFurnitureId] = useState(null);
  const [contextMenuState, setContextMenuState] = useState({ visible: false, x: 0, y: 0, itemType: null, itemIndex: null });
  const [ghostWall, setGhostWall] = useState(null);

  // placing(특정 아이템 위/아래로) 단계에서 쓰는 임시 상태
  const [itemToPlace, setItemToPlace] = useState(null); // { id, mode: 'on_top'|'under' }

  const getSvgCoordinates = useCallback((clientX, clientY) => {
    const svg = svgRef.current;
    if (!svg) return { x: 0, y: 0 };
    const CTM = svg.getScreenCTM();
    if (!CTM) return { x: 0, y: 0 };
    const pt = svg.createSVGPoint();
    pt.x = clientX; pt.y = clientY;
    const sp = pt.matrixTransform(CTM.inverse());
    return { x: sp.x - svgPan.x, y: sp.y - svgPan.y };
  }, [svgRef, svgPan]);

  const checkFurnitureIntersection = useCallback((newFurniture, existingItems) => {
    const newDef = FURNITURE_PRESETS.find(d => d.id === newFurniture.furnitureId);
    if (!newDef) return null;
    const nW = (newDef.defaultWidth || 0) / PIXEL_TO_METER_SCALE;
    const nH = (newDef.defaultDepth || 0) / PIXEL_TO_METER_SCALE;
    const rectN = getRotatedRectCorners(newFurniture.x, newFurniture.y, nW, nH, newFurniture.rotation || 0);

    for (const other of existingItems) {
      if (other.id === newFurniture.id) continue;
      const oDef = FURNITURE_PRESETS.find(d => d.id === other.furnitureId);
      if (!oDef) continue;
      const oW = (oDef.defaultWidth || 0) / PIXEL_TO_METER_SCALE;
      const oH = (oDef.defaultDepth || 0) / PIXEL_TO_METER_SCALE;
      const rectO = getRotatedRectCorners(other.x, other.y, oW, oH, other.rotation || 0);
      if (rotatedRectsOverlap(rectN, rectO)) return other;
    }
    return null;
  }, []);

  const snapToTile = useCallback(({ x, y }) => {
    let nx = Math.round(x / SMALL_GRID_SIZE) * SMALL_GRID_SIZE;
    let ny = Math.round(y / SMALL_GRID_SIZE) * SMALL_GRID_SIZE;
    if (selectedTileOption?.patternWidth && selectedTileOption?.patternHeight) {
      const tileW = selectedTileOption.patternWidth;
      const tileH = selectedTileOption.patternHeight;
      const rx = safeMod(nx, tileW);
      const ry = safeMod(ny, tileH);
      if (rx < LARGE_SNAP_THRESHOLD || rx > tileW - LARGE_SNAP_THRESHOLD) nx = Math.round(nx / tileW) * tileW;
      if (ry < LARGE_SNAP_THRESHOLD || ry > tileH - LARGE_SNAP_THRESHOLD) ny = Math.round(ny / tileH) * tileH;
    }
    return { x: nx, y: ny };
  }, [selectedTileOption]);

  const isValidFurniturePlacement = useCallback(() => true, []);

  const handleChangeZIndex = useCallback((itemId, direction) => {
    setPlacedFurnitureItems(prev => prev.map(item =>
      item.id === itemId ? { ...item, zIndex: (item.zIndex ?? 0) + (direction === 'up' ? 1 : -1) } : item
    ));
  }, [setPlacedFurnitureItems]);

  const handleMouseDown = useCallback((e) => {
    if (contextMenuState.visible) setContextMenuState({ visible: false, x: 0, y: 0, itemType: null, itemIndex: null });
    if (e.button !== 0) return;

    const { x: mouseX, y: mouseY } = getSvgCoordinates(e.clientX, e.clientY);

    // placing 모드: 특정 아이템을 다른 가구 위/아래에 맞추는 단계
    if (toolMode === 'placing' && itemToPlace) {
      const clickedItem = placedFurnitureItems.find(item => {
        const def = FURNITURE_PRESETS.find(d => d.id === item.furnitureId);
        if (!def) return false;
        const rad = (item.rotation || 0) * Math.PI / 180;
        const cos = Math.cos(rad), sin = Math.sin(rad);
        const lx = mouseX - item.x, ly = mouseY - item.y;
        const rx = lx * cos + ly * sin;
        const ry = -lx * sin + ly * cos;
        const w = (def.defaultWidth || 0) / PIXEL_TO_METER_SCALE;
        const h = (def.defaultDepth || 0) / PIXEL_TO_METER_SCALE;
        return Math.abs(rx) < w / 2 && Math.abs(ry) < h / 2;
      });

      if (clickedItem) {
        setPlacedFurnitureItems(prev => {
          const next = prev.map(it => ({ ...it }));
          const idx = next.findIndex(it => it.id === itemToPlace.id);
          if (idx !== -1) {
            next[idx].x = clickedItem.x;
            next[idx].y = clickedItem.y;
            next[idx].placedOnFurnitureId = clickedItem.id;
            next[idx].placementMode = itemToPlace.mode; // 'on_top'|'under'
          }
          return moveItemToFront(next, itemToPlace.id);
        });
        setItemToPlace(null);
        setToolMode('move');
        setSelectedPlacedFurnitureId(null);
      }
      return;
    }

    if (toolMode === 'move') {
      // 점 먼저 체크
      const clickedPointIndex = points.findIndex(p => Math.abs(p.x - mouseX) < 10 && Math.abs(p.y - mouseY) < 10);
      if (clickedPointIndex !== -1) {
        setDraggingPointIndex(clickedPointIndex);
        setSelectedPlacedFurnitureId(null);
        return;
      }
      // 가구 hit test
      const hit = [...placedFurnitureItems].reverse().find(item => {
        const def = FURNITURE_PRESETS.find(d => d.id === item.furnitureId);
        if (!def) return false;
        const rad = (item.rotation || 0) * Math.PI / 180;
        const cos = Math.cos(rad), sin = Math.sin(rad);
        const lx = mouseX - item.x, ly = mouseY - item.y;
        const rx = lx * cos + ly * sin;
        const ry = -lx * sin + ly * cos;
        const w = (def.defaultWidth || 0) / PIXEL_TO_METER_SCALE;
        const h = (def.defaultDepth || 0) / PIXEL_TO_METER_SCALE;
        return Math.abs(rx) < w / 2 && Math.abs(ry) < h / 2;
      });
      if (hit) {
        setSelectedPlacedFurnitureId(hit.id);
        setDraggingFurnitureId(hit.id);
        setPlacedFurnitureItems(prev => moveItemToFront(prev, hit.id));
      } else {
        setSelectedPlacedFurnitureId(null);
        setDraggingSvg(true);
        lastMousePos.current = { x: e.clientX, y: e.clientY };
        if (svgRef.current) svgRef.current.style.cursor = 'grabbing';
      }
    }
  }, [contextMenuState, getSvgCoordinates, itemToPlace, placedFurnitureItems, points, setPlacedFurnitureItems, setSelectedPlacedFurnitureId, setToolMode, svgRef, toolMode]);

  // 고스트를 "클릭 없이"도 보이게: add-furniture 상태에서 mousemove로 생성/업데이트
  const rafId = useRef(null);
  const schedule = (fn) => { if (rafId.current) cancelAnimationFrame(rafId.current); rafId.current = requestAnimationFrame(fn); };

  const handleMouseMove = useCallback((e) => {
    schedule(() => {
      const { x: mx, y: my } = getSvgCoordinates(e.clientX, e.clientY);

      // 가구 드래그
      if (draggingFurnitureId) {
        const { x, y } = snapToTile({ x: mx, y: my });
        setPlacedFurnitureItems(prev => prev.map(it => it.id === draggingFurnitureId ? ({ ...it, x, y }) : it));
        return;
      }

      // 점 드래그
      if (draggingPointIndex !== null) {
        const { x: sx, y: sy } = getSnappedPoint(mx, my, points, draggingPointIndex, SNAPPING_THRESHOLD);
        const candidate = [...points];
        candidate[draggingPointIndex] = { x: sx, y: sy };
        if (!isSelfIntersecting(candidate)) setPoints(candidate);
        return;
      }

      // 팬
      if (draggingSvg) {
        const dx = e.clientX - lastMousePos.current.x;
        const dy = e.clientY - lastMousePos.current.y;
        setSvgPan(prev => ({ x: prev.x + dx, y: prev.y + dy }));
        lastMousePos.current = { x: e.clientX, y: e.clientY };
        return;
      }

      // 고스트 생성/업데이트
      if (toolMode === 'add-furniture' && selectedFurnitureId) {
        const { x, y } = snapToTile({ x: mx, y: my });
        setGhostFurniture(prev =>
          prev && prev.furnitureId === selectedFurnitureId
            ? { ...prev, x, y }
            : { id: uuidv4(), furnitureId: selectedFurnitureId, x, y, rotation: 0, placedOnFurnitureId: null }
        );
        return;
      }

      // 호버 포인트 표시
      const hIdx = points.findIndex(p => Math.abs(p.x - mx) < 10 && Math.abs(p.y - my) < 10);
      setHoveredPointIndex(hIdx);
    });
  }, [draggingFurnitureId, draggingPointIndex, draggingSvg, getSvgCoordinates, points, selectedFurnitureId, setPlacedFurnitureItems, setPoints, setSvgPan, snapToTile, toolMode]);

  const handleMouseUp = useCallback(() => {
    // 고스트 확정 배치
    if (ghostFurniture) {
      const { x, y } = snapToTile({ x: ghostFurniture.x, y: ghostFurniture.y });
      const newItem = {
        id: uuidv4(),
        furnitureId: ghostFurniture.furnitureId,
        x, y, rotation: 0,
        placedOnFurnitureId: null,
        placementMode: 'normal', // ✅ 첫 배치는 무조건 'normal'
        zIndex: 0,
      };
      if (isValidFurniturePlacement(newItem, placedFurnitureItems, points)) {
        setPlacedFurnitureItems(prev => [...prev, newItem]);
        setSelectedPlacedFurnitureId(newItem.id);
      }
      setGhostFurniture(null);
      setToolMode('move');
    }

    setDraggingPointIndex(null);
    setDraggingSvg(false);
    setDraggingFurnitureId(null);
    if (svgRef.current) svgRef.current.style.cursor = 'grab';
  }, [ghostFurniture, isValidFurniturePlacement, placedFurnitureItems, points, setPlacedFurnitureItems, setSelectedPlacedFurnitureId, setToolMode, snapToTile, svgRef]);

  const handleDoubleClick = useCallback((e) => {
    if (toolMode !== 'move') return;
    const { x, y } = getSvgCoordinates(e.clientX, e.clientY);
    const p = { x, y };

    let min = Infinity, at = -1;
    for (let i = 0; i < points.length; i++) {
      const p1 = points[i], p2 = points[(i + 1) % points.length];
      const dist = Math.abs((p2.y - p1.y) * p.x - (p2.x - p1.x) * p.y + p2.x * p1.y - p2.y * p1.x) /
                   Math.sqrt((p2.y - p1.y) ** 2 + (p2.x - p1.x) ** 2);
      const dot = (p.x - p1.x) * (p2.x - p1.x) + (p.y - p1.y) * (p2.y - p1.y);
      const lenSq = (p2.x - p1.x) ** 2 + (p2.y - p1.y) ** 2;
      if (dist < min && dot >= 0 && dot <= lenSq) { min = dist; at = i + 1; }
    }
    if (min < 15 && at !== -1) {
      const candidate = [...points.slice(0, at), p, ...points.slice(at)];
      if (!isSelfIntersecting(candidate)) setPoints(candidate);
    }
  }, [getSvgCoordinates, points, setPoints, toolMode]);

  const DELETE_POINT_THRESHOLD = 12; // 코너로 판정할 최대 거리(px)

  const handleContextMenu = useCallback((e) => {

   // 바닥 클릭/드래그 로직 막기
   e.preventDefault();
   e.stopPropagation();

   // 점 삭제는 move 모드에서만
   if (toolMode !== 'move') return;

   const { x: mx, y: my } = getSvgCoordinates(e.clientX, e.clientY);

   // 가장 가까운 코너 찾기
   let nearestIdx = -1;
   let nearestDist = Infinity;
   for (let i = 0; i < points.length; i++) {
     const dx = points[i].x - mx;
     const dy = points[i].y - my;
     const d = Math.hypot(dx, dy);
     if (d < nearestDist) {
       nearestDist = d;
       nearestIdx = i;
     }
   }

   // 코너로 판정되면 삭제 시도
   if (nearestIdx !== -1 && nearestDist <= DELETE_POINT_THRESHOLD) {
     // 최소 3점 유지
     if (points.length <= 3) return;
     const candidate = points.filter((_, idx) => idx !== nearestIdx);
     // 자기교차 방지
     if (!isSelfIntersecting(candidate)) {
       setPoints(candidate);
     }
   }
 }, [getSvgCoordinates, points, setPoints, toolMode]);

  const handleDeleteFurniture = useCallback((id) => {
    setPlacedFurnitureItems(prev => prev.filter(it => it.id !== id));
    if (selectedPlacedFurnitureId === id) setSelectedPlacedFurnitureId(null);
  }, [selectedPlacedFurnitureId, setPlacedFurnitureItems, setSelectedPlacedFurnitureId]);

const handleRotateFurniture = useCallback((id) => {
   setPlacedFurnitureItems(prev => prev.map(item => {
     if (item.id !== id) return item;
     // 90도 스텝 + 스냅
     const curr = Math.round((item.rotation || 0) / 90) * 90;
     const next = (curr + 90) % 360;
     return { ...item, rotation: next };
   }));
 }, [setPlacedFurnitureItems]);

  // 배치 모드 전환: ↑/↓ 버튼 → on_top/under 토글 (같은 버튼 다시 누르면 normal)
  const handleSetPlacementMode = useCallback((id, nextMode /* 'on_top' | 'under' */) => {
    setPlacedFurnitureItems(prev => {
      const next = prev.map(it => ({ ...it }));
      const idx = next.findIndex(it => it.id === id);
      if (idx === -1) return prev;

      const t = next[idx];
      const current = t.placementMode || 'normal';
      const willBe = (current === nextMode) ? 'normal' : nextMode; // 토글

      t.placementMode = willBe;

      if (willBe === 'on_top' || willBe === 'under') {
        const parent = checkFurnitureIntersection(t, next.filter(it => it.id !== id));
        t.placedOnFurnitureId = parent ? parent.id : null;
      } else {
        t.placedOnFurnitureId = null;
      }
      return next;
    });
  }, [checkFurnitureIntersection, setPlacedFurnitureItems]);

  // 3D -> 2D 복귀 시 커서/상태 초기화
  useEffect(() => { if (svgRef.current) svgRef.current.style.cursor = 'grab'; }, [svgRef]);

  return {
    draggingPointIndex, hoveredPointIndex, ghostFurniture, ghostWall,
    contextMenuState, setContextMenuState,
    handleMouseDown, handleMouseMove, handleMouseUp,
    handleDoubleClick, handleContextMenu,
    handleDeleteFurniture, handleRotateFurniture,
    onStartPlacementMode: (id, mode) => setItemToPlace({ id, mode }),
    handleChangeZIndex,
    handleSetPlacementMode,
  };
};
