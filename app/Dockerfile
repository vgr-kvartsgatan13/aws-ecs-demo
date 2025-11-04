# ===========================
# 1️⃣ Bygg fas - Maven + Node
# ===========================
FROM maven:3.9.9-eclipse-temurin-17 AS build

# Ställ in arbetskatalog
WORKDIR /app

# Kopiera allt
COPY . .

# Bygg hela appen (backend + Angular via frontend-maven-plugin)
RUN mvn -B clean package -DskipTests

# ===========================
# 2️⃣ Kör fas - Spring Boot
# ===========================
FROM eclipse-temurin:17-jre-alpine

# Arbetskatalog i container
WORKDIR /app

# Kopiera JAR från byggfasen
COPY --from=build /app/target/*.jar app.jar

# Exponera porten som Spring Boot kör på
EXPOSE 8080

# Startkommando
ENTRYPOINT ["java", "-jar", "/app/app.jar"]

