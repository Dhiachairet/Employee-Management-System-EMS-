# Employee Management System (EMS)

A full-stack HR management platform built with Spring Boot, featuring role-based access control across four distinct user roles.

## Roles & Access
- **Admin** — full system oversight, user management
- **HR** — employee records, leave approvals, report generation
- **Manager** — team management, performance tracking
- **Employee** — personal dashboard, leave requests

## Features
- Secure authentication with Spring Security and JWT
- Employee & department CRUD operations
- Leave request and approval workflow
- Performance tracking per employee
- Report generation
- Role-based route and service level access control

## Tech Stack
- **Backend:** Java 17, Spring Boot 3, Spring Security, Spring Data JPA
- **Frontend:** Thymeleaf, HTML/CSS
- **Database:** MySQL
- **Build:** Maven

## Getting Started

### Prerequisites
- Java 17+
- MySQL
- Maven

### Setup
1. Clone the repo
```bash
   git clone https://github.com/Dhiachairet/Employee-Management-System-EMS-.git
```
2. Start MySQL. The app creates the `ems` database on first run.
3. Configure it with environment variables (all optional for local development):

| Variable | Default | Purpose |
| --- | --- | --- |
| `DB_URL` | `jdbc:mysql://localhost:3306/ems?createDatabaseIfNotExist=true...` | JDBC connection string |
| `DB_USERNAME` | `root` | Database user |
| `DB_PASSWORD` | *(empty)* | Database password |
| `JWT_SECRET` | dev-only placeholder | Base64 key used to sign JWTs. **Set this anywhere outside local dev.** |
| `SERVER_PORT` | `8801` | HTTP port |

4. Run the app
```bash
   ./mvnw spring-boot:run
```
5. Visit `http://localhost:8801`

## Run with Docker

`docker-compose.yml` starts MySQL 8.4 and the app (built with the multi-stage `Dockerfile`):

```bash
docker compose up --build
```

The app waits for MySQL to be healthy, then listens on `http://localhost:8801`. Database data is kept in the `db-data` volume.
For anything beyond local testing, put a real key in a `.env` file next to `docker-compose.yml`:

```bash
JWT_SECRET=<base64 key>
DB_PASSWORD=<database password>
```
