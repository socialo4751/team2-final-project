import React from 'react';
import './ContextMenu.css'; // CSS 파일을 임포트합니다.

function ContextMenu({ x, y, itemType, onDelete, onRotate, onFlipDoor }) {
    if (!itemType) return null;

    return (
        <div style={{ top: y, left: x }} className="context-menu" onClick={e => e.stopPropagation()}>
            {itemType === 'furniture' && (
                <>
                    <button onClick={onRotate} className="context-menu-button">
                        회전 (90도)
                    </button>
                    <button onClick={onDelete} className="context-menu-button">
                        삭제
                    </button>
                </>
            )}
            {itemType === 'opening' && (
                <>
                    <button onClick={onFlipDoor} className="context-menu-button">
                        문 여닫이 방향 전환
                    </button>
                    <button onClick={onDelete} className="context-menu-button">
                        삭제
                    </button>
                </>
            )}
        </div>
    );
}

export default ContextMenu;
