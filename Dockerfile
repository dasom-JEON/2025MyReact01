# 1단계: Node로 빌드
FROM node:20-alpine AS build

WORKDIR /app

# 먼저 package 파일만 복사해서 캐시 활용
COPY package*.json ./

# npm 설치 (dev 의존성 포함)
RUN npm install

# 전체 복사
COPY . .

# 🧩 react-scripts 실행권한 추가
RUN chmod +x node_modules/.bin/react-scripts

# 빌드 실행
RUN npm run build

# 2단계: Nginx 정적 파일 서비스용
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]