// mapFunctions.js
import Swal from 'sweetalert2';
import 'sweetalert2/dist/sweetalert2.min.css';

const apiUrl = import.meta.env.VITE_API_URL;

// VWorldMapComponent.jsx 파일에서 복사해 온 AndroidInterface 객체를 이곳에 정의합니다.
const AndroidInterface = window.AndroidInterface || {
  startContinuousGPS: () => console.log("Mock: startContinuousGPS called"),
  stopContinuousGPS: () => console.log("Mock: stopContinuousGPS called"),
  startSingleGPS: () => console.log("Mock: startSingleGPS called"),
};

let currentPostCd = '';



/**
 * Creates and animates a coin explosion effect on the screen.
 * This function should be called right before a success message.
 */
const showCoinExplosion = () => {
  const container = document.body;
  const numCoins = 40;
  const GRAVITY = 0.4;
  const coins = [];
  
  // SweetAlert2의 중앙 위치를 기준으로 폭발 시작
  const startX = window.innerWidth / 2;
  const startY = window.innerHeight / 2;
  
  const maxInitialVelocity = 10;

  for (let i = 0; i < numCoins; i++) {
    const coinElement = document.createElement('div');
    coinElement.classList.add('coin');
    container.appendChild(coinElement);

    const size = Math.random() * 10 + 10;
    coinElement.style.width = `${size}px`;
    coinElement.style.height = `${size}px`;
    
    // 코인 위치를 화면 중앙으로 고정 (position: fixed)
    coinElement.style.left = `${startX}px`;
    coinElement.style.top = `${startY}px`;
    
    // 초기 투명도 설정
    coinElement.style.opacity = '1';

    const angle = Math.random() * Math.PI * 2;
    const initialVelocity = Math.random() * maxInitialVelocity;
    const vx = Math.cos(angle) * initialVelocity;
    const vy = Math.sin(angle) * initialVelocity - Math.random() * 8 - 3;

    const spinX = Math.random() * 8 - 4;
    const spinY = Math.random() * 8 - 4;
    const spinZ = Math.random() * 8 - 4;

    const coin = {
      element: coinElement,
      x: 0,
      y: 0,
      vx: vx,
      vy: vy,
      spinX: spinX,
      spinY: spinY,
      spinZ: spinZ,
      rotX: 0,
      rotY: 0,
      rotZ: 0
    };
    coins.push(coin);
  }

  function animate() {
    for (let i = coins.length - 1; i >= 0; i--) {
      const coin = coins[i];
      coin.vy += GRAVITY;
      coin.x += coin.vx;
      coin.y += coin.vy;
      coin.rotX += coin.spinX;
      coin.rotY += coin.spinY;
      coin.rotZ += coin.spinZ;

      // `position: fixed`를 사용하므로, `translate`로만 위치 이동
      coin.element.style.transform = `
        translate(${coin.x}px, ${coin.y}px)
        rotateX(${coin.rotX}deg)
        rotateY(${coin.rotY}deg)
        rotateZ(${coin.rotZ}deg)
      `;

      if (coin.y > window.innerHeight) {
        coin.element.remove();
        coins.splice(i, 1);
      }
    }

    if (coins.length > 0) {
      requestAnimationFrame(animate);
    }
  }

  animate();
};


// getRoadNArea 함수는 API 호출과 SweetAlert2를 사용하므로 async/await를 사용합니다.
export const getRoadNArea = async (lat, lon, apiUrl, user, login, setIsStampProcessActive) => {
  if (!user) {
    Swal.fire({
      title: '스탬프 찍기',
      text: '로그인이 필요합니다.',
      icon: 'warning',
      confirmButtonText: '로그인',
      cancelButtonText: '취소',
      showCancelButton: true
    }).then((result) => {
      if (result.isConfirmed) {
        login();
      }
    });
    return;
  }

  const map = { lat, lon };
  try {
    const res = await fetch(`${apiUrl}/attraction/check-area`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      credentials: 'include',
      body: JSON.stringify(map)
    });

    const road = await res.json();

    if (road.result) {
          fetch(`${apiUrl}/attraction/insert-stamp`, {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json'
            },
            credentials: 'include',
            body: JSON.stringify({ roadId: road.road, areaId: currentPostCd, userId: user })
          }).then(async (res) => {
            const json = await res.json();
            console.log("스탬프 등록 응답:", json);
            if (json.status) {
              if(json.complete){
                showCoinExplosion();
                Swal.fire({
                  title: '스탬프 완성!',
                  html: `
                    <h1>💰</h1>
                    <p>${road.road} 등록을 마지막으로 ${currentPostCd} 카드 스탬프가 완성되었습니다!</p>
                  `,
                  confirmButtonText: '확인'
                });
              }else{
                Swal.fire({
                  title: '스탬프 등록 성공',
                  text: `${road.road}`,
                  icon: 'success'
                });
              }
            } else if (!json.status) {
              Swal.fire({
                title: '스탬프 등록 실패',
                text: json.msg,
                icon: 'error'
              });
            } else {
              Swal.fire({
                title: '로그인을 해주세요',
                icon: 'error'
              }).then(() => {
                login();
              });
            }
            setIsStampProcessActive(false);
          });
    } else {
      Swal.fire({
        title: '도로 및 지역 정보',
        text: `해당하는 도로명이 없는 곳 입니다.`,
        icon: 'info'
      });
      setIsStampProcessActive(false);
    }
  } catch (error) {
    console.error("Error in getRoadNArea:", error);
    Swal.fire({
      title: '오류 발생',
      text: '스탬프 등록 중 오류가 발생했습니다.',
      icon: 'error'
    });
    setIsStampProcessActive(false);
  }
};

export const stampInsert = async(setIsStampProcessActive,cd) => {
  currentPostCd = cd;
  if (window.AndroidInterface&&AndroidInterface) {
    setIsStampProcessActive(true);
    AndroidInterface.startSingleGPS();
  } else {



    const map = { lon : 127.408967, lat : 36.325310 };
    try {
      const res = await fetch(`${apiUrl}/attraction/check-area`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify(map)
      });

      const road = await res.json();

      if (road.result) {
            fetch(`${apiUrl}/attraction/insert-stamp`, {
              method: 'POST',
              headers: {
                'Content-Type': 'application/json'
              },
              credentials: 'include',
              body: JSON.stringify({ roadId: road.road, areaId: currentPostCd})
            }).then(async (res) => {
              const json = await res.json();
              if (json.status) {
                if(json.complete){
                  showCoinExplosion();
                  Swal.fire({
                    title: '스탬프 완성!',
                    html: `
                      <h1 style="font-size: 80px; margin: 0; padding: 0;">💰</h1>
                      <p>${road.road} 등록을 마지막으로 ${currentPostCd} 카드 스탬프가 완성되었습니다!</p>
                    `,
                    confirmButtonText: '확인'
                  });
                }else{
                  Swal.fire({
                    title: '스탬프 등록 성공',
                    text: `${road.road}`,
                    icon: 'success'
                  });
                }
              } else if (!json.status) {
                Swal.fire({
                  title: '스탬프 등록 실패',
                  text: json.msg,
                  icon: 'error'
                });
              } else {
                Swal.fire({
                  title: '로그인을 해주세요',
                  icon: 'error'
                }).then(() => {
                  login();
                });
              }
              setIsStampProcessActive(false);
            });
      } else {
        Swal.fire({
          title: '도로 및 지역 정보',
          text: `해당하는 도로명이 없는 곳 입니다.`,
          icon: 'info'
        });
        setIsStampProcessActive(false);
      }
    } catch (error) {
      console.error("Error in getRoadNArea:", error);
      Swal.fire({
        title: '오류 발생',
        text: '스탬프 등록 중 오류가 발생했습니다.',
        icon: 'error'
      });
      setIsStampProcessActive(false);
    }
  }



};

export const myLocation = (setCurrentLocation, currentLocationRef, moveToLocation, drawMyLocationMarker) => {
  if (window.AndroidInterface&&AndroidInterface) {
    AndroidInterface.startSingleGPS();
  } else if (navigator.geolocation) {
    navigator.geolocation.getCurrentPosition(
      (position) => {
        const { latitude, longitude } = position.coords;
        const coord = [longitude, latitude];
        setCurrentLocation(coord);
        currentLocationRef.current = coord;
        moveToLocation('DaejeonOnMe', 16, false, false);
        drawMyLocationMarker(coord);
      },
      (error) => {
        Swal.fire({
          title: '위치 정보 오류',
          text: '위치를 가져오지 못했습니다: ' + error.message,
          icon: 'error'
        });
      },
      {
        enableHighAccuracy: true,
        timeout: 10000
      }
    );
  } else {
    Swal.fire({
      title: '위치 정보 오류',
      text: '안드로이드 브릿지 또는 위치 정보가 지원되지 않습니다.',
      icon: 'error'
    });
  }
};