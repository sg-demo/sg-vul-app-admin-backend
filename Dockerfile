# Service: admin-backend
# Owner: team-platform
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/admin-backend.jar /opt/app/admin-backend.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/admin-backend.jar"]
