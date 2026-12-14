# Stage 1: Build Angular Application (Using Debian Slim for full Node compatibility)
FROM node:18-slim AS build
WORKDIR /app

# Node process memory-ஐ 1024MB ஆகக் கட்டுப்படுத்துதல் (Jenkins server RAM Crash ஆகாமல் தடுக்க)
ENV NODE_OPTIONS="--max-old-space-size=1024"

# package files-ஐ மட்டும் copy செய்தல்
COPY package.json ./
# package-lock.json இருந்தால் அதையும் copy செய்கிறோம்
COPY package-lock.json* ./

# --legacy-peer-deps மற்றும் error logging மூலம் வேகமாகவும் பிழையின்றியும் install செய்தல்
RUN npm install --no-audit --no-fund --legacy-peer-deps --loglevel=error

# Source code மற்றும் configurations-ஐ மட்டும் copy செய்தல்
COPY src ./src
COPY angular.json tsconfig.json tsconfig.app.json ./

# Angular production build
RUN npm run build

# Stage 2: Serve using Nginx (Lightweight Production Server)
FROM nginx:alpine

# Nginx port 80-ல் இருந்து 7070-க்கு மாற்றுதல்
RUN sed -i 's/listen       80;/listen       7070;/g' /etc/nginx/conf.d/default.conf

# Build artifacts-ஐ Nginx-க்கு நகலெடுத்தல்
COPY --from=build /app/dist/thaneer-rental /usr/share/nginx/html

EXPOSE 7070
CMD ["nginx", "-g", "daemon off;"]
