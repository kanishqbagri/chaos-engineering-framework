FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/chaos-core-1.0.0.jar app.jar

EXPOSE 8086

CMD ["java", "-jar", "app.jar"]
