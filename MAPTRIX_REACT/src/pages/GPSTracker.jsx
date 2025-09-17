import React, { useRef, useState, useEffect } from 'react';
import Swal from 'sweetalert2';
import '../styles/GpsControl.css'; // 새로운 CSS 파일 임포트

const AndroidInterface = window.AndroidInterface || {
    startContinuousGPS: () => console.log("Mock: 스탬프 GPS 추적 실행 요청됨"),
    stopContinuousGPS: () => console.log("Mock: 스탬프 GPS 추적 중지 요청됨"),
};

function GpsControl() {
    const [isTracking, setIsTracking] = useState(false);
    const [selectedLogId, setSelectedLogId] = useState(null);
    const [logData, setLogData] = useState([
        { id: 1, lat: 36.3504, lng: 127.3845, time: '10:00:00', status: '도착' },
        { id: 2, lat: 36.3512, lng: 127.3850, time: '10:05:30', status: '이동 중' },
        { id: 3, lat: 36.3521, lng: 127.3855, time: '10:10:00', status: '도착' },
    ]);
    const [stampData, setStampData] = useState([]); // 선택된 로그에 따라 바뀔 스탬프 데이터

    const mapRef = useRef(null); // 지도가 렌더링될 div 요소에 대한 참조
    const vmapInstance = useRef(null); // VWorld 지도 인스턴스 저장

    // 안드로이드에서 위치 데이터 수신 시 호출될 전역 함수
    useEffect(() => {
      const checkVWorldReady = () => {
        if (window.vw && window.ol && mapRef.current) {
          if (vmapInstance.current) {
            console.log("VWorld Map instance already exists.");
            return;
          }

          if (window.proj4) {
            window.proj4.defs("EPSG:5179", "+proj=tmerc +lat_0=38 +lon_0=127.5 +k=0.9996 +x_0=1000000 +y_0=2000000 +ellps=GRS80 +towgs84=0,0,0,0,0,0,0 +units=m +no_defs");
            window.ol.proj.setProj4(window.proj4);
          }

          const daejeonCityHall3857 = window.ol.proj.transform([127.38489655389, 36.360043590621], 'EPSG:4326', 'EPSG:3857');

          window.vw.ol3.CameraPosition.center = daejeonCityHall3857;
          window.vw.ol3.CameraPosition.zoom = 12; // 초기 줌 레벨 설정
          window.vw.ol3.CameraPosition.tilt = 0;
          window.vw.ol3.CameraPosition.heading = 0;

          window.vw.ol3.MapOptions = {
            basemapType: window.vw.ol3.BasemapType.GRAPHIC,
            controlDensity: window.vw.ol3.DensityType.EMPTY,
            interactionDensity: window.vw.ol3.DensityType.BASIC,
            controlsAutoArrange: true,
            homePosition: window.vw.ol3.CameraPosition,
            initPosition: window.vw.ol3.CameraPosition,
          };

          vmapInstance.current = new window.vw.ol3.Map(mapRef.current.id, window.vw.ol3.MapOptions);
        }
      }
      
      window.receiveLocation = (status) => {
        Swal.fire({
          title: '스탬프 추적',
          text: status,
          icon: 'success',
        });
      };

      checkVWorldReady();
      // 컴포넌트 언마운트 시 전역 함수 정리 (권장)
      return () => {
          window.receiveLocation = null;
      };
    }, []);

    // 스탬프 GPS 추적 실행/중지 핸들러
    const handleGpsTracking = () => {
        if (isTracking) {
            AndroidInterface.stopContinuousGPS();
            //Swal.fire('추적 중지', '스탬프 GPS 추적을 중지합니다.', 'info');
        } else {
            AndroidInterface.startContinuousGPS();
            Swal.fire('추적 실행', '스탬프 GPS 추적을 시작합니다.', 'info');
        }
        setIsTracking(!isTracking);
    };

    // 로그 항목 클릭 시 스탬프 데이터 업데이트
    const handleLogClick = (logId) => {
        setSelectedLogId(logId);
        // 예시: ID에 따라 스탬프 데이터 변경
        if (logId === 1) {
            setStampData([
                { id: 101, name: '성심당 본점', acquired: true },
                { id: 102, name: '대전 스카이로드', acquired: false },
            ]);
        } else if (logId === 2) {
            setStampData([
                { id: 201, name: '으능정이 거리', acquired: false },
            ]);
        } else {
            setStampData([]);
        }
    };

    // '스탬프 한번에 받기' 버튼 핸들러
    const handleClaimAllStamps = () => {
        // 여기에 스탬프를 한 번에 받는 API 호출 로직 구현
        console.log("모든 스탬프 받기 요청됨.");
        Swal.fire('완료!', '획득 가능한 스탬프를 모두 받았습니다.', 'success');
    };

    return (
        <div className="gps-control-container">
            <div className="header">
                <h1>실시간스탬프</h1>
                <button 
                    onClick={handleGpsTracking} 
                    className={isTracking ? 'tracking-stop' : 'tracking-start'}
                >
                    {isTracking ? '📍 추적 중지' : '🚀 실시간 스탬프 실행'}
                </button>
            </div>
            
            <div className="main-content">
                <div className="map-section">
                        <div id="vmap" ref={mapRef} className="map-placeholder"></div>
                        지도 표시 영역
                        {/* 실제 지도(예: Kakao Maps, Google Maps)를 여기에 통합 */}
                </div>

                <div className="data-section">
                    <div className="log-table-container">
                        <h2>👣 이동 로그</h2>
                        <table className="log-table">
                            <thead>
                                <tr>
                                    <th>시간</th>
                                    <th>위치</th>
                                    <th>상태</th>
                                </tr>
                            </thead>
                            <tbody>
                                {logData.map(log => (
                                    <tr 
                                        key={log.id} 
                                        className={selectedLogId === log.id ? 'selected-row' : ''}
                                        onClick={() => handleLogClick(log.id)}
                                    >
                                        <td>{log.time}</td>
                                        <td>{log.lat.toFixed(4)}, {log.lng.toFixed(4)}</td>
                                        <td>{log.status}</td>
                                    </tr>
                                ))}
                            </tbody>
                        </table>
                    </div>
                    
                    <div className="stamp-table-container">
                        <h2>✨ 획득 가능한 스탬프</h2>
                        <table className="stamp-table">
                            <thead>
                                <tr>
                                    <th>스탬프 이름</th>
                                    <th>획득 여부</th>
                                </tr>
                            </thead>
                            <tbody>
                                {stampData.length > 0 ? (
                                    stampData.map(stamp => (
                                        <tr key={stamp.id}>
                                            <td>{stamp.name}</td>
                                            <td>{stamp.acquired ? '✅' : '❌'}</td>
                                        </tr>
                                    ))
                                ) : (
                                    <tr><td colSpan="2">로그를 선택하면 스탬프 정보가 표시됩니다.</td></tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
            <div className="footer">
                <button onClick={handleClaimAllStamps} className="claim-all-stamps-btn">
                    스탬프 한번에 받기
                </button>
            </div>
        </div>
    );
}

export default GpsControl;