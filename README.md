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
2. Create a MySQL database named `ems_db`
3. Update `src/main/resources/application.properties`:
```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/ems_db
   spring.datasource.username=your_username
   spring.datasource.password=your_password
```
4. Run the app
```bash
   ./mvnw spring-boot:run
```
5. Visit `http://localhost:8080`
