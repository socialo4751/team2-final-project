import React, { useEffect, useState, useMemo } from 'react';
import RoomShapeRenderer from './RoomShapeRenderer.jsx';
import { FURNITURE_PRESETS } from '../../../utils/furnitureDefinitions.js';

const PIXEL_TO_METER_SCALE = 0.01;

function RoomCanvas({
  svgRef, width, height, viewBox, svgPan, points, selectedTileOption,
  centroid, area, sideLengths, draggingPointIndex, hoveredPointIndex,
  placedFurnitureItems, ghostFurniture, ghostWall, selectedPlacedFurnitureId,
  handleMouseDown, handleMouseMove, handleMouseUp, handleDoubleClick, handleContextMenu,
  onStartPlacementMode, onDeleteFurniture, onRotateFurniture, onAssetsReady,
  onSetPlacementMode,
}) {
  const [tileDataUrl, setTileDataUrl] = useState(null);
  const [furnitureDataMap, setFurnitureDataMap] = useState(new Map());

  // 아이콘 클릭 시 바닥(onMouseDown) 이벤트로 전파되지 않게 막기
  const stopMouseDown = (e) => { e.preventDefault(); e.stopPropagation(); };

  const getFurnitureDimensions = (def) => {
    const displayWidth = (def.defaultWidth || 0) / PIXEL_TO_METER_SCALE;
    const displayHeight = (def.defaultDepth || 0) / PIXEL_TO_METER_SCALE;
    return { displayWidth, displayHeight };
  };

  const toDataUrl = async (src) => {
    if (!src) return null;
    if (typeof src === 'string' && src.startsWith('data:')) return src;
    const res = await fetch(src, { credentials: 'same-origin' });
    const blob = await res.blob();
    return await new Promise((resolve) => {
      const reader = new FileReader();
      reader.onloadend = () => resolve(reader.result);
      reader.readAsDataURL(blob);
    });
  };

  useEffect(() => {
    let cancelled = false;
    (async () => {
      if (selectedTileOption?.src) {
        try {
          const url = await toDataUrl(selectedTileOption.src);
          if (!cancelled) setTileDataUrl(url);
        } catch {
          if (!cancelled) setTileDataUrl(null);
        }
      } else {
        setTileDataUrl(null);
      }
    })();
    return () => { cancelled = true; };
  }, [selectedTileOption]);

  // 배치된 가구 + 고스트 가구 이미지 프리페치
  useEffect(() => {
    let cancelled = false;
    (async () => {
      const map = new Map();
      const targets = [...(placedFurnitureItems || [])];
      if (ghostFurniture) targets.push(ghostFurniture);
      for (const it of targets) {
        const def = FURNITURE_PRESETS.find(d => d.id === it.furnitureId);
        const src = def?.planViewImage || def?.thumbnail || null;
        if (!src) continue;
        try {
          const url = await toDataUrl(src);
          map.set(it.furnitureId, url);
        } catch {}
      }
      if (!cancelled) setFurnitureDataMap(map);
    })();
    return () => { cancelled = true; };
  }, [placedFurnitureItems, ghostFurniture]);

  useEffect(() => {
    const needTile = !!selectedTileOption?.src;
    const tileOk = needTile ? !!tileDataUrl : true;
    const ids = new Set((placedFurnitureItems || []).map(i => i.furnitureId));
    let furnOk = true;
    for (const id of ids) if (!furnitureDataMap.get(id)) { furnOk = false; break; }
    if (tileOk && furnOk && typeof onAssetsReady === 'function') onAssetsReady();
  }, [selectedTileOption, tileDataUrl, placedFurnitureItems, furnitureDataMap, onAssetsReady]);

  // 2D 시각적 레이어링: under < normal < on_top
  const modeWeight = (it) => (it.placementMode === 'under' ? -1 : it.placementMode === 'on_top' ? 1 : 0);
  const itemsForRender = useMemo(() => {
    const arr = [...placedFurnitureItems];
    arr.sort((a, b) => {
      const mw = modeWeight(a) - modeWeight(b);
      if (mw !== 0) return mw;
      const za = a.zIndex ?? 0, zb = b.zIndex ?? 0;
      if (za !== zb) return za - zb;
      return a.id.localeCompare(b.id);
    });
    return arr;
  }, [placedFurnitureItems]);

  // SVG 필터: on_top 가구에 살짝 그림자
  const shadowFilter = (
    <filter id="topShadow" x="-50%" y="-50%" width="200%" height="200%">
      <feDropShadow dx="0" dy="2" stdDeviation="2" floodOpacity="0.35"/>
    </filter>
  );

  // 가구 "이미지"만 그리는 렌더러 (컨트롤/테두리는 제외: 오버레이에서 따로 그림)
  const renderFurnitureImage = (item) => {
    const def = FURNITURE_PRESETS.find(d => d.id === item.furnitureId);
    if (!def) return null;
    const { displayWidth, displayHeight } = getFurnitureDimensions(def);
    const dataUrl = furnitureDataMap.get(item.furnitureId);
    const isTop = item.placementMode === 'on_top';

    return (
      <g key={item.id} transform={`translate(${item.x}, ${item.y}) rotate(${item.rotation || 0})`} pointerEvents="all">
        {dataUrl ? (
          <image
            xlinkHref={dataUrl}
            x={-displayWidth / 2}
            y={-displayHeight / 2}
            width={displayWidth}
            height={displayHeight}
            preserveAspectRatio="none"
            style={{ pointerEvents: 'visiblePainted', filter: isTop ? 'url(#topShadow)' : 'none', opacity: 1 }}
          />
        ) : (
          <rect
            x={-displayWidth / 2}
            y={-displayHeight / 2}
            width={displayWidth}
            height={displayHeight}
            fill="rgba(100,100,255,0.3)"
            style={{ filter: isTop ? 'url(#topShadow)' : 'none' }}
          />
        )}

      </g>
    );
  };

  // 선택된 가구의 "테두리 + 컨트롤"을 맨 마지막에 한 번 더 그림(오버레이)
  const renderSelectedOverlay = () => {
    if (!selectedPlacedFurnitureId) return null;
    const item = placedFurnitureItems.find(i => i.id === selectedPlacedFurnitureId);
    if (!item) return null;

    const def = FURNITURE_PRESETS.find(d => d.id === item.furnitureId);
    if (!def) return null;
    const { displayWidth, displayHeight } = getFurnitureDimensions(def);
    const isTop = item.placementMode === 'on_top';
    const isUnder = item.placementMode === 'under';

    const ICON_MARGIN = 26;
    const iconBaseTranslate = `rotate(${-(item.rotation || 0)}) translate(0, ${-displayHeight/2 - ICON_MARGIN})`;

    return (
      <g key={`${item.id}-overlay`} transform={`translate(${item.x}, ${item.y}) rotate(${item.rotation || 0})`} pointerEvents="none">
        {/* 선택 테두리 — 항상 최상단에 보여서 겹쳐도 보임 */}
        <rect
          x={-displayWidth / 2}
          y={-displayHeight / 2}
          width={displayWidth}
          height={displayHeight}
          fill="none"
          stroke="blue"
          strokeWidth="2"
          strokeDasharray="5 5"
          pointerEvents="none"
        />

              {/* 선택된 경우에만 모드 배지(↑/↓) 노출 */}
       {item.placementMode !== 'normal' && (
         <g transform={`rotate(${-(item.rotation || 0)}) translate(${ -displayWidth/2 + 6 }, ${ -displayHeight/2 + 6 })`} pointerEvents="none">
           <rect rx="4" ry="4" width="20" height="16" fill={isTop ? '#2196f3' : '#673ab7'} opacity="0.95" />
           <text x="10" y="11" textAnchor="middle" fontSize="11" fill="#fff">{isTop ? '↑' : '↓'}</text>
         </g>
        )}

         {/* 컨트롤 아이콘: 12시 방향 오버레이 */}
         <g transform={iconBaseTranslate} pointerEvents="all" onMouseDown={stopMouseDown}>
           {/* ▶ 아이콘 뒤 배경 바(테두리가 지나가도 아이콘이 가려보이지 않게) */}
           
          {/* 투명 히트박스 */}
          <rect x={-52} y={-10} width={140} height={40} fill="transparent" pointerEvents="visibleFill" onMouseDown={stopMouseDown} />

          {/* 회전(90°) */}
          <g data-is-icon="true" pointerEvents="all" onMouseDown={stopMouseDown}
             onClick={(e) => { e.stopPropagation(); onRotateFurniture(item.id); }}
             style={{ cursor: 'pointer' }} transform="translate(-34, 0)">
            <circle cx="14" cy="14" r="14" fill="#1890ff" pointerEvents="visiblePainted" />
            <path d="M 19 11 A 7 7 0 1 1 14 8" fill="none" stroke="white" strokeWidth="2.5" pointerEvents="none" />
            <path d="M 14 5 L 14 8 L 11 8" fill="none" stroke="white" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round" pointerEvents="none" />
          </g>

          {/* 위(on_top) — 토글 */}
          <g data-is-icon="true" pointerEvents="all" onMouseDown={stopMouseDown}
             onClick={(e) => { e.stopPropagation(); onSetPlacementMode(item.id, 'on_top'); }}
             style={{ cursor: 'pointer' }} transform="translate(0, 0)">
            <circle cx="14" cy="14" r="14" fill="#2196f3" pointerEvents="visiblePainted" />
            <text x="14" y="14" textAnchor="middle" alignmentBaseline="middle" fontSize="12" fill="white" pointerEvents="none">↑</text>
          </g>

          {/* 아래(under) — 토글 */}
          <g data-is-icon="true" pointerEvents="all" onMouseDown={stopMouseDown}
             onClick={(e) => { e.stopPropagation(); onSetPlacementMode(item.id, 'under'); }}
             style={{ cursor: 'pointer' }} transform="translate(34, 0)">
            <circle cx="14" cy="14" r="14" fill="#673ab7" pointerEvents="visiblePainted" />
            <text x="14" y="14" textAnchor="middle" alignmentBaseline="middle" fontSize="12" fill="white" pointerEvents="none">↓</text>
          </g>

          {/* 삭제 */}
          <g data-is-icon="true" pointerEvents="all" onMouseDown={stopMouseDown}
             onClick={(e) => { e.stopPropagation(); onDeleteFurniture(item.id); }}
             style={{ cursor: 'pointer' }} transform="translate(68, 0)">
            <circle cx="14" cy="14" r="14" fill="#ff4d4f" pointerEvents="visiblePainted" />
            <path d="M 11 11 L 17 17 M 17 11 L 11 17" stroke="white" strokeWidth="2.5" strokeLinecap="round" pointerEvents="none" />
          </g>
        </g>

        {/* 선택된 아이템이 on_top이면 그림자 느낌을 위해 상단에 한 번 더 윤곽만 겹쳐도 OK */}
        {isTop && (
          <rect
            x={-displayWidth / 2}
            y={-displayHeight / 2}
            width={displayWidth}
            height={displayHeight}
            fill="none"
            stroke="rgba(33,150,243,0.35)"
            strokeWidth="4"
            pointerEvents="none"
          />
        )}
      </g>
    );
  };

  return (
    <svg
      ref={svgRef}
      width={width}
      height={height}
      onMouseDown={handleMouseDown}
      onMouseMove={handleMouseMove}
      onMouseUp={handleMouseUp}
      onDoubleClick={handleDoubleClick}
      onContextMenu={handleContextMenu}
      viewBox={`${viewBox.x} ${viewBox.y} ${viewBox.width} ${viewBox.height}`}
      xmlns="http://www.w3.org/2000/svg"
      xmlnsXlink="http://www.w3.org/1999/xlink"
      style={{ userSelect: 'none' }}
    >
      <defs>
        {shadowFilter}

        {selectedTileOption?.src && tileDataUrl && (
          <pattern id="tilePattern" patternUnits="userSpaceOnUse" width={selectedTileOption.patternWidth} height={selectedTileOption.patternHeight}>
            <image xlinkHref={tileDataUrl} x="0" y="0" width={selectedTileOption.patternWidth} height={selectedTileOption.patternHeight} />
          </pattern>
        )}
        <pattern id="smallGrid" width="10" height="10" patternUnits="userSpaceOnUse" patternTransform={`translate(${svgPan.x % 10}, ${svgPan.y % 10})`}>
          <path d="M 10 0 L 0 0 0 10" fill="none" stroke="#e0e0e0" strokeWidth="0.5" />
        </pattern>
        <pattern id="grid" width="100" height="100" patternUnits="userSpaceOnUse" patternTransform={`translate(${svgPan.x % 100}, ${svgPan.y % 100})`}>
          <rect width="100" height="100" fill="url(#smallGrid)" />
          <path d="M 100 0 L 0 0 0 100" fill="none" stroke="#d0d0d0" strokeWidth="1" />
        </pattern>
      </defs>

      {/* 배경 그리드 */}
      <rect x={viewBox.x - viewBox.width * 5} y={viewBox.y - viewBox.height * 5} width={viewBox.width * 11} height={viewBox.height * 11} fill="url(#grid)" />

      <g transform={`translate(${svgPan.x}, ${svgPan.y})`}>
        <RoomShapeRenderer
          points={points}
          selectedTileOption={selectedTileOption}
          centroid={centroid}
          area={area}
          sideLengths={sideLengths}
          draggingPointIndex={draggingPointIndex}
          hoveredPointIndex={hoveredPointIndex}
        />

        {/* 1) 모든 가구 "이미지" 먼저 렌더 */}
        {itemsForRender.map(renderFurnitureImage)}

        {/* 2) 고스트(프리뷰) — 완전 불투명 & 클릭 방해 안 하도록 pointerEvents="none" */}
        {ghostFurniture && (() => {
          const def = FURNITURE_PRESETS.find(d => d.id === ghostFurniture.furnitureId);
          if (!def) return null;
          const { displayWidth, displayHeight } = getFurnitureDimensions(def);
          const dataUrl = furnitureDataMap.get(ghostFurniture.furnitureId);

          return (
            <g transform={`translate(${ghostFurniture.x}, ${ghostFurniture.y}) rotate(${ghostFurniture.rotation || 0})`} pointerEvents="none">
              {dataUrl ? (
                <image
                  xlinkHref={dataUrl}
                  x={-displayWidth / 2}
                  y={-displayHeight / 2}
                  width={displayWidth}
                  height={displayHeight}
                  preserveAspectRatio="none"
                />
              ) : (
                <rect
                  x={-displayWidth / 2}
                  y={-displayHeight / 2}
                  width={displayWidth}
                  height={displayHeight}
                  fill="rgba(100,100,255,0.95)"
                  stroke="#666"
                />
              )}
            </g>
          );
        })()}

        {/* 3) 선택된 가구의 테두리/버튼을 "맨 마지막"에 오버레이로 렌더 (항상 보이게) */}
        {renderSelectedOverlay()}
      </g>
    </svg>
  );
}

export default RoomCanvas;


