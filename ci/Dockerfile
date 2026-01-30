# Service: admin-backend
# Owner: team-platform
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/admin-backend
ARG APP_VERSION=4.4.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:17.0.8_7-jdk-focal
LABEL org.opencontainers.image.title="admin-backend-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
