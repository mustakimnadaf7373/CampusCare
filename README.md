# CampusCare – College Complaint Management System

## About the Project

CampusCare is a web-based College Complaint Management System designed to simplify the process of submitting, tracking, and managing student complaints.

Students can register, log in, submit complaints, and track their complaint status. Administrators can view all submitted complaints and update their status.

## Features

### Student
- Student registration and login.
- Secure password encryption.
- Submit complaints.
- View submitted complaints.
- Track complaint status.

### Admin
- Secure admin login.
- View all student complaints.
- Update complaint status.
- Manage complaint progress.

## Technologies Used

| Component | Technology |
|---|---|
| Frontend | JSP, HTML, CSS, JavaScript |
| Backend | Java Servlets, Spring MVC |
| ORM | JPA, Hibernate |
| Database | MySQL |
| Security | BCrypt Password Hashing |
| Server | Apache Tomcat 10.1 |
| Build Tool | Maven |
| Version Control | Git and GitHub |

## System Requirements

- Java JDK 21
- Apache Tomcat 10.1
- MySQL Server
- IntelliJ IDEA
- Maven

## Database Setup

1. Open MySQL Workbench.
2. Create the database:

```sql
CREATE DATABASE campuscare;
```

3. Configure your MySQL connection details in `WebConfig.java`.
4. Set the `DB_PASSWORD` environment variable to your MySQL password.

## How to Run the Project

1. Clone the repository:

```bash
git clone https://github.com/mustakimnadaf7373/CampusCare.git
```

2. Open the project in IntelliJ IDEA.
3. Reload the Maven dependencies.
4. Configure Apache Tomcat 10.1.
5. Set the `DB_PASSWORD` environment variable in the Tomcat run configuration.
6. Build and deploy the project.
7. Start the Tomcat server.

Open the application:

```text
http://localhost:8080/campuscare/
```

## Complaint Status

- PENDING
- IN_PROGRESS
- RESOLVED

## Project Repository

[CampusCare – GitHub](https://github.com/mustakimnadaf7373/CampusCare)

## Developed By

**Mustakim Nadaf**

B.Tech – Computer Science and Engineering  
Specialization: Artificial Intelligence and Machine Learning

MIT Vishwaprayag University