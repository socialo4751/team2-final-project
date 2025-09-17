import React, { useEffect, useRef, useState } from 'react';
import proj4 from 'proj4'; // proj4 라이브러리는 직접 import 하는 것이 좋습니다.
import '../styles/simple-analysis.css'

const LocationSp = () => {
    const mapRef = useRef();
    const vmapInstance = useRef(null);
    const hangjeongdongLayer = useRef();
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        // VWorld API 스크립트가 로드되었는지 확인
        if (!window.vw || !window.ol) {
            console.warn("VWorld 또는 OpenLayers API가 로드되지 않았습니다.");
            return;
        }

        // 이미 지도 인스턴스가 존재하면 새로 생성하지 않음
        if (vmapInstance.current) {
            return;
        }

        const { ol, vw } = window; // 전역 객체에서 필요한 모듈을 가져옴

        // proj4 좌표계 정의 및 OpenLayers에 설정
        proj4.defs("EPSG:5179", "+proj=tmerc +lat_0=38 +lon_0=127.5 +k=0.9996 +x_0=1000000 +y_0=2000000 +ellps=GRS80 +towgs84=0,0,0,0,0,0,0 +units=m +no_defs");
        ol.proj.setProj4(proj4);

        const daejeonCityHallLonLat = [127.38489655389, 36.360043590621];
        const daejeonCityHall3857 = ol.proj.transform(daejeonCityHallLonLat, 'EPSG:4326', 'EPSG:3857');

        // Style 함수 정의
        const styleFunction = (feature, resolution) => {
            let fontSize = 0;
            if (resolution < 10) {
                fontSize = 22;
            } else if (resolution < 20) {
                fontSize = 18;
            } else if (resolution < 40) {
                fontSize = 14;
            } else if (resolution < 80) {
                fontSize = 12;
            }

            const boundaryStyle = new ol.style.Style({
                stroke: new ol.style.Stroke({
                    color: 'rgba(255, 0, 0, 0.7)',
                    width: 1.5
                }),
                fill: new ol.style.Fill({
                    color: 'rgba(255, 0, 0, 0.05)'
                })
            });

            if (fontSize > 0) {
                const textStyle = new ol.style.Style({
                    text: new ol.style.Text({
                        font: `bold ${fontSize}px sans-serif`,
                        text: feature.get('ADM_NM'),
                        fill: new ol.style.Fill({ color: '#000000' }),
                        stroke: new ol.style.Stroke({ color: '#FFFFFF', width: 4 })
                    })
                });
                return [boundaryStyle, textStyle];
            } else {
                return boundaryStyle;
            }
        };

        hangjeongdongLayer.current = new ol.layer.Vector({
            source: new ol.source.Vector({
                url: '/data/hangjeongdong.geojson',
                format: new ol.format.GeoJSON(),
            }),
            style: styleFunction,
        });

        // VWorld API의 MapOptions를 사용
        const mapOptions = {
            basemapType: vw.ol3.BasemapType.GRAPHIC,
            controlDensity: vw.ol3.DensityType.EMPTY,
            interactionDensity: vw.ol3.DensityType.BASIC,
            controlsAutoArrange: true,
            homePosition: { center: daejeonCityHall3857, zoom: 11 },
            initPosition: { center: daejeonCityHall3857, zoom: 11 }
        };

        const map = new vw.ol3.Map(mapRef.current, mapOptions);
        map.addLayer(hangjeongdongLayer.current);
        vmapInstance.current = map;

        // 로딩 상태 관리
        hangjeongdongLayer.current.getSource().on('change', (e) => {
            if (e.target.getState() === 'ready') {
                setLoading(false);
            }
        });

        // 컴포넌트 언마운트 시 지도 정리
        return () => {
            if (map) {
                map.setTarget(undefined);
            }
        };
    }, [mapRef]); // mapRef의 변화를 감지하도록 의존성 배열에 추가

    const moveToLocation = (admCode) => {
        if (!vmapInstance.current || !hangjeongdongLayer.current) return;

        const { ol, vw } = window; // 필요한 모듈을 다시 가져옴

        if (!admCode) {
            vmapInstance.current.getView().animate({
                center: ol.proj.transform([127.38489655389, 36.360043590621], 'EPSG:4326', 'EPSG:3857'),
                zoom: 11,
                duration: 1000
            });
            return;
        }

        const vectorSource = hangjeongdongLayer.current.getSource();
        const features = vectorSource.getFeatures();

        if (features.length === 0) {
            setTimeout(() => moveToLocation(admCode), 500);
            return;
        }

        const targetFeature = features.find(feature => feature.get('ADM_CD') === admCode);

        if (targetFeature) {
            const geometry = targetFeature.getGeometry();
            vmapInstance.current.getView().fit(geometry.getExtent(), {
                padding: [50, 50, 50, 50],
                duration: 1500,
                maxZoom: 14
            });
        } else {
            console.warn(`ADM_CD '${admCode}'에 해당하는 지역을 찾을 수 없습니다.`);
        }
    };

    return (
      <div className="container">
          <aside className="sidebar">
            <div className="sidebar-header" style={{justifyContent: 'space-between'}}>
                <h2>지역특화</h2>
            </div>
            <div class="search-box">
                <input type="text" id="addressSearchInput" placeholder="주소, 건물명 또는 위치 검색"/>
                <button id="addressSearchButton">
                    <i className="fa fa-search"></i>
                </button>
            </div>

            <div className="options-section" id="optionsSection">
                <div className="location-options">
                    <h3>지역선택</h3>
                    <ul id="districtList"></ul>
                </div>

                <div className="business-type-options">
                    <h3>업종선택</h3>
                    <ul id="bizCodeList"></ul>
                </div>

                <div className="year-section">
                    <h3>연도선택</h3>
                    <ul id="yearList">
                        <li><a href="#" data-year="2023">2023</a></li>
                        <li><a href="#" data-year="2022">2022</a></li>
                        <li><a href="#" data-year="2021">2021</a></li>
                        <li><a href="#" data-year="2020">2020</a></li>
                        <li><a href="#" data-year="2019">2019</a></li>
                    </ul>
                </div>
            </div>

            <div class="bottom-buttons">
                <button class="btn-submit" id="analyzeButton">분석 하기</button>
                <button class="btn-reset">초기화</button>
            </div>
          </aside>
          <main className="main-content">
              <div className="map-area">
                  {loading && (
                      <div id="mapLoader" className="map-loader">
                          <div className="spinner"></div>
                          <div className="loader-text">지도를 불러오는 중입니다...</div>
                      </div>
                  )}
                  <div id="vmap" ref={mapRef} style={{ width: '100%', height: '100%' }}></div>
              </div>
          </main>
          <aside id="report-sidebar" className="report-sidebar">
              {/* 리포트 사이드바 콘텐츠 */}
          </aside>
      </div>
    );
};

export default LocationSp;