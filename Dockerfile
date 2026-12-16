FROM eclipse-temurin:11-jre-jammy
WORKDIR /app
COPY target/demo1-0.0.1-SNAPSHOT.jar demo1-0.0.1-SNAPSHOT.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "demo1-0.0.1-SNAPSHOT.jar"]
