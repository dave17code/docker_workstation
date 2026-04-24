# 1. 가볍고 빠른 웹 서버용 NGINX Alpine 이미지를 기반으로 시작합니다.
FROM nginx:alpine

# 2. 이미지에 대한 설명을 작성합니다.
LABEL description="나만의 워크스테이션 커스텀 웹 서버"

# 3. 내 컴퓨터(호스트)의 src 폴더 안의 모든 파일을 컨테이너 안의 NGINX가 화면에 띄워주는 기본 폴더로 복사합니다.
COPY ./src/ /usr/share/nginx/html/

# 4. 컨테이너가 실행될 때 80번 포트를 열어두겠다고 명시합니다.
EXPOSE 80