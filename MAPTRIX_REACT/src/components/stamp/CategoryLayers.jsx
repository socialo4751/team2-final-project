// src/components/CategoryLayers.jsx

import React, { useRef, useEffect, forwardRef, useImperativeHandle } from 'react';

const apiUrl = import.meta.env.VITE_API_URL;

const CategoryLayers = forwardRef(({ vmapInstance, onMarkerClick}, ref) => {
    const festivalLayerRef = useRef(null);
    const storeLayerRef = useRef(null);

    useEffect(() => {
        if (!vmapInstance) return;

        // 2. 축제 레이어 초기화
        festivalLayerRef.current = new window.ol.layer.Vector({
            source: new window.ol.source.Vector(),
            style: new window.ol.style.Style({
                image: new window.ol.style.Circle({
                    radius: 8,
                    fill: new window.ol.style.Fill({ color: 'rgba(0, 162, 255, 0.7)' }),
                    stroke: new window.ol.style.Stroke({ color: '#fff', width: 2 })
                })
            }),
            visible: false,
        });
        vmapInstance.addLayer(festivalLayerRef.current);

        // 3. 가맹점 레이어 초기화
        storeLayerRef.current = new window.ol.layer.Vector({
            source: new window.ol.source.Vector(),
            style: new window.ol.style.Style({
                image: new window.ol.style.Circle({
                    radius: 8,
                    fill: new window.ol.style.Fill({ color: 'rgba(0, 128, 0, 0.7)' }),
                    stroke: new window.ol.style.Stroke({ color: '#fff', width: 2 })
                })
            }),
            visible: false,
        });
        vmapInstance.addLayer(storeLayerRef.current);

        const handleMapClick = (event) => {
            vmapInstance.forEachFeatureAtPixel(event.pixel, (feature, layer) => {
                if (layer === festivalLayerRef.current) {
                    const info = {
                        type : 'fes',
                        name: feature.get('name'),
                        address: feature.get('address'),
                        details: feature.get('details'),
                        date: feature.get('date'),
                    };
                    // props로 전달받은 콜백 함수를 호출
                    onMarkerClick(info);
                }

                if (layer === storeLayerRef.current) {

                    console.log(feature);

                    const info = {
                        type : 'category',
                        storeName: feature.get('STORE_NAME'),
                        status: feature.get('status'),
                        category : feature.get('STANDARD_INDUSTRY_NAME'),
                        storeId: feature.get('STORE_ID'),
                        storeLike: feature.get('STORE_LIKE'),
                        applyStatus: feature.get('APPLY_STATUS'),
                        address: feature.get('ROAD_ADDRESS'),
                        jibunAddress: feature.get('JIBUN_ADDRESS'),
                        fileLocated: feature.get('FILE_LOCATED'),
                    };
                    // props로 전달받은 콜백 함수를 호출
                    onMarkerClick(info);
                }
            });
        };

        vmapInstance.on('click', handleMapClick);

        return () => {
            if (vmapInstance) {
                vmapInstance.removeLayer(myInterestLayerRef.current);
                vmapInstance.removeLayer(festivalLayerRef.current);
                vmapInstance.removeLayer(storeLayerRef.current);
                vmapInstance.un('click', handleMapClick);
            }
        };
    }, [vmapInstance]);

    useImperativeHandle(ref, () => ({
        toggleFestivals: () => { // async 키워드를 제거
            const festivalLayer = festivalLayerRef.current;
            if (!festivalLayer) return;

            if (festivalLayer.getVisible()) {
                festivalLayer.setVisible(false);
                festivalLayer.getSource().clear();
            } else {
                // 현재 보이지 않으면 데이터를 불러와서 표시
                const data = {
                    items: [
                        { "name": "대전 0시 축제", "address": "대전광역시 중구 중앙로 일원", "lon": 127.4265, "lat": 36.3275, "details": "과거, 현재, 미래를 테마로 대전역부터 옛 충남도청까지 중앙로 1km 구간에서 열리는 시간여행 축제입니다.", "date": "2025년 8월 8일(금) ~ 8월 16일(토)" },
                        { "name": "유성온천문화축제", "address": "대전광역시 유성구 온천로 일원, 계룡스파텔 광장", "lon": 127.3488, "lat": 36.3537, "details": "천연 온천수와 다양한 문화 행사를 결합한 축제로, 온천 체험과 공연, 전시 등을 즐길 수 있습니다.", "date": "2025년 5월 2일(금) ~ 5월 4일(일)" },
                        { "name": "대청호 벚꽃축제", "address": "대전광역시 동구 신상동 282 (벚꽃한터 및 충암누리길 일원)", "lon": 127.4789, "lat": 36.3768, "details": "대청호 주변의 아름다운 벚꽃길을 배경으로 열리는 축제로, 다양한 체험 프로그램과 공연이 진행됩니다.", "date": "2025년 3월 28일(금) ~ 4월 6일(일)" },
                        { "name": "대전사이언스페스티벌 (대한민국 과학축제)", "address": "대전 엑스포 시민광장, 엑스포과학공원 일원", "lon": 127.3878, "lat": 36.3742, "details": "과학도시 대전의 위상을 보여주는 축제로, 과학 체험과 전시, 공연 등을 통해 과학을 재미있게 배울 수 있습니다.", "date": "2025년 4월 16일(수) ~ 4월 20일(일)" },
                        { "name": "힙합 하이라이즈 대전 페스티벌", "address": "대전광역시 중구 중앙로 141 (NC백화점 앞 메인무대)", "lon": 127.4257, "lat": 36.3283, "details": "힙합을 주제로 한 음악 축제로, 유명 힙합 아티스트들의 공연과 다양한 이벤트가 열립니다.", "date": "2025년 8월 12일(화)" },
                        { "name": "계족산 맨발축제", "address": "대전광역시 대덕구 계족산 황톳길", "lon": 127.469, "lat": 36.3888, "details": "맨발로 황톳길을 걷는 이색적인 축제로, 맑은 공기와 함께 맨발 걷기의 즐거움을 느낄 수 있습니다.", "date": "2025년 5월 11일(일)" },
                        { "name": "대전 빵 축제", "address": "대전역 광장", "lon": 127.434, "lat": 36.3308, "details": "'빵의 도시 대전'을 알리는 축제로, 지역 유명 빵집들의 다양한 빵을 맛볼 수 있는 행사입니다.", "date": "2025년 10월 18일(토) ~ 10월 19일(일)" },
                        { "name": "내인생의 한방축제", "address": "대전광역시 동구 동대전로 159 (대전역 동광장 인근)", "lon": 127.4361, "lat": 36.3323, "details": "한방을 주제로 한 건강 축제로, 한방 체험 부스와 한약재 전시, 건강 상담 등을 제공합니다.", "date": "2025년 8월 8일(금) ~ 8월 16일(토)" },
                        { "name": "대전 물총 대전", "address": "대전광역시 중구 으능정이 문화거리 일원", "lon": 127.4277, "lat": 36.3297, "details": "더운 여름, 물총 싸움을 비롯해 다양한 공연과 이벤트를 즐길 수 있는 시원한 축제입니다.", "date": "2025년 개최 정보 미확인" },
                        { "name": "갑천 문화제", "address": "대전광역시 서구 갑천 일원 (갑천 둔산대교 하상공원)", "lon": 127.3752, "lat": 36.3547, "details": "갑천을 중심으로 전통문화와 선사문화를 체험할 수 있는 행사로, 다양한 볼거리와 즐길 거리를 제공합니다.", "date": "2025년 개최 정보 미확인" }
                    ]
                };

                const features = data.items.map(item => {
                    const point = new window.ol.geom.Point(window.ol.proj.fromLonLat([item.lon, item.lat]));
                    
                    // Feature에 축제 정보를 속성으로 추가
                    return new window.ol.Feature({
                        geometry: point,
                        name: item.name,
                        address: item.address,
                        details: item.details,
                        date: item.date
                    });
                });
                
                festivalLayer.getSource().addFeatures(features);
                festivalLayer.setVisible(true); // 데이터를 추가한 후 가시성을 true로 설정
            }
        },
        toggleStores: async (str,selectedCategory) => {
            const storeLayer = storeLayerRef.current;
            if (!storeLayer) return;

            if (storeLayer.getVisible() && str == selectedCategory) {
                storeLayer.setVisible(false);
                storeLayer.getSource().clear();
            } else {
                try {
                    const center = vmapInstance.getView().getCenter();
                    
                    console.log("toggleStores1",center)

                    console.log(center[1]-300)
                    console.log(center[1]+300)

                    let latrr = center[1]+300;

                    const moved = [center[0], center[1]+300]; // y축 -300m → 아래쪽으로 300m 이동
                    const transformedCoord = window.ol.proj.transform(moved, 'EPSG:3857', 'EPSG:4326');
                    
                    console.log(center[1])
                    
                    console.log(transformedCoord);


                    const lon = transformedCoord[0];
                    const lat = transformedCoord[1];
                    const params = new URLSearchParams({
                        lon: lon,
                        lat: lat
                    });

                    if(str == 'apply'){
                       params.set('applyStatus', '승인');
                    }

                    if(str == 'like'){
                       params.set('likeStatus', 'Y');
                    }

                    if(str == 'rest'){
                       params.set('categoryCode', 'I56111');
                       params.set('adminBizName', '식당');
                    }

                    if(str == 'cafe'){
                       params.set('categoryCode', 'I56221');
                       params.set('adminBizName', '카페');
                    }

                    const response = await fetch(`${apiUrl}/attraction/select-store?${params.toString()}`, {
                        method: 'GET',
                        credentials: 'include',
                    });
                    const data = await response.json();
                    
                    //현재 선택한 마커에 대한 마커디자인
                    const firstFeatureStyle = new window.ol.style.Style({
                        image: new window.ol.style.Circle({
                            radius: 9, // 첫 번째 포인트의 반지름을 크게 설정
                            fill: new window.ol.style.Fill({
                            color: 'rgba(0, 240, 168, 0.7)'
                            }), // 색상을 빨간색으로 변경
                            stroke: new window.ol.style.Stroke({
                            color: '#fff',
                            width: 2
                            })
                        })
                    });

                    const features = data.map((item, idx) => {
                        const point = new window.ol.geom.Point(window.ol.proj.fromLonLat([item.LONGITUDE, item.LATITUDE]));
                        
                        const feature = new window.ol.Feature({
                            geometry: point,
                            ...item
                        });

                        if (idx === 0) {
                            // 미리 정의한 스타일을 이 Feature에 적용
                            //목록에 첫번째찍히는데 다르게 보임
                            feature.setStyle(firstFeatureStyle);
                        }

                        return feature;
                    });
                    
                    storeLayer.getSource().clear();
                    storeLayer.getSource().addFeatures(features);
                    storeLayer.setVisible(true);

                    return data;

                } catch (error) {
                    console.error("Failed to load store data:", error);
                }
            }
        },
        onStoreLikeAfter: async (str) => {
            try {
                const foodLayer = storeLayerRef.current;
                //좌표가져오기
                const center = vmapInstance.getView().getCenter();
                const transformedCoord = window.ol.proj.transform(center, 'EPSG:3857', 'EPSG:4326');
                const lon = transformedCoord[0];
                const lat = transformedCoord[1];

                const params = new URLSearchParams({
                    lon: lon,
                    lat: lat
                });

                if(str == 'apply'){
                    params.set('applyStatus', '승인');
                }

                if(str == 'like'){
                    params.set('likeStatus', 'Y');
                }

                if(str == 'rest'){
                    params.set('categoryCode', 'I56111');
                }

                if(str == 'cafe'){
                    params.set('categoryCode', 'I56221');
                }

                const response = await fetch(`${apiUrl}/attraction/select-store?${params.toString()}`, {
                    method: 'GET',
                    credentials: 'include',
                });
                const data = await response.json();

                const features = data.map(item => {
                    const point = new window.ol.geom.Point(window.ol.proj.fromLonLat([item.LONGITUDE, item.LATITUDE]));
                    return new window.ol.Feature({ 
                        geometry: point,
                        storeLike: item.STORE_LIKE,
                        storeId: item.STORE_ID,
                        storeName: item.STORE_NAME,
                        category : item.STANDARD_INDUSTRY_NAME,
                        address: item.ROAD_ADDRESS, // 도로명 주소를 사용
                        jibunAddress: item.JIBUN_ADDRESS, // 지번 주소도 포함
                        mainIndustryName: item.MAIN_INDUSTRY_NAME,
                        subIndustryName: item.SUB_INDUSTRY_NAME,
                        standardIndustryName: item.STANDARD_INDUSTRY_NAME,
                        legalDongName: item.LEGAL_DONG_NAME,
                        adminDongName: item.ADMIN_DONG_NAME,
                        sigunguName: item.SIGUNGU_NAME,
                        sidoName: item.SIDO_NAME,
                    });
                });
                foodLayer.getSource().clear();
                foodLayer.getSource().addFeatures(features);
                foodLayer.setVisible(true);

                return data;
            } catch (error) {
                console.error("Failed to load store data:", error);
            }
        },
    }));

    return null;
});

export default CategoryLayers;