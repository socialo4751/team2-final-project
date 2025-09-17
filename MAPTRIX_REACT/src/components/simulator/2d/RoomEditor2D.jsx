import React, { useMemo, useRef, useEffect, useState } from 'react';
import { useRoomEditorInteractions } from '../../../hooks/useRoomEditorInteractions.js';
import RoomCanvas from './RoomCanvas.jsx';
import ContextMenu from '../ui/ContextMenu.jsx';

const PIXEL_TO_METER_SCALE = 0.01;

function RoomEditor2D({
  points, setPoints, selectedTileOption, toolMode, setToolMode,
  placedFurnitureItems, setPlacedFurnitureItems, placedWallItems, setPlacedWallItems,
  selectedFurnitureId, svgPan, setSvgPan, viewBox, setViewBox,
  selectedPlacedFurnitureId, setSelectedPlacedFurnitureId, onRenderComplete,
}) {
  const svgRef = useRef(null);
  const [assetsReady, setAssetsReady] = useState(false);

  const {
    draggingPointIndex, hoveredPointIndex, ghostFurniture, ghostWall, contextMenuState,
    setContextMenuState, handleMouseDown, handleDoubleClick, handleContextMenu,
    handleDeleteFurniture, handleRotateFurniture, handleMouseMove, handleMouseUp,
    onStartPlacementMode, handleChangeZIndex, handleSetPlacementMode,
  } = useRoomEditorInteractions(
    points, setPoints, toolMode, setToolMode,
    placedFurnitureItems, setPlacedFurnitureItems, placedWallItems, setPlacedWallItems,
    selectedFurnitureId, svgRef, svgPan, setSvgPan, viewBox, selectedTileOption,
    selectedPlacedFurnitureId, setSelectedPlacedFurnitureId
  );

  const calculatedCentroid = useMemo(() => {
    if (!points || points.length === 0) return { x: 0, y: 0 };
    let centerX = 0, centerY = 0;
    points.forEach((p) => { centerX += p.x; centerY += p.y; });
    return { x: centerX / points.length, y: centerY / points.length };
  }, [points]);

  const calculatedArea = useMemo(() => {
    if (!points || points.length < 3) return 0;
    let area = 0;
    for (let i = 0; i < points.length; i++) {
      const p1 = points[i];
      const p2 = points[(i + 1) % points.length];
      area += p1.x * p2.y - p2.x * p1.y;
    }
    return Math.abs(area / 2) * PIXEL_TO_METER_SCALE * PIXEL_TO_METER_SCALE;
  }, [points]);

  const calculatedSideLengths = useMemo(() => {
    if (!points || points.length < 2) return [];
    return points.map((p1, i) => {
      const p2 = points[(i + 1) % points.length];
      const dx = p2.x - p1.x;
      const dy = p2.y - p1.y;
      return (Math.sqrt(dx * dx + dy * dy) * PIXEL_TO_METER_SCALE).toFixed(2);
    });
  }, [points]);

  useEffect(() => { setAssetsReady(false); }, [placedFurnitureItems, placedWallItems, selectedTileOption, points]);

  useEffect(() => { if (assetsReady && onRenderComplete) onRenderComplete(); }, [assetsReady, onRenderComplete]);

  // 3D -> 2D 전환 후 SVG 커서/이벤트 깔끔히 초기화
  useEffect(() => {
    if (svgRef.current) {
      svgRef.current.style.cursor = 'grab';
      svgRef.current.style.pointerEvents = 'auto';
    }
  }, [svgRef]);

  return (
    <div
      style={{
        width: '100%', height: '100%', border: '1px solid #ddd', position: 'relative', overflow: 'hidden',
        backgroundColor: '#f5f5f5',
      }}
    >
      <RoomCanvas
        svgRef={svgRef} width="100%" height="100%" viewBox={viewBox} svgPan={svgPan}
        points={points} selectedTileOption={selectedTileOption} centroid={calculatedCentroid}
        area={calculatedArea} sideLengths={calculatedSideLengths}
        draggingPointIndex={draggingPointIndex} hoveredPointIndex={hoveredPointIndex}
        placedFurnitureItems={placedFurnitureItems} placedWallItems={placedWallItems}
        ghostFurniture={ghostFurniture} ghostWall={ghostWall} toolMode={toolMode}
        handleMouseDown={handleMouseDown} handleMouseMove={handleMouseMove} handleMouseUp={handleMouseUp}
        handleDoubleClick={handleDoubleClick} handleContextMenu={handleContextMenu}
        selectedPlacedFurnitureId={selectedPlacedFurnitureId}
        onDeleteFurniture={handleDeleteFurniture} onRotateFurniture={handleRotateFurniture}
        onStartPlacementMode={onStartPlacementMode}
        onAssetsReady={() => setAssetsReady(true)}
        // ✅ 배치 모드 토글 핸들러 전달
        onSetPlacementMode={handleSetPlacementMode}
      />

      {contextMenuState.visible && (
        <ContextMenu
          x={contextMenuState.x} y={contextMenuState.y} itemType={contextMenuState.itemType}
          onDelete={() => {}} onRotate={null}
          onClose={() => setContextMenuState({ visible: false, x: 0, y: 0, itemType: null, itemIndex: null })}
        />
      )}
    </div>
  );
}

export default RoomEditor2D;
