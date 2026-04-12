FROM maven:3.8.1-jdk-8-slim as builder

WORKDIR /app
COPY pom.xml .
COPY src ./src

RUN mvn package -DskipTests

FROM eclipse-temurin:8-jre

WORKDIR /app

COPY --from=builder /app/target/sql-father-backend-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8102

ENTRYPOINT ["java", "-jar", "app.jar", "--spring.profiles.active=prod"]
