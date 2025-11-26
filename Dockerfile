# ==========================
# 🧱 Etapa 1: Build con Maven
# ==========================
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copiar solo pom.xml primero (para cachear dependencias)
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Copiar el código fuente
COPY src ./src

# Compilar
RUN mvn -B clean package -DskipTests


# ==========================
# 🚀 Etapa 2: Imagen final
# ==========================
FROM eclipse-temurin:21-jdk
WORKDIR /app

# Copiar el jar compilado
COPY --from=build /app/target/*.jar app.jar

# Puerto del microservicio (cámbialo según tu caso)
EXPOSE 8085

# Ejecutar el microservicio
ENTRYPOINT ["java", "-jar", "app.jar"]