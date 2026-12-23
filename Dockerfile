# Build stage: compile the jar with Maven
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q dependency:go-offline
COPY src ./src
RUN mvn -q package -DskipTests

# Run stage: only the JRE and the jar
FROM eclipse-temurin:17-jre
WORKDIR /app
RUN useradd --system --no-create-home ems
COPY --from=build /app/target/*.jar app.jar
USER ems
EXPOSE 8801
ENTRYPOINT ["java", "-jar", "app.jar"]
