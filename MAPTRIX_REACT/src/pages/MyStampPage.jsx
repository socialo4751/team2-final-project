// src/pages/MyStampPage.jsx
import '../styles/MyStampPage.css';
import React, { useState, useEffect } from 'react';
import Swal from 'sweetalert2';
import PointCard from '../components/stamp/PointCard';
import RewardPopup from '../components/stamp/RewardPopup'; // 팝업 컴포넌트 임포트
import PointHistoryPopup from '../components/stamp/PointHistoryPopup'; // 새 컴포넌트 임포트
import { useAuth } from '../AuthContext';

const apiUrl = import.meta.env.VITE_API_URL;

function MyStampPage() {
    const { isAuthenticated , user , login } = useAuth();
    const [myData, setMyData] = useState(dummyData);
    const [isPopupOpen, setIsPopupOpen] = useState(false); // 팝업 상태 관리
    const [isHistoryPopupOpen, setIsHistoryPopupOpen] = useState(false); // 이력 팝업 상태
    
    // API에서 가져올 실제 데이터 상태
    const [totalDistance, setTotalDistance] = useState(0);
    const [claimedDistance, setClaimedDistance] = useState(0);

    // useEffect를 사용하여 API 데이터를 가져옴
    useEffect(() => {
        // ... 기존 fetch 코드 ...
        fetch(apiUrl+"/attraction/dayMyStamp", {
            method: 'GET',
            credentials: 'include'
        }).then(response => {
            if (response.ok) {
                return response.json();
            } else {
                throw new Error("네트워크 응답이 실패했습니다.");
            }
        }).then(data => {
            const updatedSummary = myData.summary.map(item => {
                if (item.title === "수집률") {
                    return { ...item, value: data.allStampList.length + "개" };
                }
                if (item.title === "오늘") {
                    return { ...item, value: data.dayStampList.length + "개" };
                }
                if (item.title === "이동 거리") {
                    return {
                        ...(item ?? {}),
                        value: (data?.dayFlowKm ?? 0).toFixed(2) + "Km"
                    };
                }
                return item;
            });
            
            // API에서 가져온 거리 데이터를 상태에 저장
            setTotalDistance(data.totalDistance || 0);
            setClaimedDistance(data.claimedDistance || 0);

            setMyData(prevData => ({
                ...prevData,
                points: data.totalPoint, // API에서 가져온 포인트
                summary: updatedSummary
            }));
        }).catch(error => {
            console.error("Fetch error:", error);
        });
    }, []);

    // 팝업 열기
    const handleOpenPopup = () => {
        setIsPopupOpen(true);
    };

    // 팝업 닫기
    const handleClosePopup = () => {
        setIsPopupOpen(false);
    };

    // 이력 팝업 열기/닫기
    const handleOpenHistoryPopup = () => {
        setIsHistoryPopupOpen(true);
    };

    const handleCloseHistoryPopup = () => {
        setIsHistoryPopupOpen(false);
    };

    // 포인트 정산 로직 (예시)
    const handleClaimPoints = () => {
        //포인트 정산 요청
        fetch(apiUrl+"/attraction/insert-point", {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json'
            },
            credentials: 'include',
            body: JSON.stringify({ userId: user })
        }).then(response => {
            if (response.ok) {
                return response.json();
            }
        }).then(data => {
            console.log("포인트 정산 성공:", data);
        }).catch(error => {
            console.error("포인트 정산 실패:", error);
        });
        
        // 정산 완료 후 UI 업데이트 (임시)
        const newClaimedDistance = totalDistance;
        const earnedPoints = (totalDistance - claimedDistance) * 100;
        const newPoints = myData.points + earnedPoints;

        setClaimedDistance(newClaimedDistance);
        setMyData(prevData => ({ ...prevData, points: newPoints }));
        
        // 팝업 닫기
        handleClosePopup();

        // 성공 알림
        Swal.fire({
            icon: 'success',
            title: '정산 완료!',
            text: `${earnedPoints} 포인트를 획득했습니다.`,
            scrollbarPadding: false,
        });
    };

    // 로그인이 안 되어 있으면 로그인 프롬프트를 보여줍니다.
    if (!isAuthenticated) {
        return (
            <div className="login-prompt">
                <h2>로그인이 필요합니다</h2>
                <button onClick={login} className="login-button">로그인</button>
            </div>
        );
    }

    return (
        <div className="mypage-container">
            {/* ... 기존 UI 코드 ... */}
            <header className="mypage-header">
                <h2>{user?.name}님, 환영합니다!</h2>
                <div>
                    <PointCard points={myData.points} onOpenHistory={handleOpenHistoryPopup} />
                </div>
                <div className="mypage-actions">
                    <button className="action-button" onClick={handleOpenPopup}>🎁 보상 받기</button>
                    <button onClick={() => window.location.href = "/stampMap"} className="action-button">🗺️ 스탬프투어</button>
                </div>
            </header>

            {/* ... 나머지 UI 코드 ... */}
            <div className="content-section">
                <section>
                    <h3>요약</h3>
                    <div className="summary-cards">
                        {myData.summary.map(item => (
                            <SummaryCard key={item.title} {...item} />
                        ))}
                    </div>
                </section>
                <section>
                    <div className="section-header">
                        <h3>스탬프 랭킹</h3>
                        <a href="#" className="see-more">전체 보기</a>
                    </div>
                    <ul className="ranking-list">
                        {myData.ranking.map((user, index) => (
                            <li key={user.id} className="ranking-item">
                                <span className="ranking-number">{index + 1}</span>
                                <span className="ranking-user">{user.user}</span>
                                <span className="ranking-stamps">{user.stamps}개</span>
                            </li>
                        ))}
                    </ul>
                </section>
            </div>


            {/* 팝업 컴포넌트를 조건부 렌더링 */}
            {isPopupOpen && (
                <RewardPopup
                    onClose={handleClosePopup}
                    onClaim={handleClaimPoints}
                    totalDistance={totalDistance}
                    claimedDistance={claimedDistance}
                    points={myData.points}
                />
            )}

            {/* 새롭게 추가된 포인트 이력 팝업 */}
            {isHistoryPopupOpen && (
                <PointHistoryPopup
                    onClose={handleCloseHistoryPopup}
                />
            )}
        </div>
    );
}

// ... SummaryCard, ActivityItem, dummyData 코드는 동일
const SummaryCard = ({ title, value, icon }) => (
    <div className="summary-card">
        <span className="card-icon">{icon}</span>
        <div className="card-content">
            <p className="card-title">{title}</p>
            <p className="card-value">{value}</p>
        </div>
    </div>
);

const ActivityItem = ({ name, time, status }) => (
    <li className="activity-item">
        <span className="activity-name">{name}</span>
        <span className="activity-time">{time}</span>
        {status && <span className={`activity-status ${status === '방문' ? 'status-visited' : ''}`}>{status}</span>}
    </li>
);

const dummyData = {
    user: { name: "스탬프 탐험가" },
    points: 1250,
    summary: [
        { title: "수집률", value: "75%", icon: "✨" },
        { title: "오늘", value: "3개", icon: "✅" },
        { title: "이동 거리", value: "5.2km", icon: "🚶" },
    ],
    ranking: [
        { id: 1, user: "나", stamps: 150 },
        { id: 2, user: "김스탬", stamps: 145 },
        { id: 3, user: "박컬렉터", stamps: 130 },
    ]
};


export default MyStampPage;