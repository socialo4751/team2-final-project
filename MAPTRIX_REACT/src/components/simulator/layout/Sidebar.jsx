// Sidebar.jsx

import React from 'react';
import AccordionItem from '../ui/AccordionItem.jsx';
import SpaceSelector from '../selectors/SpaceSelector.jsx';
import FurnitureSelector from '../selectors/FurnitureSelector.jsx';
import {Modal} from '../ui/Modal.jsx';
import "pretendard/dist/web/static/pretendard.css";

export function Sidebar({
                            activeTopLevelAccordion,
                            setActiveTopLevelAccordion,
                            activeSpaceCreationAccordion,
                            setActiveSpaceCreationAccordion,
                            handleSelectSpaceItem,
                            currentShapeType,
                            selectedTileOption,
                            activeFurnitureCategoryAccordion,
                            setActiveFurnitureCategoryAccordion,
                            handleSelectFurnitureItem,
                            selectedFurnitureId,
                            isSaveModalOpen,
                            handleCloseSaveModal,
                            drawingName,
                            setDrawingName,
                            handleSaveDrawingToDB,
                            view3D,
                            handleToggleView
                        }) {

    return (
        <div
            className="no-scrollbar"
            style={{
                width: 320,
                minWidth: 320,
                maxWidth: 320,
                height: '100vh',
                overflowY: 'auto',
                overflowX: 'hidden',
                boxSizing: 'border-box',
                // ✨ 수정된 부분: padding의 마지막 값(왼쪽 여백)을 0 -> 20px로 변경
                padding: '20px',
                borderRight: '1px solid #eee',
                backgroundColor: '#f9f9f9',
            }}>

        {/* 헤더: 로고 + 제목 */}
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            gap: '10px',
            marginBottom: '20px',
            backgroundColor: '#003865',
            padding: '20px 0px',
            borderRadius: '8px',
            fontFamily: `'Pretendard Variable', Pretendard, -apple-system, BlinkMacSystemFont, system-ui, 'Noto Sans KR', 'Malgun Gothic', sans-serif`
          }}
        >
          <img
            src="/images/logofix.png"
            alt="홈"
            style={{ width: 35, height: 35, display: 'block' }}
          />
          <h2 style={{ fontSize: '25px', margin: 0, color: 'white', textAlign: 'center' }}>도면 시뮬레이터</h2>
        </div>

        {/* 2D / 3D 토글 버튼 */}
        <div style={{ display: 'flex', width: '100%', marginBottom: '20px', gap: 0 }}>
          <button
            onClick={handleToggleView}
            disabled={!view3D}
            style={{
              flex: 1,
              padding: '15px 0 ',
              fontSize: '20px',
              border: '1px solid #ddd',
              borderRight: 'none',
              borderTopLeftRadius: '5px',
              borderBottomLeftRadius: '5px',
              borderTopRightRadius: 0,
              borderBottomRightRadius: 0,
              backgroundColor: !view3D ? '#007bff' : '#fff',
              color: !view3D ? 'white' : '#333',
              cursor: 'pointer',
              fontWeight: 600,
            }}
          >
            2D
          </button>
          <button
            onClick={handleToggleView}
            disabled={view3D}
            style={{
              flex: 1,
              padding: '15px 0',
              fontSize: '20px',
              border: '1px solid #ddd',
              borderTopRightRadius: '5px',
              borderBottomRightRadius: '5px',
              borderTopLeftRadius: 0,
              borderBottomLeftRadius: 0,
              backgroundColor: view3D ? '#007bff' : '#fff',
              color: view3D ? 'white' : '#333',
              cursor: 'pointer',
              fontWeight: 600,
            }}
          >
            3D
          </button>
        </div>

            <AccordionItem
                title="공간 생성" isTopLevel={true} isActive={activeTopLevelAccordion === '공간 생성'}
                onToggle={() => setActiveTopLevelAccordion(prev => prev === '공간 생성' ? null : '공간 생성')}
            >
                <AccordionItem title="평면도 선택" isActive={activeSpaceCreationAccordion === '평면도 선택'}
                               onToggle={() => setActiveSpaceCreationAccordion(prev => prev === '평면도 선택' ? null : '평면도 선택')}>
                    <SpaceSelector dataType={'shape'} onSelectItem={handleSelectSpaceItem}
                                   selectedItemId={currentShapeType}/>
                </AccordionItem>
                <AccordionItem title="타일 선택" isActive={activeSpaceCreationAccordion === '타일 선택'}
                               onToggle={() => setActiveSpaceCreationAccordion(prev => prev === '타일 선택' ? null : '타일 선택')}>
                    <SpaceSelector dataType={'tile'} onSelectItem={handleSelectSpaceItem}
                                   selectedItemId={selectedTileOption.id}/>
                </AccordionItem>
            </AccordionItem>

            <AccordionItem
                title="가구" isTopLevel={true} isActive={activeTopLevelAccordion === '가구'}
                onToggle={() => setActiveTopLevelAccordion(prev => prev === '가구' ? null : '가구')}
            >
                <AccordionItem title="문" isActive={activeFurnitureCategoryAccordion === '문'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '문' ? null : '문')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'opening'}/>
                </AccordionItem>
                <AccordionItem title="의자" isActive={activeFurnitureCategoryAccordion === '의자'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '의자' ? null : '의자')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'chair'}/>
                </AccordionItem>
                <AccordionItem title="테이블" isActive={activeFurnitureCategoryAccordion === '테이블'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '테이블' ? null : '테이블')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'table'}/>
                </AccordionItem>
                <AccordionItem title="주방" isActive={activeFurnitureCategoryAccordion === '주방'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '주방' ? null : '주방')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'kitchen'}/>
                </AccordionItem>
                <AccordionItem title="주방_식기류" isActive={activeFurnitureCategoryAccordion === '주방_식기류'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '주방_식기류' ? null : '주방_식기류')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'kitchen_tableware'}/>
                </AccordionItem>

                <AccordionItem title="사무실" isActive={activeFurnitureCategoryAccordion === '사무실'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '사무실' ? null : '사무실')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'office'}/>
                </AccordionItem>
                <AccordionItem title="화장실" isActive={activeFurnitureCategoryAccordion === '화장실'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '화장실' ? null : '화장실')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'toilet'}/>
                </AccordionItem>
                <AccordionItem title="침실" isActive={activeFurnitureCategoryAccordion === '침실'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '침실' ? null : '침실')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'bedroom'}/>
                </AccordionItem>
                <AccordionItem title="거실" isActive={activeFurnitureCategoryAccordion === '거실'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '거실' ? null : '거실')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'living-room'}/>
                </AccordionItem>
                <AccordionItem title="장식품" isActive={activeFurnitureCategoryAccordion === '장식품'}
                               onToggle={() => setActiveFurnitureCategoryAccordion(prev => prev === '장식품' ? null : '장식품')}>
                    <FurnitureSelector onSelectFurniture={handleSelectFurnitureItem}
                                       selectedFurnitureId={selectedFurnitureId} filterType={'decor'}/>
                </AccordionItem>



            </AccordionItem>

            {isSaveModalOpen && (
                <Modal onClose={handleCloseSaveModal}>
                    <div style={{padding: '20px', display: 'flex', flexDirection: 'column', gap: '15px'}}>
                        <h3 style={{margin: 0, fontSize: '18px'}}>도면 이름 지정</h3>
                        <input
                            type="text" value={drawingName} onChange={(e) => setDrawingName(e.target.value)}
                            placeholder="도면 이름을 입력하세요"
                            style={{padding: '10px', border: '1px solid #ccc', borderRadius: '4px', fontSize: '14px'}}
                        />
                        <div style={{display: 'flex', justifyContent: 'flex-end', gap: '10px'}}>
                            <button onClick={handleSaveDrawingToDB} style={{
                                padding: '10px 15px',
                                backgroundColor: '#28a745',
                                color: 'white',
                                border: 'none',
                                borderRadius: '4px',
                                cursor: 'pointer'
                            }}>
                                저장
                            </button>
                            <button onClick={handleCloseSaveModal} style={{
                                padding: '10px 15px',
                                backgroundColor: '#6c757d',
                                color: 'white',
                                border: 'none',
                                borderRadius: '4px',
                                cursor: 'pointer'
                            }}>
                                취소
                            </button>
                        </div>
                    </div>
                </Modal>
            )}
        </div>
    );
}