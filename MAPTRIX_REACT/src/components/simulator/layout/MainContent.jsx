import React, { useState, useEffect, useMemo, useCallback, Suspense, useRef } from 'react';
import RoomEditor2D from '../2d/RoomEditor2D';
import RoomViewer3D from '../3d/RoomViewer3D';
import { TopDesignLoader } from '../ui/TopDesignLoader.jsx';
import domtoimage from 'dom-to-image-more';
import api from '../../../api/axios';

const PIXEL_TO_METER_SCALE = 0.01;
const ZOOM_FACTOR = 1.2;
const M2_TO_PYEONG = 0.3025;

export function MainContent(props) {
  const {
    view3D,
    loadDesignById,
    onReturnToMain,
    points,
    setViewBox,
    handleReset,
    selectedTileOption,
    openings,
    placedFurnitureItems,
    placedWallItems,
    currentShapeType,
    toolMode,
    drawingName,
    svgPan,
    setSvgPan,
    // ✅ 아래 setter 들은 상위에서 내려오는 경우에만 사용(있으면 적용)
    setPoints,
    setOpenings,
    setPlacedFurnitureItems,
    setPlacedWallItems,
    setCurrentShapeType,
    setToolMode,
  } = props;

  const [captureRequest, setCaptureRequest] = useState(null);
  const [isSceneReadyForCapture, setSceneReadyForCapture] = useState(false);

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
  const pyeong = calculatedArea * M2_TO_PYEONG;

  const handleZoomIn = useCallback(() => setViewBox(prev => ({ ...prev, width: prev.width / ZOOM_FACTOR, height: prev.height / ZOOM_FACTOR, x: prev.x + (prev.width - prev.width / ZOOM_FACTOR) / 2, y: prev.y + (prev.height - prev.height / ZOOM_FACTOR) / 2 })), [setViewBox]);
  const handleZoomOut = useCallback(() => setViewBox(prev => ({ ...prev, width: prev.width * ZOOM_FACTOR, height: prev.height * ZOOM_FACTOR, x: prev.x - (prev.width * ZOOM_FACTOR - prev.width) / 2, y: prev.y - (prev.height * ZOOM_FACTOR - prev.height) / 2 })), [setViewBox]);

  const captureAreaRef = useRef(null);
  const webglCanvasRef = useRef(null);

  // ✅ JSON 불러오기용 input ref
  const jsonInputRef = useRef(null);

  const dataURLtoBlob = (dataURL) => {
    const [header, data] = dataURL.split(',');
    const mime = header.match(/:(.*?);/)[1];
    const binary = atob(data);
    const array = new Uint8Array(binary.length);
    for (let i = 0; i < binary.length; i++) array[i] = binary.charCodeAt(i);
    return new Blob([array], { type: mime });
  };

  const tryCaptureWebGLCanvas = () => {
    if (!webglCanvasRef.current) return null;
    try {
      const dataURL = webglCanvasRef.current.toDataURL('image/png');
      return dataURLtoBlob(dataURL);
    } catch (err) {
      console.error('⚠️ WebGL 캡처 실패:', err);
      return null;
    }
  };

  const capture2D = async () => {
    if (!captureAreaRef.current) return null;
    return await domtoimage.toBlob(captureAreaRef.current);
  };

  const handleScreenshotOnly = () => {
    const defaultFileName = drawingName || '도면';
    const fileName = prompt("저장할 파일 이름을 입력하세요:", defaultFileName);
    if (!fileName) return;
    setCaptureRequest({ type: 'screenshot', fileName: fileName });
  };

  const handleSaveJsonAndScreenshot = () => {
    const defaultFileName = drawingName || '새로운 도면';
    const newDesignName = prompt("라이브러리에 저장할 도면의 이름을 입력하세요:", defaultFileName);
    if (!newDesignName) return;
    setCaptureRequest({ type: 'save', designName: newDesignName });
  };

  /*
  const handleSaveDrawingData = useCallback(() => {
    const defaultFileName = drawingName || '새로운 도면';
    const filename = prompt("저장할 JSON 파일 이름을 입력하세요:", defaultFileName);
    if (!filename) return;

    const drawingData = {
      points,
      selectedTileOption,
      openings,
      placedFurnitureItems,
      placedWallItems,
      currentShapeType,
      toolMode,
    };
    saveDrawingData(drawingData, `${filename}.json`);
    alert(`'${filename}.json' 파일로 도면 데이터가 저장되었습니다!`);
  }, [points, selectedTileOption, openings, placedFurnitureItems, placedWallItems, currentShapeType, toolMode, drawingName]);

  // ✅ JSON 불러오기: 파일 선택 열기
  const handlePickJson = useCallback(() => {
    if (jsonInputRef.current) jsonInputRef.current.click();
  }, []);
  */

  // ✅ JSON 파일 처리
  const handleLoadJsonFile = useCallback((e) => {
    const file = e.target.files && e.target.files[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = () => {
      try {
        const parsed = JSON.parse(reader.result || '{}');

        // 허용 필드만 안전하게 적용
        const {
          points: p = [],
          openings: o = [],
          placedFurnitureItems: items = [],
          placedWallItems: wallItems = [],
          selectedTileOption: tileOpt = null,
          currentShapeType: shape = null,
          toolMode: mode = 'move',
        } = parsed || {};

        // 존재하는 setter에만 적용 (안 내려왔으면 무시)
        if (typeof setPoints === 'function') setPoints(Array.isArray(p) ? p : []);
        if (typeof setOpenings === 'function') setOpenings(Array.isArray(o) ? o : []);
        if (typeof setPlacedFurnitureItems === 'function') setPlacedFurnitureItems(Array.isArray(items) ? items : []);
        if (typeof setPlacedWallItems === 'function') setPlacedWallItems(Array.isArray(wallItems) ? wallItems : []);
        if (typeof setCurrentShapeType === 'function') setCurrentShapeType(shape || null);
        if (typeof setToolMode === 'function') setToolMode(mode || 'move');

        // 뷰박스/팬 초기화(대충 원점으로)
        if (typeof setViewBox === 'function') setViewBox({ x: 0, y: 0, width: 1200, height: 800 });
        if (typeof setSvgPan === 'function') setSvgPan({ x: 0, y: 0 });

        alert(`'${file.name}' 에서 도면 데이터를 불러왔습니다!`);
      } catch (err) {
        console.error(err);
        alert('JSON 파싱 중 오류가 발생했습니다. 파일 형식을 확인해주세요.');
      } finally {
        // 같은 파일 다시 선택 가능하도록 초기화
        e.target.value = '';
      }
    };
    reader.readAsText(file, 'utf-8');
  }, [setPoints, setOpenings, setPlacedFurnitureItems, setPlacedWallItems, setCurrentShapeType, setToolMode, setViewBox, setSvgPan]);

  useEffect(() => {
    if (!captureRequest || !isSceneReadyForCapture) return;

    (async () => {
      try {
        let screenshotBlob = null;
        console.log("캡처를 시작합니다. 현재 뷰:", view3D ? "3D" : "2D");

        if (view3D) {
          screenshotBlob = tryCaptureWebGLCanvas();
        } else {
          screenshotBlob = await capture2D();
        }

        if (!screenshotBlob) {
          alert('스크린샷 생성에 실패했어요.');
          return;
        }

        if (captureRequest.type === 'screenshot') {
          const screenshotUrl = URL.createObjectURL(screenshotBlob);
          const link = document.createElement('a');
          link.href = screenshotUrl;
          link.download = `${captureRequest.fileName}.png`;
          document.body.appendChild(link);
          link.click();
          document.body.removeChild(link);
          URL.revokeObjectURL(screenshotUrl);
          alert('화면 캡처 이미지가 다운로드되었습니다!');
        } else if (captureRequest.type === 'save') {
          const drawingData = {
            designName: captureRequest.designName,
            designData: JSON.stringify({
              points, selectedTileOption, openings, placedFurnitureItems, placedWallItems, currentShapeType, toolMode
            }),
            areaSqm: calculatedArea,
          };

          const form = new FormData();
          form.append('design', new Blob([JSON.stringify(drawingData)], { type: 'application/json' }));
          form.append('thumbnail', screenshotBlob, `${captureRequest.designName}.png`);

          const res = await api.post('/start-up/design/api/designs', form, {
            headers: { 'Content-Type': 'multipart/form-data' }
          });

          // axios는 fetch와 다르게 res.ok가 없음: status 확인
          if (res.status < 200 || res.status >= 300) {
            throw new Error(`서버 오류: ${res.status} ${res.statusText}`);
          }

          alert(`'${captureRequest.designName}'\n도면이 라이브러리에 성공적으로 저장되었습니다.`);
        }
      } catch (e) {
        console.error(e);
        alert('작업 중 오류가 발생했어요. 콘솔을 확인해주세요.');
      } finally {
        setCaptureRequest(null);
        setSceneReadyForCapture(false);
      }
    })();
  }, [captureRequest, isSceneReadyForCapture, calculatedArea, view3D, points, selectedTileOption, openings, placedFurnitureItems, placedWallItems, currentShapeType, toolMode]);

  useEffect(() => {
    setSceneReadyForCapture(false);
  }, [points, selectedTileOption, placedFurnitureItems, openings, placedWallItems]);

  // 2D로 돌아올 때 리셋
  useEffect(() => {
    if (!view3D) {
      setViewBox({ x: 0, y: 0, width: 1200, height: 800 });
      setSvgPan({ x: 0, y: 0 });
    }
  }, [view3D, setViewBox, setSvgPan]);

  const buttonStyle = {
    padding: '15px 18px', borderWidth: '1px', borderStyle: 'solid', borderColor: '#ddd',
    borderRadius: '5px', cursor: 'pointer', fontSize: '16px', fontWeight: 500,
    backgroundColor: '#fff', color: '#333', outline: 'none',
  };
  const zoomButtonStyle = { ...buttonStyle, width: 55, height: 55, padding: 0, fontSize: '24px', fontWeight: 'bold' };
  const infoBadgeStyle = { ...buttonStyle, cursor: 'default' };
  const valueStyle = { color: '#007bff', fontWeight: 'bold', marginLeft: 4 };

  return (
    <div style={{ flexGrow: 1, width: '100%', position: 'relative' }}>
      <div
        ref={captureAreaRef}
        style={{ position: 'absolute', top: 0, left: 0, width: '100%', height: '100%', zIndex: 1 }}
      >
        {view3D ? (
          <Suspense fallback={<div>3D 모델 로딩 중...</div>}>
            <RoomViewer3D
              {...props}
              onCanvasReady={(canvas) => (webglCanvasRef.current = canvas)}
              onRenderComplete={() => { setSceneReadyForCapture(true); }}
            />
          </Suspense>
        ) : (
          <RoomEditor2D
            {...props}
            onRenderComplete={() => { setSceneReadyForCapture(true); }}
          />
        )}
      </div>

      <div style={{ position: 'absolute', top: 0, left: 0, right: 0, zIndex: 10 }}>
        <TopDesignLoader
          onSelectDesign={loadDesignById}
          onSave={handleSaveJsonAndScreenshot}
          onReturnToMain={onReturnToMain}
        />
      </div>

      <div style={{ position: 'absolute', bottom: 20, left: 20, zIndex: 20 }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
          <button onClick={handleReset} style={{ ...buttonStyle, backgroundColor: '#dc3545', color: 'white', border: 'none' }}>
            초기화
          </button>

          <div style={infoBadgeStyle}>
            <span>넓이:<strong style={valueStyle}>{calculatedArea.toFixed(2)} m²</strong></span>
            <span style={{ marginLeft: 10 }}>평수:<strong style={valueStyle}>{pyeong.toFixed(2)} 평</strong></span>
          </div>

          <div style={{ display: 'flex', gap: 5 }}>
            <button onClick={handleZoomIn} style={zoomButtonStyle}>+</button>
            <button onClick={handleZoomOut} style={zoomButtonStyle}>−</button>
          </div>

          <div style={{ display: 'flex', gap: 5 }}>
            <button
              onClick={handleScreenshotOnly}
              title="현재 화면을 PNG 이미지로 저장합니다."
              style={{ ...buttonStyle, padding: '10px 12px', backgroundColor: '#3498db', color: 'white', borderColor: '#3498db' }}
            >
              도면 캡처하기
            </button>

            {/*
            <button
              onClick={handleSaveDrawingData}
              title="현재 도면 데이터를 JSON 파일로 저장합니다."
              style={{ ...buttonStyle, padding: '10px 12px', backgroundColor: '#6c757d', color: 'white', borderColor: '#6c757d' }}
            >
              JSON 파일로 저장
            </button>

            <button
              onClick={handlePickJson}
              title="저장한 JSON 파일을 불러와서 도면을 복원합니다."
              style={{ ...buttonStyle, padding: '10px 12px', backgroundColor: '#f0ad4e', color: 'white', borderColor: '#f0ad4e' }}
            >
              JSON 불러오기
            </button>
            */}

            <input
              ref={jsonInputRef}
              type="file"
              accept="application/json,.json"
              onChange={handleLoadJsonFile}
              style={{ display: 'none' }}
            />
          </div>
        </div>
      </div>
    </div>
  );
}

export default MainContent;

