FROM eclipse-temurin:21-jre
WORKDIR /app
#Cpoy files from the target folder to the container
COPY target/java-maven-docker-1.0.0.jar app.jar
EXPOSE 8080
CMD ["java","-jar","app.jar;"]