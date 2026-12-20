FROM maven:3.9-eclipse-temurin-11 AS build
WORKDIR /project
COPY pom.xml ./
COPY src ./src
RUN mvn -B -ntp clean package

FROM eclipse-temurin:11-jre
WORKDIR /app
COPY --from=build /project/target/*.jar /app/app.jar
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
