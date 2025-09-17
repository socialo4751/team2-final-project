import React, { useState, useEffect } from 'react';
import { useAuth } from './AuthContext'; // 인증을 위한 AuthContext

//환경변수
const apiUrl = import.meta.env.VITE_API_URL; // 환경변수에서 API URL을 가져옵니다.

import './css/header/common.css'; // CSS 파일을 임포트했는지 확인하세요.
import './css/header/layout.css';

const Header = () => {
    // 사용자 인증 상태를 위한 AuthContext 또는 유사한 것이 있다고 가정합니다.
    // 데모를 위해 더미 상태를 사용합니다. 실제 인증 로직으로 교체하세요.


    const { isAuthenticated, user, hasRole, login, logout } = useAuth(); // AuthContext의 예시 훅

    // 언어 선택 드롭다운 가시성을 위한 상태
    const [langSelectOpen, setLangSelectOpen] = useState(false);
    const [mobileLangSelectOpen, setMobileLangSelectOpen] = useState(false);
    const [gnbOpen, setGnbOpen] = useState(false);
    const [snb01Open, setSnb01Open] = useState(false); // "사이트소개" 서브메뉴를 위한 상태
    const [snb02Open, setSnb02Open] = useState(false); // "지역특화" 서브메뉴를 위한 상태

    useEffect(() => {
        // React에서는 외부 스크립트나 jQuery 의존성을 다르게 처리해야 할 수 있습니다.
        // common.js 및 layout.js의 기능은 React별 로직이나 별도의 유틸리티 함수로 변환해야 합니다.
        // React 컴포넌트에서 DOM을 직접 jQuery로 조작하는 것은 피해야 합니다.
    }, []);

    const handleLangSelectToggle = () => {
        setLangSelectOpen(!langSelectOpen);
    };

    const handleMobileLangSelectToggle = () => {
        setMobileLangSelectOpen(!mobileLangSelectOpen);
    };

    const handleMenuToggle = () => {
        setGnbOpen(!gnbOpen);
    };

    const handleSnb01Toggle = (e) => {
        e.preventDefault(); // 기본 링크 동작 방지
        setSnb01Open(!snb01Open);
    };

    const handleSnb02Toggle = (e) => {
        e.preventDefault(); // 기본 링크 동작 방지
        setSnb02Open(!snb02Open);
    };

    return (
            <header className="wrap-header">
                <div id="header" className={`gnb-current`}>
                    <h1 id="logo">
                        <a href="/">
                            <i>STAMPTOUR</i>
                        </a>
                    </h1>
                </div>

                <div className='appmy'>
                    {isAuthenticated ? (
                        <>
                            <li>
                                <a>
                                    환영합니다,
                                    <strong>{user?.name}</strong>님!
                                </a>
                            </li>
                            <li>
                                <a onClick={logout}>
                                    <i>로그아웃</i>
                                </a>
                            </li>
                        </>
                    ) : (
                        <>
                            <li>
                                <a onClick={login}>
                                    <i>로그인</i>
                                </a>
                            </li>
                        </>
                    )}
                </div>
            </header>
    );
};

export default Header;