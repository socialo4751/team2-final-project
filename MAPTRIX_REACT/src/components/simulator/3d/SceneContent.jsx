import React, { useMemo, useEffect } from 'react';
import * as THREE from 'three';
import { useGLTF } from "@react-three/drei";
import { FURNITURE_PRESETS } from '../../../utils/furnitureDefinitions.js';
import { calculateIntersectionPoint } from '../../../utils/geometry.js';

// --- 상수 정의 ---
const PIXEL_TO_METER_SCALE_3D = 0.01;
const WALL_HEIGHT_3D = 2.5;
const WALL_THICKNESS_PIXELS = 15;
const WALL_THICKNESS_3D = WALL_THICKNESS_PIXELS * PIXEL_TO_METER_SCALE_3D;
const Z_OFFSET_PIXELS = -6; // Z축으로 이동시킬 픽셀 값
const Z_OFFSET_3D = Z_OFFSET_PIXELS * PIXEL_TO_METER_SCALE_3D; // 미터 단위로 변환

// --- 메인 컴포넌트 ---
function SceneContent({ points, selectedTileOption, placedFurnitureItems, axesPosition, onRenderComplete }) {

    // --- 가구 모델 미리 로드 및 캐싱 ---
    const uniqueModelPaths = useMemo(() => {
        const paths = new Set();
        FURNITURE_PRESETS.forEach(def => def.model3DPath && paths.add(def.model3DPath));
        return Array.from(paths);
    }, []);

    const preloadedModels = useGLTF(uniqueModelPaths, true);
    const modelCache = useMemo(() => {
        const cache = new Map();
        uniqueModelPaths.forEach((path, index) => {
            cache.set(path, preloadedModels[index]);
        });
        return cache;
    }, [uniqueModelPaths, preloadedModels]);

    // --- 방 바닥 및 벽 지오메트리 생성 ---
    const { floorGeometry, wallGeometry } = useMemo(() => {
        if (!points || points.length < 3) return { floorGeometry: null, wallGeometry: null };

        const getWindingOrder = (polygonPoints) => {
            let area = 0;
            for (let i = 0; i < polygonPoints.length; i++) {
                const p1 = polygonPoints[i];
                const p2 = polygonPoints[(i + 1) % polygonPoints.length];
                area += (p1.x * p2.y - p2.x * p1.y);
            }
            return Math.sign(area);
        };

        const createFloorGeometry = (floorPoints) => {
            const insetAmount = WALL_THICKNESS_PIXELS / 2;
            const windingOrder = getWindingOrder(floorPoints);
            if (windingOrder === 0) return { floorGeometry: null, insetPoints: [] };
            const insetPoints = floorPoints.map((p_current, i) => {
                const p_prev = floorPoints[(i - 1 + floorPoints.length) % floorPoints.length];
                const p_next = floorPoints[(i + 1) % floorPoints.length];
                const v1_raw = { x: p_current.x - p_prev.x, y: p_current.y - p_prev.y };
                const n1_raw = { x: -v1_raw.y, y: v1_raw.x };
                const n1 = { x: n1_raw.x * windingOrder, y: n1_raw.y * windingOrder };
                const n1_len = Math.sqrt(n1.x * n1.x + n1.y * n1.y);
                if (n1_len === 0) return p_current;
                const n1_norm = { x: n1.x / n1_len, y: n1.y / n1_len };
                const p1_offset = { x: p_prev.x + n1_norm.x * insetAmount, y: p_prev.y + n1_norm.y * insetAmount };
                const p2_offset = { x: p_current.x + n1_norm.x * insetAmount, y: p_current.y + n1_norm.y * insetAmount };
                const v2_raw = { x: p_next.x - p_current.x, y: p_next.y - p_current.y };
                const n2_raw = { x: -v2_raw.y, y: v2_raw.x };
                const n2 = { x: n2_raw.x * windingOrder, y: n2_raw.y * windingOrder };
                const n2_len = Math.sqrt(n2.x * n2.x + n2.y * n2.y);
                if(n2_len === 0) return p_current;
                const n2_norm = { x: n2.x / n2_len, y: n2.y / n2_len };
                const p3_offset = { x: p_current.x + n2_norm.x * insetAmount, y: p_current.y + n2_norm.y * insetAmount };
                const p4_offset = { x: p_next.x + n2_norm.x * insetAmount, y: p_next.y + n2_norm.y * insetAmount };
                return calculateIntersectionPoint( p1_offset.x, p1_offset.y, p2_offset.x, p2_offset.y, p3_offset.x, p3_offset.y, p4_offset.x, p4_offset.y ) || p_current;
            });
            const shapePoints = insetPoints.map(p => new THREE.Vector2(p.x * PIXEL_TO_METER_SCALE_3D, -p.y * PIXEL_TO_METER_SCALE_3D));
            const floorShape = new THREE.Shape(shapePoints);
            const geometry = new THREE.ShapeGeometry(floorShape);
            geometry.rotateX(-Math.PI / 2);
            return { floorGeometry: geometry, insetPoints: shapePoints };
        };
        const createWallGeometry = (outerPoints, innerHolePoints) => {
            const wallShapePoints = outerPoints.map(p => new THREE.Vector2(p.x * PIXEL_TO_METER_SCALE_3D, -p.y * PIXEL_TO_METER_SCALE_3D));
            const wallShape = new THREE.Shape(wallShapePoints);
            const holeShape = new THREE.Path([...innerHolePoints].reverse());
            wallShape.holes.push(holeShape);
            const extrudeSettings = { depth: WALL_HEIGHT_3D, bevelEnabled: false };
            const geometry = new THREE.ExtrudeGeometry(wallShape, extrudeSettings);
            geometry.rotateX(-Math.PI / 2);
            return geometry;
        };

        const { floorGeometry, insetPoints } = createFloorGeometry(points);
        if (!floorGeometry) return { floorGeometry: null, wallGeometry: null };
        const wallGeometry = createWallGeometry(points, insetPoints);

        // 이 부분이 바닥과 벽 지오메트리를 Z축으로 이동시킵니다.
         floorGeometry.translate(0, 0, Z_OFFSET_3D-8);
         wallGeometry.translate(0, 0, Z_OFFSET_3D-8);

        return { floorGeometry, wallGeometry };
    }, [points]);

    // --- 재질 정의 (기존 코드 유지) ---
    const floorMaterial = useMemo(() => {
        if (selectedTileOption?.src) {
            const texture = new THREE.TextureLoader().load(selectedTileOption.src);
            texture.colorSpace = THREE.SRGBColorSpace;
            texture.wrapS = THREE.RepeatWrapping;
            texture.wrapT = THREE.RepeatWrapping;
            if (floorGeometry?.boundingBox) {
                const size = new THREE.Vector3();
                floorGeometry.boundingBox.getSize(size);
                const tileWidthM = selectedTileOption.patternWidth * PIXEL_TO_METER_SCALE_3D;
                const tileHeightM = selectedTileOption.patternHeight * PIXEL_TO_METER_SCALE_3D;
                if (tileWidthM > 0 && tileHeightM > 0) texture.repeat.set(size.x / tileWidthM, size.z / tileHeightM);
            }
            return new THREE.MeshStandardMaterial({ map: texture, side: THREE.DoubleSide });
        }
        return new THREE.MeshStandardMaterial({ color: '#f0e68c', side: THREE.DoubleSide });
    }, [selectedTileOption, floorGeometry]);

    const wallMaterial = new THREE.MeshStandardMaterial({ color: '#f5f5dc', side: THREE.DoubleSide });

    useEffect(() => {
        if (onRenderComplete) {
            onRenderComplete();
        }
    }, [placedFurnitureItems, onRenderComplete]); // 가구 목록이 바뀔 때마다 실행

    return (
        <group>
            {floorGeometry && <mesh geometry={floorGeometry} material={floorMaterial} receiveShadow />}
            {wallGeometry && <mesh geometry={wallGeometry} material={wallMaterial} castShadow receiveShadow />}
            {placedFurnitureItems.map(item => {
                const furnitureDef = FURNITURE_PRESETS.find(def => def.id === item.furnitureId);
                if (!furnitureDef || !furnitureDef.model3DPath) return null;
                const gltf = modelCache.get(furnitureDef.model3DPath);
                if (!gltf) return null;
                const box = new THREE.Box3().setFromObject(gltf.scene);
                const size = box.getSize(new THREE.Vector3());
                const scale = size.y > 0 ? furnitureDef.defaultHeight / size.y : 1;
                const positionOffsetY = -box.min.y * scale;
                const zOffset = -8;

                // ✅ 수정된 부분: 가구의 배치 모드에 따라 Y 좌표 계산
                let finalYPosition = positionOffsetY; // 기본값은 바닥에 배치

                if (item.placedOnFurnitureId) {
                    const parentFurniture = placedFurnitureItems.find(p => p.id === item.placedOnFurnitureId);
                    if (parentFurniture) {
                        const parentDef = FURNITURE_PRESETS.find(def => def.id === parentFurniture.furnitureId);
                        if (parentDef) {
                            if (item.placementMode === 'on_top') {
                                // '올리기' 모드: 부모 가구의 전체 높이 위에 배치
                                finalYPosition = parentDef.defaultHeight + positionOffsetY;
                            } else if (item.placementMode === 'under') {
                                // '내리기' 모드: 부모 가구의 바닥과 같은 높이에 배치
                                finalYPosition = positionOffsetY;
                            }
                        }
                    }
                }

                const position = new THREE.Vector3(
                    (item.x) * 0.01,
                    finalYPosition,
                    (item.y) * 0.01 + zOffset
                );

                return (
                    <primitive
                        key={item.id}
                        object={gltf.scene.clone()}
                        position={position}
                        rotation-y={-item.rotation * Math.PI / 180}
                        scale={scale}
                        castShadow
                        receiveShadow
                    />
                );
            })}
        </group>
    );
}

useGLTF.preload(FURNITURE_PRESETS.map(def => def.model3DPath).filter(Boolean));

export default SceneContent;