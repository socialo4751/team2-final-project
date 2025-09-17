// src/components/RoomViewer3D.jsx
import React, { Suspense, useMemo, useRef, useEffect, useState } from 'react';
import { Canvas, useFrame, useThree } from '@react-three/fiber';
import { OrbitControls, Grid, KeyboardControls, useKeyboardControls } from '@react-three/drei';
import SceneContent from './SceneContent.jsx';
import * as THREE from 'three';

/** ===============================
 *  수평 이동 전용 KeyboardMover
 *  - 마우스: 시점 회전(OrbitControls)
 *  - WASD: 카메라 시선의 "수평 성분" 기준으로만 이동
 *  - 고도(Y)는 절대 변하지 않음
 *  =============================== */
function KeyboardMover() {
  const { camera, controls } = useThree();
  const [, get] = useKeyboardControls();

  const speed = 0.2;

  useFrame(() => {
    const { forward, backward, left, right } = get();

    const viewDir = new THREE.Vector3();
    camera.getWorldDirection(viewDir);
    viewDir.y = 0;
    if (viewDir.lengthSq() > 0) viewDir.normalize();
    else viewDir.set(0, 0, -1);

    // ✅ 오른쪽 벡터 = viewDir × up
    const rightVec = new THREE.Vector3().crossVectors(viewDir, new THREE.Vector3(0, 1, 0)).normalize();

    const delta = new THREE.Vector3();
    if (forward)  delta.add(viewDir.clone().multiplyScalar(speed));
    if (backward) delta.add(viewDir.clone().multiplyScalar(-speed));
    if (left)     delta.add(rightVec.clone().multiplyScalar(-speed)); // A = 왼쪽
    if (right)    delta.add(rightVec.clone().multiplyScalar(speed));  // D = 오른쪽

    if (delta.lengthSq() > 0) {
      camera.position.add(delta);
      if (controls) {
        controls.target.add(delta);
        controls.update();
      }
    }
  });

  return null;
}

function SetInitialTarget({ target }) {
  const { controls } = useThree();
  const initializedRef = useRef(false);

  useEffect(() => {
    if (!initializedRef.current && controls) {
      controls.target.set(target[0], target[1], target[2]);
      controls.update();
      initializedRef.current = true;
    }
  }, [controls, target]);

  return null;
}

function RoomViewer3D({
  points,
  selectedTileOption,
  openings,
  placedFurnitureItems,
  placedWallItems, // ✅ 유지
  roomCenter,
  onCanvasReady,
  onRenderComplete,
}) {
  // 시작 시점/시야는 기존 그대로
  const cameraPosition = useMemo(() => [20, 25, 20], [roomCenter]);
  const cameraTarget = useMemo(() => {
    const x = roomCenter.x * 0.01;
    const z = -roomCenter.y * 0.01;
    return [x, 0, z];
  }, [roomCenter]);

  const lightPosition = useMemo(() => {
    const x = cameraTarget[0];
    const z = cameraTarget[2];
    return [x + 5, 10, z + 5];
  }, [cameraTarget]);

  return (
    <Canvas
      camera={{ position: cameraPosition, fov: 20 }}
      style={{ width: '100%', height: '100%', backgroundColor: '#f0f0f0' }}
      onCreated={({ gl }) => {
        if (onCanvasReady) onCanvasReady(gl.domElement);
      }}
    >
      {/* ✨ 마우스 회전은 OrbitControls에 맡김 (감도 약간 안정화) */}
      <OrbitControls
        makeDefault
        enableDamping
        dampingFactor={0.12}
        rotateSpeed={0.3}   // 🔽 마우스 감도 낮춤
        zoomSpeed={2.0}     // 🔼 스크롤 줌 빨라짐
        panSpeed={0.6}
        maxPolarAngle={Math.PI * 0.499}
      />
      <SetInitialTarget target={cameraTarget} />

      <ambientLight intensity={2} />
      <directionalLight position={lightPosition} castShadow />

      <Grid
        position={[0, -0.01, 0]}
        infiniteGrid
        cellSize={0.1}
        sectionSize={1}
        sectionColor="#808080"
        cellColor="#cccccc"
        fadeDistance={50}
      />

      <Suspense fallback={null}>
        <KeyboardControls
          map={[
            { name: 'forward',  keys: ['ArrowUp', 'KeyW'] },
            { name: 'backward', keys: ['ArrowDown', 'KeyS'] },
            { name: 'left',     keys: ['ArrowLeft', 'KeyA'] },
            { name: 'right',    keys: ['ArrowRight', 'KeyD'] },
          ]}
        >
          <KeyboardMover />
          <SceneContent
            points={points}
            selectedTileOption={selectedTileOption}
            openings={openings}
            placedFurnitureItems={placedFurnitureItems}
            placedWallItems={placedWallItems}
            axesPosition={cameraTarget}
            onRenderComplete={onRenderComplete}
          />
        </KeyboardControls>
      </Suspense>
    </Canvas>
  );
}

export default RoomViewer3D;


