# Service: admin-backend
# Owner: team-platform
# Image: registry.sg-vul-app.example/admin-backend
FROM amazoncorretto:11
LABEL org.opencontainers.image.title="admin-backend"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/admin-backend.jar /opt/app/admin-backend.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/admin-backend.jar"]
