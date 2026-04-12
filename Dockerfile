FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app
COPY pom.xml .
COPY src ./src

RUN mvn package -DskipTests

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=builder /app/target/sql-father-backend-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8102

ENTRYPOINT ["java", "-jar", "app.jar", "--spring.profiles.active=prod"]
