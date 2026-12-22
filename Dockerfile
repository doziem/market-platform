FROM maven:3.9.9-eclipse-temurin-21-alpine AS build

WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -B -ntp -DskipTests package

FROM eclipse-temurin:21-jre-alpine

WORKDIR /app
RUN addgroup -S spring && adduser -S spring -G spring
COPY --from=build --chown=spring:spring /workspace/target/market-platform-0.0.1-SNAPSHOT.jar /app/app.jar

USER spring
EXPOSE 6000
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
