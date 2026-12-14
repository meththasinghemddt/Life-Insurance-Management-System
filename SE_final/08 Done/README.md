# Life Insurance Management System

A web-based life insurance management system built with Spring Boot, MySQL, and Thymeleaf.

## Prerequisites

- Java 17 or higher
- MySQL 8.0 or higher
- Maven 3.6+ (or use the included Maven wrapper)

## Setup Instructions

### 1. Database Setup

1. Start your MySQL server
2. Create the database and tables by running the SQL script:
   ```sql
   mysql -u root -p < "Correct Working SQL code.sql"
   ```
   Or manually execute the contents of `Correct Working SQL code.sql` in your MySQL client.

### 2. Environment Configuration

The application uses environment variables for database credentials. You can either:

**Option A: Set environment variables**
```bash
export DB_USERNAME=your_mysql_username
export DB_PASSWORD=your_mysql_password
```

**Option B: Use default values**
The application will use `root` as username and `0332221797` as password if no environment variables are set.

### 3. Build and Run

**Using Maven Wrapper (Recommended):**
```bash
# On Windows
./mvnw.cmd clean install
./mvnw.cmd spring-boot:run

# On Linux/Mac
./mvnw clean install
./mvnw spring-boot:run
```

**Using Maven directly:**
```bash
mvn clean install
mvn spring-boot:run
```

### 4. Access the Application

Open your browser and navigate to: `http://localhost:8080`

## Default Login Credentials

The system comes with pre-configured users:

| Role | Username | Password | Description |
|------|----------|----------|-------------|
| Customer | customer1 | pass123 | Regular customer account |
| Customer Service Executive | cse1 | cse123 | CSE staff account |
| Senior Insurance Advisor | sia1 | sia123 | SIA staff account |
| Finance Officer | fo1 | fo123 | Finance staff account |
| Admin | admin1 | admin123 | Administrator account |
| IT System Analyst | isa1 | isa123 | IT staff account |

## Project Structure

- `src/main/java/com/life_insurance_system/` - Java source code
  - `controller/` - REST controllers and web controllers
  - `model/` - JPA entities
  - `repository/` - Data access layer
  - `service/` - Business logic layer
  - `strategy/` - Design pattern implementations
- `src/main/resources/` - Configuration and static resources
  - `templates/` - Thymeleaf HTML templates
  - `static/` - CSS, JS, and other static files
  - `application.properties` - Application configuration

## Features

- User authentication and role-based access control
- Policy management and applications
- Claims processing workflow
- Payment tracking
- Internal messaging system
- Audit logging
- System announcements

## Troubleshooting

### Database Connection Issues
1. Ensure MySQL is running
2. Verify database name matches: `v1_16_thuli_life_insurance`
3. Check username/password credentials
4. Ensure MySQL port 3306 is accessible

### Maven Build Issues
1. Ensure Java 17+ is installed and JAVA_HOME is set
2. Try using the Maven wrapper: `./mvnw clean install`
3. Check internet connection for dependency downloads

### Application Won't Start
1. Check if port 8080 is available
2. Verify database connection
3. Check application logs for specific error messages

