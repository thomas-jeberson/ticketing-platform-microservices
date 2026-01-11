# Ticketing Platform -- Microservices Architecture

A backend-focused microservices project built using **Spring Boot**,
**Docker Compose**, **Kafka**, **MySQL**, and **Keycloak**.\
The project demonstrates how multiple independent services can work
together using shared infrastructure in a **monorepo** setup.

------------------------------------------------------------------------

## 🧱 Architecture Overview

-   Multiple Spring Boot microservices
-   Centralized infrastructure using Docker Compose
-   Kafka for asynchronous communication
-   Keycloak for authentication & authorization
-   Shared MySQL database across services
-   API Gateway for routing

> This project focuses on backend architecture, service communication,
> and infrastructure setup.

------------------------------------------------------------------------

## 📂 Project Structure

    ticketing-platform-microservices/
    │
    ├── docker-compose.yaml
    ├── .env.example
    ├── .gitignore
    │
    ├── apigateway/
    ├── bookingservice/
    ├── inventoryservice/
    ├── orderservice/
    │
    └── volume-data/        (ignored by git)

------------------------------------------------------------------------

## 🔧 Tech Stack

-   **Java 21**
-   **Spring Boot**
-   **Spring Data JPA**
-   **Flyway**
-   **Apache Kafka**
-   **MySQL 8**
-   **Keycloak**
-   **Docker & Docker Compose**

------------------------------------------------------------------------

## 🐳 Infrastructure Services (Docker)

The following services are managed via `docker-compose.yaml`:

-   **MySQL** -- shared database for all microservices\
-   **Kafka Broker**
-   **Zookeeper**
-   **Kafka UI**
-   **Schema Registry**
-   **Keycloak**
-   **Keycloak MySQL Database**

All sensitive credentials are externalized using environment variables.

------------------------------------------------------------------------

## 🔐 Environment Configuration

Secrets are **not committed** to version control.

Create a `.env` file in the root directory using:

``` bash
cp .env.example .env
```

Update the values in `.env` according to your local setup.

> ⚠️ `.env` is git-ignored for security reasons.

------------------------------------------------------------------------

## ▶️ Running the Project Locally

### 1️⃣ Start infrastructure

``` bash
docker compose up -d
```

Verify: - MySQL → `localhost:3306` - Kafka UI →
`http://localhost:8084` - Keycloak → `http://localhost:8091`

------------------------------------------------------------------------

### 2️⃣ Start microservices

Run each Spring Boot service individually from your IDE or terminal.

Example:

``` bash
cd inventoryservice
./mvnw spring-boot:run
```

------------------------------------------------------------------------

## 🧪 Database Strategy

-   All microservices connect to a **shared MySQL database**
-   Each service manages its own tables
-   Flyway handles schema migrations per service

------------------------------------------------------------------------

## 🎯 Key Highlights

-   Clean monorepo microservices architecture
-   Dockerized shared infrastructure
-   Secure handling of environment variables
-   Kafka-based event-driven communication
-   Scalable and interview-ready project structure
-   Easy local reproducibility

------------------------------------------------------------------------

## 🚀 Future Improvements

-   Separate database per microservice
-   Containerizing individual services
-   Centralized logging & monitoring
-   CI/CD pipeline integration
-   Kubernetes deployment

------------------------------------------------------------------------

## 👤 Author

**Thomas Jeberson**\
**Full Stack Developer**
