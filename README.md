# microservice-helloworld

## Introduccion

Este repositorio contiene la implementacion de un microservicio basico desarrollado con Spring Boot, cuyo unico proposito es exponer un endpoint REST que retorna el mensaje `Hello, World!`. El proyecto fue construido como ejercicio practico para comprender los fundamentos de la arquitectura de microservicios, la contenedorizacion con Docker y el despliegue en entornos en la nube.

El desarrollo se llevo a cabo completamente en la nube utilizando GitHub Codespaces como entorno de desarrollo, Docker Hub como registro de imagenes y Killercoda como plataforma de ejecucion y pruebas. Esto permite que cualquier persona pueda replicar el proyecto sin necesidad de instalar herramientas localmente, mas alla de los prerrequisitos indicados en la siguiente seccion.

---

## Prerrequisitos

Antes de ejecutar el proyecto, asegurate de contar con las siguientes herramientas instaladas y configuradas:

**Java 17**
```bash
java -version
# java version "17.x.x"
```

**Apache Maven 3.8.6 o superior**
```bash
mvn -version
# Apache Maven 3.8.x
```

**Docker**
```bash
docker --version
# Docker version 24.x.x
```

**Git**
```bash
git --version
# git version 2.x.x
```

**Cuentas requeridas:**
- Cuenta activa en [GitHub](https://github.com) con acceso a GitHub Codespaces
- Cuenta activa en [Docker Hub](https://hub.docker.com)
- Cuenta en [Killercoda](https://killercoda.com) (opcional, para pruebas en entorno externo)

> Para usar GitHub Codespaces no se requiere instalacion local de Java, Maven ni Docker. El entorno de desarrollo es completamente remoto y se configura automaticamente con el archivo `.devcontainer/devcontainer.json` incluido en el repositorio.

---

## Instalacion

### Opcion A: Ejecucion en GitHub Codespaces (recomendada)

**1. Clonar y abrir el Codespace**

Desde la pagina principal del repositorio en GitHub, hacer clic en el boton `Code` y seleccionar `Create codespace on main`. El entorno se configurara automaticamente.

**2. Verificar el entorno**
```bash
java -version
mvn -version
docker --version
```

**3. Compilar el proyecto**
```bash
mvn clean package
```

**4. Ejecutar la aplicacion con Maven**
```bash
mvn spring-boot:run
```

**5. Verificar el endpoint**
```bash
curl http://localhost:8080/hello
# Respuesta esperada: Hello, World!
```

<!-- Imagen: captura del terminal con la respuesta Hello, World! -->
<img width="595" height="79" alt="image" src="https://github.com/user-attachments/assets/0755ec42-5a1f-4ed3-bf81-b86bd01b378d" />

---

### Opcion B: Ejecucion local

**1. Clonar el repositorio**
```bash
git clone https://github.com/<tu-usuario>/microservice-helloworld.git
cd microservice-helloworld
```

**2. Compilar el proyecto**
```bash
mvn clean package
```

**3. Ejecutar el JAR directamente**
```bash
java -jar target/microservice-helloworld.jar
```

**4. Verificar el endpoint**
```bash
curl http://localhost:8080/hello
# Respuesta esperada: Hello, World!
```

**5. Construir y ejecutar con Docker (opcional)**
```bash
docker build -t microservice-helloworld .
docker run -d -p 8080:8080 microservice-helloworld
curl http://localhost:8080/hello
```

---

## Entorno

### Estructura del proyecto

```
.
├── Dockerfile
├── pom.xml
├── .devcontainer/
│   └── devcontainer.json
├── src/main
│   │   ├── java/com/eci/arcn/microservice_helloworld
│   │   │                     ├── HelloWorldController.java
│   │   │                     └── MicroserviceHelloworldApplication.java
│   │   └── resources
│   │       └── application.properties
│   └── test/java/com/eci/arcn/microservice_helloworld
│                              └── MicroserviceHelloworldApplicationTests.java
└── README.md
```

---

### Paso a paso del taller

#### Paso 1: Configuracion del repositorio en GitHub

Se creo un nuevo repositorio en GitHub con el nombre `microservice-helloworld`, inicializado con un archivo README. Esto sirve como punto de partida para el versionamiento del proyecto.

---

#### Paso 2: Configuracion del entorno de desarrollo con GitHub Codespaces

Se creo el archivo `.devcontainer/devcontainer.json` con la configuracion necesaria para levantar un contenedor de desarrollo con Java 21, Maven 3.8.6 y Docker instalados automaticamente.

```json
{
    "name": "Java Dev Environment",
    "image": "mcr.microsoft.com/devcontainers/java:1-21",
    "features": {
        "ghcr.io/devcontainers/features/java:1": {
            "version": "none",
            "installMaven": "true",
            "mavenVersion": "3.8.6",
            "installGradle": "false"
        },
        "ghcr.io/devcontainers/features/docker-in-docker:1": {}
    },
    "customizations": {
        "vscode": {
            "extensions": [
                "vscjava.vscode-java-pack",
                "streetsidesoftware.code-spell-checker",
                "pivotal.vscode-spring-boot",
                "vmware.vscode-boot-dev-pack"
            ]
        }
    },
    "postCreateCommand": "mvn clean install"
}
```

---

#### Paso 3: Generacion del proyecto Spring Boot

Usando la extension Spring Boot Extension Pack en VS Code, se genero el proyecto a traves de [Spring Initializr: Create a Maven Project](https://start.spring.io/) con la siguiente configuracion:

- Language: Java
- Spring Boot: ultima version estable
- Group: `com.eci.arcn`
- Artifact: `microservice-helloworld`
- Packaging: Jar
- Java Version: 17
- Dependencia: Spring Web

---

#### Paso 4: Implementacion del controlador Hello World

Se creo la clase `HelloWorldController.java` con un endpoint GET en la ruta `/hello`:

```java
package com.eci.arcn.helloworld;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloWorldController {

    @GetMapping("/hello")
    public String hello() {
        return "Hello, World!";
    }
}
```

---

#### Paso 5: Construccion de la imagen Docker y publicacion en Docker Hub

Se creo el `Dockerfile` en la raiz del proyecto:

```dockerfile
FROM openjdk:17-jdk-slim
COPY target/microservice-helloworld.jar microservice-helloworld.jar
ENTRYPOINT ["java", "-jar", "/microservice-helloworld.jar"]
```

Se compilo el proyecto, se construyo la imagen y se publico en Docker Hub:

```bash
mvn clean package
docker build -t microservice-helloworld .
docker logout
docker login -u santiagogualdron
docker tag microservice-helloworld santiagogualdron/microservice-helloworld
docker push santiagogualdron/microservice-helloworld
```

<!-- Imagen: captura del docker push exitoso en el terminal -->
<img width="1600" height="615" alt="image" src="https://github.com/user-attachments/assets/0028a834-5672-4562-8432-efb1d28c8aea" />

<!-- Imagen: captura de la imagen publicada en Docker Hub -->
<img width="1600" height="740" alt="image" src="https://github.com/user-attachments/assets/9e9fccc1-3c07-4f06-8b06-acbd789756cd" />

---

#### Paso 6: Ejecucion local en github codespaces

Se accedio a la terminal de Github Codespaces para ejecutar localmente el proyecto:

```bash
docker run -d -p 8080:8080 santiagogualdron/microservice-helloworld
```

Se verifico el inicio de la aplicacion revisando los logs:

```bash
docker logs $(docker ps -lq)
# Buscar: Started MicroserviceHelloworldApplication in X seconds
```

Se probo el endpoint:

```bash
curl http://localhost:8080/hello
# Hello, World!
```

Finalmente, se accedio desde el navegador:

<!-- Imagen: captura del curl exitoso en local -->
<img width="595" height="79" alt="image" src="https://github.com/user-attachments/assets/aa9362af-b33f-4c5a-80bb-af13b2aaa769" />

---

## Construido con

- [Spring Boot](https://spring.io/projects/spring-boot) - Framework principal para el desarrollo del microservicio
- [Apache Maven](https://maven.apache.org/) - Gestion de dependencias y ciclo de vida del proyecto
- [Java 17](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html) - Lenguaje de programacion
- [Docker](https://www.docker.com/) - Contenedorizacion del microservicio
- [Docker Hub](https://hub.docker.com/) - Registro publico de imagenes Docker
- [GitHub Codespaces](https://github.com/features/codespaces) - Entorno de desarrollo en la nube
- [Killercoda](https://killercoda.com/) - Plataforma de ejecucion y pruebas en la nube

---

## Autor

**Santiago Gualdrón:**
[Waldron63](https://github.com/Waldron63)
