FROM node:22-bookworm-slim AS web-build
WORKDIR /build
ARG VITE_ENTRY=delivery
ENV VITE_ENTRY=${VITE_ENTRY}
COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

FROM maven:3.9-eclipse-temurin-21 AS api-build
WORKDIR /build
COPY backend/pom.xml ./
COPY backend/src/ ./src/
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre AS api
WORKDIR /app
COPY --from=api-build /build/target/yanwei-platform-*.jar ./app.jar
ENTRYPOINT ["java", "-jar", "/app/app.jar"]

FROM nginxinc/nginx-unprivileged:stable-alpine AS web
COPY deploy/ship/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=web-build /build/dist/ /usr/share/nginx/html/
