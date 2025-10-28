# Stage 1: build the jar with Maven
FROM eclipse-temurin:17-jdk-jammy AS build
WORKDIR /workspace

COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
RUN ["chmod", "+x", "./mvnw"]

COPY src ./src
RUN ./mvnw -DskipTests package

# Stage 2: run the jar
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

COPY --from=build /workspace/target/*.jar ./app.jar

EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
