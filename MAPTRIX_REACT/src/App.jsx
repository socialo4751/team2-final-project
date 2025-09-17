import { useState,useEffect } from 'react'

import { AuthProvider } from './AuthContext'; // AuthContext를 임포트합니다.

import { BrowserRouter as Router, Routes, Route, Link } from 'react-router-dom';

import VWorldMapComponent from './pages/VWorldMapComponent.jsx'
import MyStampPage from './pages/MyStampPage.jsx';
import GPSTracker from './pages/GPSTracker.jsx';
import Simulator from './pages/simulator.jsx';
import LocationSp from './pages/LocationSp.jsx';

import Header from './header.jsx';

function App() {
return (
  <Router>
    <AuthProvider>
      <div id="wrap" className="wrap-main">
        <Header />
        <div className="wrap-container" style={{ height: '100vh' }}>
          <Routes>
            <Route path="/" element={<MyStampPage />} />
            <Route path="/stampMap" element={<VWorldMapComponent />} />
            <Route path="/mypage" element={<MyStampPage />} />
            <Route path="/gPSTracker" element={<GPSTracker />} />
            <Route path="/simulator" element={<Simulator />} />
            <Route path="/locationSp" element={<LocationSp />} />

            <Route
              path="*"
              element={
                <div style={{ padding: '20px', textAlign: 'center', color: 'red' }}>
                  <h2>페이지를 찾을 수 없습니다 (404)</h2>
                  <p>URL을 확인해주세요.</p>
                </div>
              }
            />
          </Routes>
        </div>
      </div>
    </AuthProvider>
  </Router>
);
}

export default App
