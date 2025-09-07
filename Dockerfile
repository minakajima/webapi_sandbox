# Use an official OpenJDK runtime as a parent image
FROM openjdk:17-jdk-slim

# Set the working directory
WORKDIR /app

# Copy the fat jar into the container
COPY target/*.jar app.jar

# Run the jar file
ENTRYPOINT ["java","-jar","app.jar"]