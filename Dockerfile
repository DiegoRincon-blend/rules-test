# ==========================================
# Etapa 1: Compilación de la aplicación
# ==========================================
FROM maven:3.8.8-eclipse-temurin-17-alpine AS builder
WORKDIR /app

# Copiamos el archivo de configuración de dependencias
COPY pom.xml .

# Descargamos dependencias en caché (para acelerar compilaciones futuras)
RUN mvn dependency:go-offline -B

# Copiamos el código fuente de la aplicación
COPY src ./src

# Compilamos y empaquetamos el JAR omitiendo pruebas unitarias
RUN mvn clean package -DskipTests

# ==========================================
# Etapa 2: Imagen de ejecución (ligera y segura)
# ==========================================
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copiamos el archivo JAR compilado desde la etapa builder
COPY --from=builder /app/target/*.jar app.jar

# Exponemos el puerto por defecto de Spring Boot
EXPOSE 8080

# Configuraciones cruciales para entornos con recursos limitados (Fargate 0.25 vCPU, 1 GB RAM):
# 1. -XX:MaxRAMPercentage=70.0: Asigna máximo el 70% de la RAM del contenedor para el Heap (unos 700MB).
#    Esto deja el 30% restante (300MB) libre para Metaspace, Hilos del JVM y overhead del sistema, 
#    evitando que el OOM-Killer de AWS Fargate / Docker mate el contenedor.
# 2. -XX:+UseSerialGC: Optimizado para contenedores de 1 sola vCPU o fracción (como 0.25 vCPU).
#    G1GC (el GC por defecto) está diseñado para múltiples cores y consume más CPU/RAM de overhead.
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=70.0", "-XX:+UseSerialGC", "-jar", "app.jar"]
