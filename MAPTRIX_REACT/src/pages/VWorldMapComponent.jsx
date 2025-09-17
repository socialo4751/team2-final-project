import React, { useState, useEffect, useRef, useCallback } from 'react';
import { useAuth } from '../AuthContext';
import Cookies from 'js-cookie';
import Swal from 'sweetalert2';

import CategoryLayers from '../components/stamp/CategoryLayers';

//마이스탬프팝업
import MyStampPopup from './MyStampPage.jsx'; // 팝업 컴포넌트 임포트

const apiUrl = import.meta.env.VITE_API_URL;
const FALLBACK_IMAGE_URL = 'https://placehold.co/600x400/E5E7EB/4B5563?text=No+Image';

import 'sweetalert2/dist/sweetalert2.min.css';
import '../styles/VWorldMapComponent.css';
import '../styles/simple-analysis.css'

// 새로 만든 파일에서 함수들을 가져옵니다.
import { getRoadNArea, stampInsert, myLocation } from './mapFunctions.js';

function VWorldMapComponent() {
  const { isAuthenticated, user, hasRole, login, logout } = useAuth(); // AuthContext의 예시 훅
  // ⬇️ 이 부분이 "컴포넌트 상단에 추가"하는 부분입니다

  const mapRef = useRef(null); // 지도가 렌더링될 div 요소에 대한 참조
  const vmapInstance = useRef(null); // VWorld 지도 인스턴스 저장


  // 네 가지 GeoJSON 레이어, 2가지 셀렉에 대한 참조를 저장합니다.
  const daejeonOverallLayerRef = useRef(null);
  const hangjeongdongLayerRef = useRef(null);
  const selectHangjeongdongLayerRef = useRef(null);
  const postcodeAreaLayerRef = useRef(null); // 우편번호 구역 레이어 참조 추가
  const roadLineLayerRef = useRef(null);
  const selectInteractionRef = useRef(null); // Select 인터랙션 참조 추가

  //내 위치에 대한 레이어
  const myLocationLayerRef = useRef(null);

  //카테고리 레이어
  const categoryLayersRef = useRef(null); // CategoryLayers 컴포넌트의 ref를 만듭니다.
  
  //카테고리 레이어 클릭이벤트 관리
  const [stores, setStores] = useState([])
  const [selectedFestival, setSelectedFestival] = useState(null);//선택된 축제에 대한 정보
  const [selectedCategory, setSelectedCategory] = useState(null);
  const [selectedCategoryMaker, setSelectedCategoryMaker] = useState(null);//선택된 가게에 대한 정보
  
  //패널
  const [isPanelVisible, setIsPanelVisible] = useState(false); // 패널 가시성 상태 추가
  const [isListPanelVisible, setIsListPanelVisible] = useState(false); //리스트 패널 가시성 상태 추가
  // 좋아요 상태를 관리하는 state
  const [isLiked, setIsLiked] = useState(false);

  //팝업
  const [isMyStampPopupOpen, setIsMyStampPopupOpen] = useState(false); // 팝업 상태 관리

  // 스탬프 프로세스 활성화 여부를 추적하는 상태
  const [isStampProcessActive, setIsStampProcessActive] = useState(false);

  // 스탬프 프로세스 활성화 여부를 추적하는 Ref
  const isStampProcessActiveRef = useRef(false);

  //ref는 항상 최신값을 가리키므로, useEffect 훅에서 isStampProcessActiveRef.current를 사용하여 최신 상태를 참조합니다.
  isStampProcessActiveRef.current = isStampProcessActive;

  // 대전 시청 좌표 (EPSG:4326)
  const daejeonCityHallLonLat = [127.38489655389, 36.360043590621];

  //현재 좌표
  const [currentLocation,setCurrentLocation] = useState(daejeonCityHallLonLat);
  const currentLocationRef = useRef(daejeonCityHallLonLat);
  currentLocationRef.current = currentLocation;

  //현재 인서트할 스탬프카드 정보
  const [currentStampCardInfo,setCurrentStampCardInfo] = useState(null);
  const currentStampCardInfoRef = useRef(null);
  currentStampCardInfoRef.current = currentStampCardInfo;

  //스탬프 카드 정보안에 이미 찍힌 도로명
  const [currentStampCardRoadInfo,setCurrentStampCardRoadInfo] = useState(null);
  const currentStampCardRoadInfoRef = useRef(null);
  currentStampCardRoadInfoRef.current = currentStampCardRoadInfo;

  const [currentArea, setCurrentArea] = useState(null);

  //ref는 항상 최신값을 가리키므로, useEffect 훅에서 isStampProcessActiveRef.current를 사용하여 최신 상태를 참조합니다.
  isStampProcessActiveRef.current = isStampProcessActive;
  
  // ======================== 1. Style 함수 정의 ========================
  const styleFunction = useCallback((feature, resolution) => {
    let fontSize = 0;

    // OpenLayers resolution 값은 줌 레벨과 반비례
    // 즉, resolution 값이 작을수록 더 확대된 상태를 의미합니다.
    // 각 레이어에 맞는 폰트 크기 조건을 조정하세요.
    // 여기서는 기본 행정동/우편번호 구역에 적용될 텍스트 스타일을 정의합니다.

    if (resolution < 5) {       // 가장 많이 확대된 상태 (우편번호 구역)
      fontSize = 20;
    } else if (resolution < 10) { // 중간 확대 상태 (행정동)
      fontSize = 18;
    } else if (resolution < 20) { // 비교적 축소된 상태 (행정동 또는 우편번호 구역)
      fontSize = 14;
    } else if (resolution < 40) { // 더 축소된 상태
      fontSize = 12;
    }

    const boundaryStyle = new window.ol.style.Style({
      stroke: new window.ol.style.Stroke({
        color: 'rgba(87, 105, 16, 0.7)',
        width: 1.5,
      }),
      fill: new window.ol.style.Fill({
        color: 'rgba(255, 0, 0, 0)',
      }),
    });

    if (fontSize > 0) {
      // 어떤 속성(ADM_NM 또는 POSTCODE_CD)을 텍스트로 사용할지 결정
      const text = feature.get('ADM_NM') || feature.get('BAS_ID') || ''; // 예시: ADM_NM이 없으면 POSTCODE_CD 사용

      if (text) { // 텍스트 내용이 있을 때만 텍스트 스타일 생성
        const textStyle = new window.ol.style.Style({
          text: new window.ol.style.Text({
            font: `bold ${fontSize}px sans-serif`,
            text: text,
            fill: new window.ol.style.Fill({ color: '#000000' }),
            stroke: new window.ol.style.Stroke({ color: '#FFFFFF', width: 4 }),
          }),
        });
        return [boundaryStyle, textStyle];
      }
    }
    // 텍스트를 표시하지 않거나 텍스트 내용이 없는 경우
    return boundaryStyle;
  }, []);

  window.receiveSingleLocation = (latitude, longitude, status) => {
    setCurrentLocation([longitude, latitude]); // 현재 위치 업데이트
    currentLocationRef.current = [longitude, latitude]; 
    if (status === "성공") {
      // 🌟🌟🌟 중요: 스탬프 찍기 프로세스가 활성화되어 있다면, 스탬프 완료 로직 실행 🌟🌟🌟
      if (isStampProcessActiveRef.current) {
        console.log("[JS Callback] 스탬프 프로세스 활성화! 스탬프 완료 로직 실행.");
        getRoadNArea(latitude, longitude, apiUrl, Cookies.get('user'), login, setIsStampProcessActive);
        moveToLocation('DaejeonOnMe', 16, false, false);
      } else {
        console.log("[JS Callback] 스탬프 프로세스 활성화가 안되어있음");
        moveToLocation('DaejeonOnMe', 16, false, false); // 현재 위치로 이동
        drawMyLocationMarker([longitude, latitude]);//스탬프 관련이 아닌것은 내 위치만 찍는 경우이므로 마커를 표시해준다.
      }
    } else {
      setIsStampProcessActive(false);
      Swal.fire({
        title: '위치 수신 실패',
        text: `위도: ${latitude.toFixed(6)}, 경도: ${longitude.toFixed(6)}`,
        icon: 'error',
      })
    }
  };

  // ======================== 지도 제어 함수 정의 ========================
  const moveToLocation = useCallback((admCode, targetZoom = null, loadRoads = false, loadSelectCmd = false) => {
    
    const vmap = vmapInstance.current;
    if (!vmap) {
      console.warn("Map instance not ready for moveToLocation.");
      return;
    }

    console.log(`Moving to location with admCode: ${admCode}, targetZoom: ${targetZoom}, loadRoads: ${loadRoads}, loadSelectCmd: ${loadSelectCmd}`);

    if (!admCode) { // 특정 코드가 없으면 대전 전체로 이동
      const daejeonCityHall3857 = window.ol.proj.transform(daejeonCityHallLonLat, 'EPSG:4326', 'EPSG:3857');
      vmap.getView().setCenter(daejeonCityHall3857);
      vmap.getView().setZoom(12);
      return;
    }

    if(admCode === 'DaejeonOnMe') {
      console.log("Moving to current location:", currentLocationRef.current);
      if (currentLocationRef.current) {
        
        const currentLocation3857 = window.ol.proj.transform(currentLocationRef.current, 'EPSG:4326', 'EPSG:3857');
        
        console.log("DaejeonOnMe",currentLocation3857);
        vmap.getView().setCenter([currentLocation3857[0], currentLocation3857[1]-300]);

        vmap.getView().setZoom(targetZoom);
      }
      return;
    }

    let targetFeature = null;
    let sourceToSearch = null;

    // 우편번호 구역 레이어에서 먼저 검색
    if (postcodeAreaLayerRef.current) {
      sourceToSearch = postcodeAreaLayerRef.current.getSource();
      targetFeature = sourceToSearch.getFeatureById(admCode); // ID로 직접 찾기 시도
      if (!targetFeature) { // ID로 못 찾으면 속성으로 검색 (GeoJSON ID가 아닌 경우)
        for (const feature of sourceToSearch.getFeatures()) {
          if (feature.get('BAS_ID') === admCode) {
            targetFeature = feature;
            break;
          }
        }
      }
    }

    // 우편번호에서 못 찾았으면 행정동 레이어에서 검색
    if (!targetFeature && hangjeongdongLayerRef.current) {
      sourceToSearch = hangjeongdongLayerRef.current.getSource();
      targetFeature = sourceToSearch.getFeatureById(admCode);
      if (!targetFeature) {
        for (const feature of sourceToSearch.getFeatures()) {
          if (feature.get('ADM_CD') === admCode) {
            targetFeature = feature;
            break;
          }
        }
      }
    }

    // 대전 전체 레이어의 피처를 찾는 로직 추가 (ADM_CD가 없으므로 별도 처리)
    if (!targetFeature && daejeonOverallLayerRef.current && admCode === 'DaejeonOverall') {
      sourceToSearch = daejeonOverallLayerRef.current.getSource();
      // 'DaejeonOverall'은 고유한 ID나 속성을 가정하고 찾습니다.
      // 실제 GeoJSON에 맞게 수정해주세요.
      targetFeature = sourceToSearch.getFeatures().find(f => f.get('name') === 'DaejeonOverall');
    }

    if (!targetFeature) {
      console.warn(`'${admCode}'에 해당하는 지역을 찾을 수 없습니다. GeoJSON 로딩 중이거나 코드가 잘못되었습니다.`);
      // GeoJSON 로딩이 완료되지 않았을 수 있으므로 잠시 후 재시도
      setTimeout(() => moveToLocation(admCode, targetZoom, loadRoads,loadSelectCmd), 500);
      return;
    }

    const geometry = targetFeature.getGeometry();
    const options = {
      padding: [50, 50, 50, 50],
    };

    vmap.getView().fit(geometry.getExtent(), options);
    vmap.getView().setZoom(targetZoom || 16);

    // 선택된 행정동 영역 그리기 데이터 로드가 필요한 경우
    if (loadSelectCmd) {
      console.log(`Loading road data for postcode: ${admCode}`);
      const roadGeoJsonUrl = `/data/hangjeongdong.geojson`;
      console.log("Road GeoJSON URL:", roadGeoJsonUrl);

      fetch(roadGeoJsonUrl)
      .then(response => {
        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }
        return response.json();
      })
      .then(data => {
        const format = new window.ol.format.GeoJSON();
        const features = format.readFeatures(data, {
          dataProjection: 'EPSG:4326', // GeoJSON 데이터의 좌표계
          featureProjection: 'EPSG:3857', // 지도의 좌표계
        });

        
        const freatureDate = features.filter((feature) => feature.get('ADM_CD') === admCode)

        console.log("Filtered features:", freatureDate);

        selectHangjeongdongLayerRef.current.getSource().clear();
        selectHangjeongdongLayerRef.current.getSource().addFeatures(freatureDate);
        selectHangjeongdongLayerRef.current.setVisible(true);

        setCurrentArea({amd:{AMD_CD:admCode}});
      })
      .catch(error => {
        console.error("Error loading road GeoJSON:", error);
        selectHangjeongdongLayerRef.current.setVisible(false);
      });
    }

    // 도로 라인 데이터 로드가 필요한 경우
    if (loadRoads) {
      console.log(`Loading road data for postcode: ${admCode}`);
      const roadGeoJsonUrl = `/data/fffinal/road_intersect_areas_bas_id_${admCode}_filtered.geojson`;
      console.log("Road GeoJSON URL:", roadGeoJsonUrl);

      fetch(roadGeoJsonUrl)
      .then(response => {
        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }
        return response.json();
      })
      .then(data => {
        const format = new window.ol.format.GeoJSON();

        setCurrentStampCardInfo(data);
        currentStampCardInfoRef.current = data;

        const features = format.readFeatures(data, {
          dataProjection: 'EPSG:4326', // GeoJSON 데이터의 좌표계
          featureProjection: 'EPSG:3857', // 지도의 좌표계
        });

        fetch(`${apiUrl}/attraction/myStamp-by-area?areaId=${admCode}`,{
          method: 'GET',
          credentials: 'include',
        }).then(response => {
          if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
          }
          return response.json();
        })
        .then(data2 => {
          setCurrentStampCardRoadInfo(data2);
          currentStampCardRoadInfoRef.current = data2;

          features.forEach(feature => {
            feature.set('roadId_compltes', data2);
          });
          roadLineLayerRef.current.getSource().clear();
          roadLineLayerRef.current.getSource().addFeatures(features);
          roadLineLayerRef.current.setVisible(true);

          console.log("여기에서 스탬프 카드 이미지 보여주기");

          setCurrentArea({area:{AREA_ID:admCode, PROGRESS : data2.length+"/"+features.length}});
        })
      })
      .catch(error => {
        console.error("Error loading road GeoJSON:", error);
        roadLineLayerRef.current.setVisible(false);
      });
    }
  }, [daejeonCityHallLonLat]);

  // ======================== 스탬프 찍기 함수 정의 ========================
    // 수정: myLocation 함수는 이제 외부에서 가져온 함수를 호출
    const drawMyLocationMarker = (coord) => {
    const [lon, lat] = coord;
    const mapCoord = window.ol.proj.fromLonLat([lon, lat]);

    const markerFeature = new window.ol.Feature({
      geometry: new window.ol.geom.Point(mapCoord)
    });

    markerFeature.setStyle(
      new window.ol.style.Style({
        image: new window.ol.style.Circle({
          radius: 6,
          fill: new window.ol.style.Fill({ color: 'red' }),
          stroke: new window.ol.style.Stroke({ color: '#fff', width: 2 })
        })
      })
    );

    const vectorSource = new window.ol.source.Vector({
      features: [markerFeature]
    });

    const locationLayer = new window.ol.layer.Vector({
      source: vectorSource,
      zIndex: 1000
    });

    myLocationLayerRef.current = locationLayer;

    const map = vmapInstance.current; // 맵 객체
    map.addLayer(locationLayer);
    map.getView().setCenter(mapCoord);
    map.getView().setZoom(16); // 원하는 줌 레벨로 설정
  };

  const handleMyLocation = useCallback(() => {
    myLocation(setCurrentLocation, currentLocationRef, moveToLocation, drawMyLocationMarker);
  }, [setCurrentLocation, currentLocationRef, moveToLocation, drawMyLocationMarker]);

  // 수정: stampInsert 함수는 이제 외부에서 가져온 함수를 호출
  const handleStampInsert = useCallback(() => {
    Swal.fire({
      html: `
      <h4 style="font-size: 1.2em;">스탬프를 찍으시겠습니까?</h4>
      <h3 style="font-size: 2em; color : #3085d6">${currentStampCardInfoRef.current.features[0].properties.BAS_ID_ZIP}</h3>
      <div style="max-height: 300px; overflow-y: auto;">
          <table>
            <thead>
              <tr>
                <th>항목</th>
                <th>값</th>
              </tr>
            </thead>
            <tbody>
              ${currentStampCardInfoRef.current.features.map(d => {
                const match = currentStampCardRoadInfoRef.current.find(d2 => d2.roadId === d.properties.ROAD_ID);
                const matchText = match ? '✓' : '—'; // 일치하면 '✓', 아니면 '—'

                return `
                  <tr>
                    <td>${d.properties.RN}</td>
                    <td>${matchText}</td>
                  </tr>
                `;
              }).join('')}
            </tbody>
          </table>
        </div>
        `,
        showCancelButton: true, // 취소 버튼 활성화
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: '🗺️ 스탬프 찍기', // 확인 버튼 텍스트
        cancelButtonText: '아니오', // 취소 버튼 텍스트
    }).then((result) => {
      if (result.isConfirmed) {
        stampInsert(setIsStampProcessActive,currentStampCardInfoRef.current.features[0].properties.BAS_ID_ZIP);
      }
    });
  }, [setIsStampProcessActive]);

  const handleToggleStores = async(str) => {
    if (categoryLayersRef.current) {
      const result = await categoryLayersRef.current.toggleStores(str,selectedCategory);
      if (result && Array.isArray(result) && result.length > 0) {
          // 데이터가 있으면 상태를 업데이트하고 리스트 창을 엽니다.
          const currentLocation3857 = window.ol.proj.transform([result[0].LONGITUDE,result[0].LATITUDE], 'EPSG:4326', 'EPSG:3857');
          const currentLocation4326 = window.ol.proj.transform([currentLocation3857[0],currentLocation3857[1]], 'EPSG:3857', 'EPSG:4326');
          currentLocationRef.current = currentLocation4326;
          moveToLocation('DaejeonOnMe', 16, false, false);
          setStores(result);
          setSelectedCategory(str);
          setIsListPanelVisible(true);
      } else {
          // 데이터가 없거나 비어있으면 리스트 창을 닫습니다.
          setStores([]);
          setSelectedCategory(null);
          setIsListPanelVisible(false);
      }
    }
  };

  const handleMarkerClick = (info) => {
    if (info.type === 'fes') {
      setSelectedFestival(info);
      setSelectedCategoryMaker(null);
      setIsPanelVisible(true); // 정보가 있으면 패널을 보이게 함
    }else if(info.type === 'category'){
      setSelectedCategoryMaker(info);
      setIsLiked(info.storeLike === 'Y' ?  true: false)
      setSelectedFestival(null);
      setIsPanelVisible(true); // 정보가 있으면 패널을 보이게 함
    }else {
      setIsPanelVisible(false); // 정보가 없으면 패널을 숨김
    }
  };

  const UpdateStoreLike = useCallback(() => {
      // 관심 상점(Like) 로직을 여기에 구현합니다.
      // 예: API 호출, 사용자 상태 업데이트 등
      if (selectedCategoryMaker) {
          const paramStatus = selectedCategoryMaker.storeLike === 'Y' ? 'N' : 'Y'
          fetch(`${apiUrl}/attraction/storeLike`, {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json'
            },
            credentials: 'include',
            body: JSON.stringify({ userId: user, storeId: selectedCategoryMaker.storeId, status : paramStatus})
          })
          .then(response => response.json())
          .then(async data => {
            console.log('Update successful:', data)
            const result = await categoryLayersRef.current.onStoreLikeAfter(selectedCategory);
            setStores(result);
            setIsLiked(!isLiked);
          })
          .catch(error => console.error('Error updating like:', error));
      }
  }, [selectedCategoryMaker]); // selectedCategoryMaker가 변경될 때마다 함수가 재생성됩니다.

  const handleListItemClick = (item) => {
    if (mapRef.current) {
      const info = {
        type : 'category',
        storeName: item.STORE_NAME,
        status: item.status,
        category : item.STANDARD_INDUSTRY_NAME,
        storeId: item.STORE_ID,
        storeLike: item.STORE_LIKE,
        applyStatus: item.APPLY_STATUS,
        address: item.ROAD_ADDRESS,
        jibunAddress: item.JIBUN_ADDRESS,
        fileLocated: item.FILE_LOCATED
      };
      handleMarkerClick(info)

      currentLocationRef.current = [item.LONGITUDE,item.LATITUDE];
      moveToLocation('DaejeonOnMe', 16, false, false);
    }
  };

  const fn_init = () => {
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

        const daejeonCityHall3857 = window.ol.proj.transform(daejeonCityHallLonLat, 'EPSG:4326', 'EPSG:3857');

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

        // ======================== 2. 세 가지 레이어 정의 및 추가 ========================
        // 1. 대전 전체 GeoJSON 레이어 (가장 낮은 줌 레벨에서 보임)
        daejeonOverallLayerRef.current = new window.ol.layer.Vector({
          source: new window.ol.source.Vector({
            url: '/data/Daejeon.geojson',
            format: new window.ol.format.GeoJSON(),
          }),
          style: (feature) => { // <-- 여기! feature 매개변수를 받습니다.
            return new window.ol.style.Style({
              stroke: new window.ol.style.Stroke({
                color: 'rgba(75, 163, 24, 0.7)',
                width: 2
              }),
              fill: new window.ol.style.Fill({
                color: 'rgba(119, 243, 47, 0.1)'
              }),
              text: new window.ol.style.Text({
                font: 'bold 16px sans-serif',
                // this.feature 대신 매개변수로 받은 feature를 사용합니다.
                // 그리고 RN_IDX 속성이 없으면 '대전광역시'를 기본값으로 사용합니다.
                text: '대전광역시',
                fill: new window.ol.style.Fill({ color: '#000000' }),
                stroke: new window.ol.style.Stroke({ color: '#FFFFFF', width: 3 })
              })
            });
          },
          visible: true,
        });
        vmapInstance.current.addLayer(daejeonOverallLayerRef.current);

        daejeonOverallLayerRef.current.getSource().on('featuresloadend', function (event) {
          if (event.features.length > 0) {
            event.features[0].setId('DaejeonOverallFeature'); // 고유 ID 부여
            event.features[0].set('name', 'DaejeonOverall'); // 또는 속성 부여
          }
        });

        // 2.행정동 GeoJSON 레이어 (중간 줌 레벨에서 보임)
        hangjeongdongLayerRef.current = new window.ol.layer.Vector({
          source: new window.ol.source.Vector({
            url: '/data/hangjeongdong.geojson',
            format: new window.ol.format.GeoJSON(),
          }),
          style: styleFunction,
          visible: false, // 초기에 숨김
        });
        vmapInstance.current.addLayer(hangjeongdongLayerRef.current);

        // 2.행정동클릭 GeoJSON 레이어 (중간 줌 레벨에서 보임)
        selectHangjeongdongLayerRef.current = new window.ol.layer.Vector({
          source: new window.ol.source.Vector(),
          style: (feature) => { // <-- 여기! feature 매개변수를 받습니다.
            return new window.ol.style.Style({
              stroke: new window.ol.style.Stroke({
                color: 'rgba(0, 0, 255, 0.7)',
                width: 2
              }),
              fill: new window.ol.style.Fill({
                color: 'rgba(0, 0, 255, 0.1)'
              }),
              text: new window.ol.style.Text({
                font: 'bold 16px sans-serif',
                // this.feature 대신 매개변수로 받은 feature를 사용합니다.
                // 그리고 RN_IDX 속성이 없으면 '대전광역시'를 기본값으로 사용합니다.
                fill: new window.ol.style.Fill({ color: '#000000' }),
                stroke: new window.ol.style.Stroke({ color: '#FFFFFF', width: 3 })
              })
            });
          },
          visible: true,
        });
        vmapInstance.current.addLayer(selectHangjeongdongLayerRef.current);
        

        // 3. 우편번호 구역 GeoJSON 레이어 (가장 높은 줌 레벨에서 보임)
        postcodeAreaLayerRef.current = new window.ol.layer.Vector({
          source: new window.ol.source.Vector({
            url: '/data/Daejeon_TL_KODIS_BAS_30_re.geojson', // 우편번호 구역 GeoJSON 파일 경로 (예시)
            format: new window.ol.format.GeoJSON(),
          }),
          style: styleFunction, // 동일한 styleFunction 사용 또는 별도 스타일 정의 가능
          visible: false, // 초기에 숨김
        });
        vmapInstance.current.addLayer(postcodeAreaLayerRef.current);

        // 4. 도로명 라인 데이터 레이어
        roadLineLayerRef.current = new window.ol.layer.Vector({
          source: new window.ol.source.Vector(),
          style: (feature) => { // <-- 여기! feature 매개변수를 받습니다.
            const roadId = feature.get('ROAD_ID') || '대전광역시'; // RN_IDX 속성 또는 ADM_CD 속성 사용
            const roadId_compltes = feature.get('roadId_compltes')
            // 기본 색상을 파란색으로 설정합니다.
            let strokeColor = 'rgba(225, 0, 0, 0.7)'; 

            if (roadId_compltes.some(item => item.roadId === roadId)) {
              // 포함되어 있다면 빨간색으로 변경합니다.
              strokeColor = 'rgba(0 ,225, 0, 0.7)'; 
            }

            return new window.ol.style.Style({
              stroke: new window.ol.style.Stroke({
                color: strokeColor,
                width: 10
              }),
              fill: new window.ol.style.Fill({
                color: 'rgba(0, 0, 255, 0.1)'
              }),
            });
          },
          visible: true,
        });
        vmapInstance.current.addLayer(roadLineLayerRef.current);

        // ======================== 4. Select Interaction 추가 ========================
        selectInteractionRef.current = new window.ol.interaction.Select({
          layers: [roadLineLayerRef.current], // 이 레이어의 피처만 선택 가능하도록 지정
          style: (feature) => { // <-- 여기! feature 매개변수를 받습니다.
            return new window.ol.style.Style({
              stroke: new window.ol.style.Stroke({
                color: 'rgba(255, 255, 0, 1.0)', // 노란색으로 하이라이트
                width: 5, // 두께를 더 두껍게
              }),
              text: new window.ol.style.Text({
                font: 'bold 16px sans-serif',
                // this.feature 대신 매개변수로 받은 feature를 사용합니다.
                // 그리고 RN_IDX 속성이 없으면 '대전광역시'를 기본값으로 사용합니다.
                text: feature.get('RN_IDX'),
                fill: new window.ol.style.Fill({ color: '#000000' }),
                stroke: new window.ol.style.Stroke({ color: '#FFFFFF', width: 3 })
              })
            });
          },
          hitTolerance: 2 // 클릭 정확도 (픽셀 단위), 이 값을 늘리면 클릭이 더 쉬워집니다.
        });
        vmapInstance.current.addInteraction(selectInteractionRef.current);

        // ======================== 3. 줌 레벨에 따른 레이어 가시성 제어 ========================
        // 줌 레벨 임계값 정의
        const HANGJEONGDONG_VISIBLE_ZOOM = 13; // 행정동 레이어가 보이기 시작하는 줌
        const POSTCODE_VISIBLE_ZOOM = 16;     // 우편번호 구역 레이어가 보이기 시작하는 줌

        const handleZoomChange = () => {
          setCurrentArea(null); // 초기화
          selectHangjeongdongLayerRef.current.getSource().clear(); // 선택된 행정동 초기화
          const currentZoom = vmapInstance.current.getView().getZoom();
          
          if (currentZoom >= POSTCODE_VISIBLE_ZOOM) {
            postcodeAreaLayerRef.current.setVisible(true);
            hangjeongdongLayerRef.current.setVisible(false);
            daejeonOverallLayerRef.current.setVisible(false);
            // 우편번호 구역 줌 레벨에서 도로 라인과 Select 인터랙션 활성화
            if (roadLineLayerRef.current) {
              roadLineLayerRef.current.setVisible(true); // 도로 라인 레이어 활성화 (이 부분은 보통 moveToLocation에서 로드할 때 같이 켜지지만, 안전하게)
              if (selectInteractionRef.current) {
                selectInteractionRef.current.setActive(true); // Select 인터랙션 활성화
              }
            }
          } else if (currentZoom >= HANGJEONGDONG_VISIBLE_ZOOM) {
            postcodeAreaLayerRef.current.setVisible(false);
            // 행정동 줌 레벨에서는 행정동 구역 및 Select 인터랙션 활성화
            hangjeongdongLayerRef.current.setVisible(true);
            daejeonOverallLayerRef.current.setVisible(false);
            // 행정동 줌 레벨에서는 도로 라인 및 Select 인터랙션 비활성화/초기화
            if (roadLineLayerRef.current) {
              roadLineLayerRef.current.getSource().clear(); // 도로 데이터 제거
              roadLineLayerRef.current.setVisible(false);
            }
            if (selectInteractionRef.current) {
              selectInteractionRef.current.getFeatures().clear(); // 선택된 피처 초기화
              selectInteractionRef.current.setActive(false); // Select 인터랙션 비활성화
            }
          } else {
            postcodeAreaLayerRef.current.setVisible(false);
            hangjeongdongLayerRef.current.setVisible(false);
            daejeonOverallLayerRef.current.setVisible(true);
            // 대전 전체 줌 레벨에서는 도로 라인 및 Select 인터랙션 비활성화/초기화
            if (roadLineLayerRef.current) {
              roadLineLayerRef.current.getSource().clear(); // 도로 데이터 제거
              roadLineLayerRef.current.setVisible(false);
            }
            if (selectInteractionRef.current) {
              selectInteractionRef.current.getFeatures().clear(); // 선택된 피처 초기화
              selectInteractionRef.current.setActive(false); // Select 인터랙션 비활성화
            }
          }
        };

        vmapInstance.current.on('moveend', handleZoomChange);
        handleZoomChange(); // 초기 로드 시 가시성 설정

        selectInteractionRef.current.on('select', function (evt) {
          const selectedFeatures = evt.selected;
          const deselectedFeatures = evt.deselected;

          if (selectedFeatures.length > 0) {
            console.log('도로 라인 선택됨:', selectedFeatures[0].getId('RN_IDX') || selectedFeatures[0].get('RN_IDX') || 'No ID');
            const roadId = selectedFeatures[0].get('RN_IDX');
            
            setCurrentArea({road:{ROAD_ID:roadId}});
          }
          if (deselectedFeatures.length > 0) {
            console.log('도로 라인 선택 해제됨:', deselectedFeatures[0].getId() || deselectedFeatures[0].get('name') || 'No ID');
          }
        });

        vmapInstance.current.on('singleclick', function (evt) {

          //1. 클릭된 지점의 좌표 얻기 (EPSG:3857)
          const clickedCoordinate3857 = evt.coordinate;
          //2. EPSG:4326 (위도/경도)으로 변환
          const clickedCoordinate4326 = window.ol.proj.transform(clickedCoordinate3857, 'EPSG:3857', 'EPSG:4326');
          const lon = clickedCoordinate4326[0].toFixed(6); // 소수점 6자리까지
          const lat = clickedCoordinate4326[1].toFixed(6); // 소수점 6자리까지

          console.log(lon,lat);

          // getRoadNArea(lat, lon, apiUrl, Cookies.get('user'), login, setIsStampProcessActive);

          let clickedFeature = null;
          let clickedLayer = null;

          // 클릭된 픽셀에 있는 모든 피처를 확인합니다.
          vmapInstance.current.forEachFeatureAtPixel(evt.pixel, function (feature, layer) {
            clickedFeature = feature;
            clickedLayer = layer;
            return true; // 첫 번째 피처를 찾으면 중지
          });

          if (clickedFeature) {
            // 1. 행정동 구역 레이어의 피처가 클릭되었는지 확인
            const CTPRVN_CD = clickedFeature.get('CTPRVN_CD');
            if (CTPRVN_CD && clickedLayer === daejeonOverallLayerRef.current) {
              console.log('Clicked Postcode Area:', CTPRVN_CD);
              moveToLocation(null, 12, false,false);
              setCurrentArea(null);
              return; // 우편번호 구역 처리 후 종료
            }

            // 2. 행정동 구역 레이어의 피처가 클릭되었는지 확인
            const amdCd = clickedFeature.get('ADM_CD');
            if (amdCd && clickedLayer === hangjeongdongLayerRef.current) {
              console.log('Clicked Postcode Area:', amdCd);
              moveToLocation(amdCd, 15, false,true);
              return; // 우편번호 구역 처리 후 종료
            }


            // 3. 우편번호 구역 레이어의 피처가 클릭되었는지 확인
            const postcodeCd = clickedFeature.get('BAS_ID');
            if (postcodeCd && clickedLayer === postcodeAreaLayerRef.current) {
              moveToLocation(postcodeCd, 16, true, false);
              console.log("Clicked postcode area:", postcodeCd);
              return; // 우편번호 구역 처리 후 종료
            }

            console.log('Clicked an unhandled feature or layer.');
            // 그 외의 피처 클릭 시 도로 라인 숨기기 (예외 처리)
            if (roadLineLayerRef.current) {
              roadLineLayerRef.current.getSource().clear();
              roadLineLayerRef.current.setVisible(false);
            }

          } else {
            console.log('No feature clicked at this pixel.');
            // 아무것도 클릭되지 않았을 때 도로 라인 숨기기
            if (roadLineLayerRef.current) {
              roadLineLayerRef.current.getSource().clear();
              roadLineLayerRef.current.setVisible(false);
            }
          }
        });
      } else {
        console.log("VWorld API not ready, retrying...");
        setTimeout(checkVWorldReady, 100);
      }
    };

    checkVWorldReady();

    return () => {
      if (vmapInstance.current) {
        // 이벤트 리스너 제거 시, `handleZoomChange` 함수가 `useCallback`으로 감싸져 있으므로
        // 동일한 함수 참조를 사용하여 제거할 수 있습니다.
        vmapInstance.current.un('moveend', handleZoomChange);

        vmapInstance.current.setTarget(undefined);
        vmapInstance.current = null;
        daejeonOverallLayerRef.current = null;
        hangjeongdongLayerRef.current = null;
        postcodeAreaLayerRef.current = null; // 참조 정리 추가
        console.log("VWorld Map component unmounted and resources cleaned.");
      }
    };
  
  }
  
  useEffect(() => {
	  fn_init()
  }, []);

  // 팝업 열기/닫기
  const handleOpenMyStampPopup = () => {
    console.log('asdas');
    setIsMyStampPopupOpen(!isMyStampPopupOpen);
  };

  // 팝업 닫기
  const handleCloseMyStampPopup = () => {
    setIsMyStampPopupOpen(false);
  };
  
  //user쿠키없으면 로그인창으로
  // if (!Cookies.get('user')) {
  //   window.location.href = apiUrl+":80/login?redirect=" + apiUrl + ":5173";
  // }

  return (
    <div className="map-area">
      {/* 팝업 컴포넌트를 조건부 렌더링 */}
      {isMyStampPopupOpen && (
        <div className='myStampPopup'>
          <MyStampPopup
              onClose={handleCloseMyStampPopup}
          />
        </div>
      )}
      <div id="vmap" ref={mapRef}></div>
      {vmapInstance.current && <CategoryLayers
        ref={categoryLayersRef} 
        vmapInstance={vmapInstance.current}
        onMarkerClick={handleMarkerClick}
      />}

      <button onClick={handleOpenMyStampPopup} className='myStampPopupButton'>📝</button>
      

      <div className={`store-list-container ${isListPanelVisible ? 'open' : ''}`}>
        <ul id="store-list-ul">
            {/* stores 상태를 map으로 렌더링 */}
            {stores.length > 0 ? (
                stores.map((item, index) => (
                    <li key={index}
                        onClick={() => handleListItemClick(item)}
                    >
                        {/* 데이터 필드명에 맞춰 수정 */}
                        <div>
                          {item.STORE_NAME} <span style={{fontSize: "10px"}}>{item.STANDARD_INDUSTRY_NAME}</span>
                        </div>
                        <div>
                          {item.ROAD_ADDRESS}
                        </div>
                    </li>
                ))
            ) : (
                <li>가맹점 데이터가 없습니다.</li>
            )}
        </ul>
      </div>
      {/* {selectedFestival && !selectedCategoryMaker && (
        <div className={`festival-info-panel ${isPanelVisible ? 'visible' : ''}`}>
            <h3>{selectedFestival.name}</h3>
            <p><strong>주소:</strong> {selectedFestival.address}</p>
            <p><strong>기간:</strong> {selectedFestival.date}</p>
            <p><strong>상세 설명:</strong> {selectedFestival.details}</p>
            <button onClick={() => {
                setIsPanelVisible(false);
                // 애니메이션이 끝난 후 상태를 null로 변경
                setTimeout(() => setSelectedFestival(null), 300); 
            }}>닫기</button>
        </div>
      )} */}
      {selectedCategoryMaker && (
        <div className={`festival-info-panel ${isPanelVisible ? 'visible' : ''}`}>
          <h3>{selectedCategoryMaker.storeName}<span style={{fontSize: "10px"}}>{selectedCategoryMaker.category}</span></h3>
          <p><strong>주소:</strong> {selectedCategoryMaker.address}</p>
          <p><strong>지번 주소:</strong> {selectedCategoryMaker.jibunAddress}</p>
          {/* 매장 사진 - 임시 이미지가 추가된 부분 */}
          <div className={'image-container'}>
            {/* 임시 이미지를 넣어 디자인을 확인합니다. */}
            <img 
              src={selectedCategoryMaker.fileLocated ? selectedCategoryMaker.fileLocated : FALLBACK_IMAGE_URL}
              alt={`${selectedCategoryMaker.storeName} ${selectedCategoryMaker.fileLocated} 매장 사진`} 
              className={'store-image'}
            />
          </div>
          {/* 매장사진 들어감 * 매장 값 selectedCategoryMaker.fileLocated*/}
          <button onClick={() => {
              setIsPanelVisible(false);
              // 애니메이션이 끝난 후 상태를 null로 변경
              setTimeout(() => setSelectedCategoryMaker(null), 300);
          }}>닫기</button>
          <button onClick={UpdateStoreLike} className={`likeButton ${isLiked ? 'like' : ''}`}>
            관심
          </button>
        </div>
      )}
      <div className="map-overlay-controls-right">
	      <button id="homeBtn" className="map-control-btn" onClick={()=>{location.href = apiUrl}}>홈</button>
{/* 	        <form id="logoutForm" action="/logout" method="post" style="display: none;"></form>
	            <button id="logoutBtn" className="map-control-btn">로그아웃</button> */}
	      <button id="guideBtn" className="map-control-btn">이용안내</button>
	      {/* <button id="myBtn" className="map-control-btn" onClick={()=>{location.href = apiUrl+'/my/profile'}}>마이페이지</button> */}
	      <button id="myBtn" className="map-control-btn" onClick={()=>{location.href = apiUrl+':5173'}}>스탬프관리</button>  
	    </div>
      {/* 새로운 카테고리 버튼 그룹 */}
      <div className='category-button-group'>
        <button className={`category-btn ${stores.length > 0 && selectedCategory == 'like' ? 'selected' : ''}`} onClick={()=>{handleToggleStores('like')}}>관심가게</button>
        <button className={`category-btn ${stores.length > 0 && selectedCategory == 'apply' ? 'selected' : ''}`} onClick={()=>{handleToggleStores('apply')}}>가맹점</button>
        <button className={`category-btn ${stores.length > 0 && selectedCategory == 'rest' ? 'selected' : ''}`} onClick={()=>{handleToggleStores('rest')}}>음식점</button>
        <button className={`category-btn ${stores.length > 0 && selectedCategory == 'cafe' ? 'selected' : ''}`} onClick={()=>{handleToggleStores('cafe')}}>카페</button>
        {/* <button className="category-btn" onClick={handleToggleFestivals}>축제</button> */}
      </div>
        
      <div className="map-controls">
        <div className='btn-group'>
          <button className="dBTn dj" onClick={() => moveToLocation()}> 대전 전체 </button>
          <button className="dBTn me" onClick={handleMyLocation}> 내 위치 </button>
        </div>
        {/* 우편번호 클릭시에만 */}
        {currentArea && currentArea.area ? (
          <button className="stampBTn" onClick={handleStampInsert}>🗺️ 스탬프 찍기</button>
        ) : (<></>)}
      </div>
      <div>
        {currentArea ? (
          <div className="info-panel">
            {currentArea.amd ? (
              <div>
                <p><strong>행정동:</strong> {currentArea.amd.AMD_CD}</p>
                {/* <p><strong>동네 스탬프 진행률:</strong> {currentArea.amd.AMD_CD}</p> */}
              </div>
            ):(<p></p>)}
            {currentArea.area ? (
              <div>
                <p><strong>우편번호:</strong> {currentArea.area.AREA_ID}</p>
                <p><strong>카드 스탬프 진행률:</strong> {currentArea.area.PROGRESS}</p>
              </div>
            ):(<p></p>)}
            {currentArea.road ? (
              <div>
                <p><strong>도로명:</strong> {currentArea.road.ROAD_ID}</p>
                {/* <p><strong>스탬프 여부:</strong> {currentArea.road.ROAD_ID}</p> */}
              </div>
            ):(<p></p>)}
          </div>
        ) : ( 
          <div style={{display : 'none'}}>
            {/* <p><strong>전체 스탬프 진행률:</strong> {"대전"}</p> */}
          </div>
        )}
      </div>
    </div>
  );
}

export default VWorldMapComponent;