# Stage 1: Build Angular Application
FROM node:18-alpine AS build
WORKDIR /app

COPY package.json ./
RUN npm install --no-audit --no-fund --prefer-offline

COPY . .
RUN npm run build

# Stage 2: Serve using Nginx
FROM nginx:alpine

# Nginx default port-ஐ 80-ல் இருந்து 7070-க்கு மாற்றுதல்
RUN sed -i 's/listen       80;/listen       7070;/g' /etc/nginx/conf.d/default.conf

# Angular output folder-ஐ Nginx-க்கு copy செய்தல்
COPY --from=build /app/dist/thaneer-rental /usr/share/nginx/html

# Port 7070-ஐ expose செய்தல்
EXPOSE 7070

CMD ["nginx", "-g", "daemon off;"]
