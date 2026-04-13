FROM openjdk:17-jdk-slim
COPY target/microservice-helloworld.jar microservice-helloworld.jar
ENTRYPOINT ["java", "-jar", "/microservice-helloworld.jar"]