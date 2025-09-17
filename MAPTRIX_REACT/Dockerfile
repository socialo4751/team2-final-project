# 1단계: 빌드 스테이지
# Node.js 20 버전 사용 (이전 오류 해결 목적)
FROM node:20-alpine AS builder

# 작업 디렉토리 설정
WORKDIR /app

# 의존성 설치
COPY package*.json ./
RUN npm install

# 소스 코드 복사
COPY . .

# 프로덕션 빌드 실행
RUN npm run build


# 2단계: 실행 스테이지
FROM nginx:stable-alpine

# 빌드 결과물(dist 폴더)을 Nginx 웹 서버의 기본 경로로 복사합니다.
# 빌드가 성공적으로 dist 폴더를 생성했다면, 이 명령어는 성공해야 합니다.
COPY --from=builder /app/dist /usr/share/nginx/html

# Nginx 설정 파일 복사
# 3000번 포트 설정을 위해 nginx.conf 파일이 필요합니다.
COPY ./nginx.conf /etc/nginx/conf.d/default.conf

# 3000번 포트 노출
EXPOSE 3000

# Nginx 시작 명령어
CMD ["nginx", "-g", "daemon off;"]