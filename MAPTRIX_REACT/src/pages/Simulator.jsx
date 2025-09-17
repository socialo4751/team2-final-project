// src/pages/Simulator.jsx
import React from 'react';
import { useRoom } from '../hooks/useRoom';
import { Sidebar } from '../components/simulator/layout/Sidebar';
import { MainContent } from '../components/simulator/layout/MainContent';
import { Modal } from '../components/simulator/ui/Modal';
import { DesignList } from '../components/simulator/ui/DesignList';
import { saveDrawingData } from '../utils/drawingUtils.js';

function Simulator() {
  const roomProps = useRoom();
  const { isLoadModalOpen, setIsLoadModalOpen, loadDesignById } = roomProps;

  const handleDesignSelect = (designId) => {
    loadDesignById(designId);
    setIsLoadModalOpen(false);
  };

  const handleSaveToFile = () => {
    const currentDrawingData = {
      points: roomProps.points,
      selectedTileOption: roomProps.selectedTileOption,
      openings: roomProps.openings,
      placedFurnitureItems: roomProps.placedFurnitureItems,
      currentShapeType: roomProps.currentShapeType,
      toolMode: roomProps.toolMode,
    };
    saveDrawingData(currentDrawingData, 'drawing_temp.json');
    console.log('임시 파일 저장 완료.');
  };

  const handleCloseSimulator = () => {
      // || 연산자 뒤에는 개발 환경에서 사용할 기본 주소를 넣을 수 있습니다.
      const baseUrl = import.meta.env.VITE_API_URL || 'http://localhost:80';
      window.location.href = `${baseUrl}/start-up/show`;
  };

  const sidebarProps = { ...roomProps };
  const mainContentProps = {
    ...roomProps,
    loadDesignById,
    onReturnToMain: handleCloseSimulator,
    handleSaveToFile,
  };

  return (
    <>

      {/* 레이아웃 루트: 바깥 스크롤 막고 내부(사이드바)만 스크롤 */}
      <div
        style={{
          height: '100vh',
          overflow: 'hidden',
          display: 'flex',
        }}
      >
        <Sidebar {...sidebarProps} />
        <MainContent {...mainContentProps} />

        {isLoadModalOpen && (
          <Modal onClose={() => setIsLoadModalOpen(false)}>
            <DesignList
              onSelectDesign={handleDesignSelect}
              onClose={() => setIsLoadModalOpen(false)}
            />
          </Modal>
        )}
      </div>
    </>
  );
}

export default Simulator;
