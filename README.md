# Life Insurance Management System

A web-based Life Insurance Management System developed using Java Spring Boot and MySQL. The system manages insurance policies, customer applications, claims, payments, and staff operations through role-based user access.

## Technologies Used

- **Backend:** Java 17, Spring Boot 3.2.1
- **Frontend:** HTML, CSS, Thymeleaf
- **Database:** MySQL
- **ORM:** Spring Data JPA, Hibernate
- **Build Tool:** Maven
- **Version Control:** Git & GitHub

## Key Features

- User registration and login
- Role-based dashboards and access
- Customer and staff management
- Insurance policy application and management
- Claims submission and processing
- Risk assessment and approval workflow
- Premium calculation and payment management
- Beneficiary management
- Internal messaging between staff
- System announcements
- Audit log management
- Policy dispute management

## User Roles

1. **Customer** – Apply for insurance policies, manage policies, and submit claims.
2. **Customer Service Executive (CSE)** – Manage customer information, applications, and claims.
3. **Senior Insurance Advisor (SIA)** – Perform risk assessments and review insurance claims.
4. **Finance Officer (FO)** – Manage premium calculations, payments, and claim payouts.
5. **HR/Admin Manager** – Manage staff accounts and policy disputes.
6. **IT System Analyst (ISA)** – Manage system announcements and audit logs.

## Project Architecture

The project follows a layered architecture:

- **Controller Layer** – Handles user requests and application navigation.
- **Service Layer** – Implements business logic.
- **Repository Layer** – Handles database operations using Spring Data JPA.
- **Model Layer** – Defines database entities.
- **Strategy Layer** – Implements premium calculation strategies.

## Database

MySQL is used as the relational database.

Main database entities include:

- Users and Roles
- Customer Details
- Applications
- Policies
- Beneficiaries
- Risk Assessments
- Payments
- Claims
- Policy Disputes
- Internal Messages
- System Announcements
- Audit Logs

## Installation & Setup

### Prerequisites

- Java JDK 17 or higher
- MySQL 8.0 or higher
- Maven (or the included Maven Wrapper)

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Navigate to the Project Directory

```bash
cd life_insurance_system
```

### 3. Set Up the Database

Run the `create-database.sql` script using MySQL Workbench or MySQL Command Line.

### 4. Configure Database Credentials

Set the following environment variables:

**Windows PowerShell:**

```powershell
$env:DB_USERNAME="root"
$env:DB_PASSWORD="your_mysql_password"
```

Replace the username and password with your own MySQL credentials.

### 5. Build and Run the Application

**Windows:**

```bash
.\mvnw.cmd clean install
.\mvnw.cmd spring-boot:run
```

### 6. Access the Application

Open your browser and visit:

```text
http://localhost:8080
```

## Project Structure

```text
src/
 └── main/
     ├── java/
     │   └── com/life_insurance_system/
     │       ├── controller/
     │       ├── model/
     │       ├── repository/
     │       ├── service/
     │       └── strategy/
     │
     └── resources/
         ├── static/
         ├── templates/
         └── application.properties
```

## Future Improvements

- Cloud deployment
- Enhanced application security
- Integration with online payment gateways
- Improved reporting and analytics

---

**Developed as an academic software engineering project.**
