# Tablet front end. Build context: this folder.
FROM node:16-bullseye-slim AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
# The address is built into the page, so it must be one the browser can open
ARG REACT_APP_BACKEND_WS=ws://127.0.0.1:8000/ws/sensors
ENV REACT_APP_BACKEND_WS=$REACT_APP_BACKEND_WS
RUN npm run build

FROM nginx:1.28
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
