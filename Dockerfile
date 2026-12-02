# ===== Build =====
FROM maven:3.9.9-eclipse-temurin-17-alpine AS builder
WORKDIR /build

# Копіюємо pom-файли всіх модулів для кешування зовнішніх залежностей
COPY pom.xml .
COPY core/pom.xml core/pom.xml
COPY persistence/pom.xml persistence/pom.xml
COPY web/pom.xml web/pom.xml

RUN mvn dependency:resolve -B || true

# Копіюємо вихідний код модулів і пакуємо вебзастосунок
COPY core/src core/src
COPY persistence/src persistence/src
COPY web/src web/src

RUN mvn clean package -pl web -am -DskipTests -B

# ===== Runtime =====
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Створюємо системного користувача без root-прав
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Копіюємо зібраний виконуваний JAR-файл із першого етапу
COPY --from=builder /build/web/target/*.jar app.jar
RUN chown appuser:appgroup app.jar

USER appuser

EXPOSE 8080

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-Djava.security.egd=file:/dev/./urandom", "-jar", "app.jar"]