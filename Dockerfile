# Stage 1: Build Angular
FROM node:18-alpine AS build

# Build speed & memory optimization
ENV NODE_OPTIONS="--max-old-space-size=1024"
WORKDIR /app

# package files-ஐ மட்டும் copy செய்கிறோம்
COPY package.json package-lock.json* ./

# Network timeouts மற்றும் clean install (மிக வேகமாக நடக்கும்)
RUN npm config set fetch-retry-maxtimeout 30000 && \
    npm config set fetch-retry-mintimeout 2000 && \
    npm config set registry https://registry.npmjs.org/ && \
    npm ci --no-audit --no-fund --loglevel=error || \
    npm install --no-audit --no-fund --legacy-peer-deps --loglevel=error

# Source files-ஐ மட்டும் copy செய்கிறோம்
COPY src ./src
COPY angular.json tsconfig.json tsconfig.app.json ./

# Angular Build
RUN npm run build

# Stage 2: Nginx Serve
FROM nginx:alpine

# Port 80-ஐ 7070 ஆக மாற்றுதல்
RUN sed -i 's/listen       80;/listen       7070;/g' /etc/nginx/conf.d/default.conf

# Build output-ஐ copy செய்தல்
COPY --from=build /app/dist/thaneer-rental /usr/share/nginx/html

EXPOSE 7070
CMD ["nginx", "-g", "daemon off;"]
