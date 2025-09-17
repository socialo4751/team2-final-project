import { useState, useCallback, useMemo, useEffect } from 'react';
import { useSearchParams } from 'react-router-dom';
import { SHAPE_PRESETS, TILE_OPTIONS } from '../utils/spaceDefinitions.js';
import api from '../api/axios';

export function useRoom() {
    const [points, setPoints] = useState(SHAPE_PRESETS.rectangle.points || []);
    const [currentShapeType, setCurrentShapeType] = useState('rectangle');
    const [selectedTileOption, setSelectedTileOption] = useState(TILE_OPTIONS[0]);
    const [view3D, setView3D] = useState(false);
    const [toolMode, setToolMode] = useState('move');
    const [placedFurnitureItems, setPlacedFurnitureItems] = useState([]);
    const [placedWallItems, setPlacedWallItems] = useState([]);
    const [selectedFurnitureId, setSelectedFurnitureId] = useState(null);
    const [selectedPlacedFurnitureId, setSelectedPlacedFurnitureId] = useState(null);
    const [activeTopLevelAccordion, setActiveTopLevelAccordion] = useState('공간 생성');
    const [activeSpaceCreationAccordion, setActiveSpaceCreationAccordion] = useState('평면도 선택');
    const [activeFurnitureCategoryAccordion, setActiveFurnitureCategoryAccordion] = useState(null);
    const [isSaveModalOpen, setIsSaveModalOpen] = useState(false);
    const [drawingName, setDrawingName] = useState('');
    const [isLoadModalOpen, setIsLoadModalOpen] = useState(false);
    const [svgPan, setSvgPan] = useState({ x: 0, y: 0 });
    const [viewBox, setViewBox] = useState({ x: 0, y: 0, width: 1200, height: 800 });

    const loadDesignById = useCallback((designId) => {
        api.get(`/start-up/design/${designId}`)
            .then((response) => {
                const design = response.data;
                if (design && design.designData) {
                    let parsedData = typeof design.designData === 'string'
                      ? JSON.parse(design.designData)
                      : design.designData;
                    setPoints(parsedData.points || []);
                    setPlacedFurnitureItems(parsedData.placedFurnitureItems || []);
                    setPlacedWallItems(parsedData.placedWallItems || []);
                    setSelectedTileOption(parsedData.selectedTileOption || TILE_OPTIONS[0]);
                    setCurrentShapeType(parsedData.currentShapeType || 'rectangle');
                    setToolMode(parsedData.toolMode || 'move');
                    setDrawingName(design.designName || '');
                    setSvgPan({ x: 0, y: 0 });
                    setViewBox({ x: 0, y: 0, width: 1200, height: 800 });
                }
            })
            .catch(error => { console.error("디자인 로딩 실패:", error); alert("디자인을 불러오는 데 실패했습니다."); });
    }, []);

    const [searchParams] = useSearchParams();
    useEffect(() => {
        const designId = searchParams.get('designId');
        if (designId) loadDesignById(designId);
    }, [loadDesignById]);

    const handleSelectSpaceItem = useCallback((itemId, dataType) => {
        if (dataType === 'shape') {
            setCurrentShapeType(itemId);

            if (itemId === 'fixed-wall-1') {
                setToolMode('add-wall');
                setSelectedFurnitureId(null);
            } else {
                const originalPoints = SHAPE_PRESETS[itemId]?.points || [];
                if (originalPoints.length > 0) {
                    const canvasWidth = 1200, canvasHeight = 800;
                    const sumX = originalPoints.reduce((acc, p) => acc + p.x, 0);
                    const sumY = originalPoints.reduce((acc, p) => acc + p.y, 0);
                    const shapeCenterX = sumX / originalPoints.length;
                    const shapeCenterY = sumY / originalPoints.length;
                    const offsetX = (canvasWidth / 2) - shapeCenterX;
                    const offsetY = (canvasHeight / 2) - shapeCenterY - 100;
                    const centeredPoints = originalPoints.map(p => ({ x: p.x + offsetX, y: p.y + offsetY }));
                    setPoints(centeredPoints);
                } else { setPoints([]); }
                setView3D(false);
                setPlacedFurnitureItems([]);
                setPlacedWallItems([]);
                setToolMode('move');
                setSelectedFurnitureId(null);
            }
        } else if (dataType === 'tile') {
            const selectedOption = TILE_OPTIONS.find(option => option.id === itemId);
            setSelectedTileOption(selectedOption || TILE_OPTIONS[0]);
        }
    }, []);

    const handleToggleView = useCallback(() => { setView3D(prev => !prev); }, []);
    const handleSelectFurnitureItem = useCallback((furnitureId) => {
        setSelectedFurnitureId(furnitureId);
        setToolMode('add-furniture');
    }, []);
    const handleOpenSaveModal = useCallback(() => { setIsSaveModalOpen(true); }, []);
    const handleCloseSaveModal = useCallback(() => { setIsSaveModalOpen(false); setDrawingName(''); }, []);

    const handleReset = useCallback(() => {
        const defaultShape = SHAPE_PRESETS['rectangle'];
        const originalPoints = defaultShape.points || [];
        const canvasWidth = 1200, canvasHeight = 800;
        const sumX = originalPoints.reduce((acc, p) => acc + p.x, 0);
        const sumY = originalPoints.reduce((acc, p) => acc + p.y, 0);
        const shapeCenterX = sumX / originalPoints.length;
        const shapeCenterY = sumY / originalPoints.length;
        const offsetX = (canvasWidth / 2) - shapeCenterX;
        const offsetY = (canvasHeight / 2) - shapeCenterY - 100;
        const centeredPoints = originalPoints.map(p => ({ x: p.x + offsetX, y: p.y + offsetY }));

        setPoints(centeredPoints);
        setPlacedFurnitureItems([]);
        setPlacedWallItems([]);
        setCurrentShapeType('rectangle');
        setSelectedTileOption(TILE_OPTIONS[0]);
        setView3D(false);
        setToolMode('move');
        setSelectedFurnitureId(null);
        setSelectedPlacedFurnitureId(null);
    }, []);

    const handleSaveDrawingToDB = useCallback(async () => {
        if (!drawingName.trim()) { alert('도면 이름을 입력해주세요.'); return; }
        const drawingData = { points, selectedTileOption, placedFurnitureItems, placedWallItems, currentShapeType, toolMode };
        const requestBody = { designName: drawingName, designData: JSON.stringify(drawingData) };
        try {
            const response = await api.post('/start-up/design/save', requestBody);
            if (response.data.success) {
                alert(`'${drawingName}' 도면이 성공적으로 저장되었습니다.`);
                handleCloseSaveModal();
            } else { alert(response.data.message || '도면 저장에 실패했습니다.'); }
        } catch (error) {
            console.error('도면 저장 중 오류 발생:', error);
            alert(error.response?.data?.message || '도면 저장 중 오류가 발생했습니다.');
        }
    }, [drawingName, points, selectedTileOption, placedFurnitureItems, placedWallItems, currentShapeType, toolMode, handleCloseSaveModal]);

    const roomCenter = useMemo(() => {
        if (!points || points.length === 0) return { x: 0, y: 0 };
        const sumX = points.reduce((acc, p) => acc + p.x, 0);
        const sumY = points.reduce((acc, p) => acc + p.y, 0);
        return { x: sumX / points.length, y: sumY / points.length };
    }, [points]);

    return {
        points, setPoints, currentShapeType, selectedTileOption, setSelectedTileOption,
        view3D, toolMode, setToolMode, placedFurnitureItems, setPlacedFurnitureItems,
        placedWallItems, setPlacedWallItems,
        selectedFurnitureId, setSelectedFurnitureId, selectedPlacedFurnitureId, setSelectedPlacedFurnitureId,
        activeTopLevelAccordion, setActiveTopLevelAccordion, activeSpaceCreationAccordion, setActiveSpaceCreationAccordion,
        activeFurnitureCategoryAccordion, setActiveFurnitureCategoryAccordion, handleSelectSpaceItem, handleToggleView,
        handleSelectFurnitureItem, roomCenter, isSaveModalOpen, handleOpenSaveModal, handleCloseSaveModal,
        drawingName, setDrawingName, handleSaveDrawingToDB, isLoadModalOpen, setIsLoadModalOpen,
        loadDesignById, svgPan, setSvgPan, viewBox, setViewBox, handleReset
    };
}