import React, { useState } from 'react';
import './AccordionItem.css'; // CSS 파일을 임포트합니다.

const AccordionItem = ({ title, children, initialOpen = false, isTopLevel = false, isActive, onToggle }) => {

    const [internalIsOpen, setInternalIsOpen] = useState(initialOpen);

    // 현재 열림 상태 결정
    const currentIsOpen = isActive !== undefined ? isActive : internalIsOpen;

    const handleHeaderClick = (e) => {
        e.stopPropagation();
        if (onToggle) {
            onToggle();
        } else {
            setInternalIsOpen(!internalIsOpen);
        }
    };

    const containerClasses = `accordion-container ${isTopLevel ? 'top-level' : 'nested'}`;
    const headerClasses = `accordion-header ${currentIsOpen && !isTopLevel ? 'open-nested' : ''}`;
    const contentWrapperClasses = `accordion-content-wrapper ${currentIsOpen ? 'open' : ''}`;
    const arrowClasses = `accordion-arrow ${currentIsOpen ? 'open' : ''}`;

    return (
        <div className={containerClasses}>
            <div
                onClickCapture={handleHeaderClick}
                className={headerClasses}
            >
                {title}
                <span className={arrowClasses}></span>
            </div>
            <div className={contentWrapperClasses}>
                <div className="accordion-content-inner">
                    {/* === 수정된 부분: padding을 위한 div 추가 === */}
                    <div className="accordion-content-padding">
                        {children}
                    </div>
                </div>
            </div>
        </div>
    );
};

export default AccordionItem;
