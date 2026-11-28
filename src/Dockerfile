FROM eclipse-temurin:21-jre
WORKDIR /app
COPY target/java-maven-docker-1.0.0.jar app.jar
EXPOSE 8080
CMD ["java","-jar","app.jar;"]