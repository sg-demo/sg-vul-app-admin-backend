# Service: admin-backend
# Owner: team-platform
# Image: registry.sg-vul-app.example/admin-backend
ARG APP_VERSION=4.4.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM node:20
LABEL org.opencontainers.image.title="admin-backend-web"
ENV NODE_ENV=production
WORKDIR /srv/web
COPY web/package.json web/package-lock.json ./
RUN npm ci --omit=dev
COPY web/ ./
EXPOSE 3000
CMD ["node","server.js"]
