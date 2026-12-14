# How to Run the Life Insurance Management System

## Prerequisites
1. ✅ Java Development Kit (JDK) 17 or higher installed
2. ✅ MySQL Server installed and running
3. ✅ Maven installed (or use included Maven wrapper)

## Step 1: Database Setup

### Option A: Automatic Setup (Recommended)
Run the database setup script:
```bash
setup-database.bat
```

### Option B: Manual Setup
1. Open MySQL Command Line or MySQL Workbench
2. Run the SQL script:
```bash
mysql -u root -p < create-database.sql
```

## Step 2: Configure Database Connection

Edit `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://127.0.0.1:3306/v1_16_thuli_life_insurance?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=YOUR_PASSWORD_HERE
```

**Current password is set to:** `0332221797`

## Step 3: Build the Project

### Using Maven Wrapper (Recommended)
```bash
mvnw.cmd clean install
```

### Using Installed Maven
```bash
mvn clean install
```

## Step 4: Run the Application

### Option A: Using the run script
```bash
run.bat
```

### Option B: Using Maven
```bash
mvn spring-boot:run
```

### Option C: Using Java
```bash
java -jar target/life_insurance_system-1.0.0.jar
```

## Step 5: Access the Application

Open your web browser and navigate to:
```
http://localhost:8080
```

## Default Login Credentials

After running the database setup script, you can login with:

### Admin Account
- **Username:** admin
- **Password:** admin123

### Sample Customer Account
- **Username:** customer1
- **Password:** pass123

### Sample Staff Accounts
- **CSE:** cse1 / pass123
- **SIA:** sia1 / pass123
- **FO:** fo1 / pass123
- **ISA:** isa1 / pass123

## Troubleshooting

### Issue: Template Not Found Error
**Solution:** Run `mvn clean compile` to ensure templates are copied to target directory

### Issue: Database Connection Error
**Solution:** 
1. Verify MySQL is running
2. Check database credentials in `application.properties`
3. Ensure database `v1_16_thuli_life_insurance` exists

### Issue: Port 8080 Already in Use
**Solution:** 
1. Stop the process using port 8080
2. Or change the port in `application.properties`:
   ```properties
   server.port=8081
   ```

### Issue: Build Failures
**Solution:**
1. Ensure you're using Java 17 or higher: `java -version`
2. Clean and rebuild: `mvn clean install -U`

## System Features

### All Stakeholder CRUD Operations ✅

1. **Regular Customer**
   - Create: Submit policy applications
   - Read: View policies and details
   - Update: Modify personal info and beneficiaries
   - Delete: Cancel policies, remove beneficiaries

2. **Customer Service Executive**
   - Create: Create customer accounts
   - Read: View applications and claims
   - Update: Update customer info and application status
   - Delete: Archive claims

3. **Senior Insurance Advisor**
   - Create: Create risk assessments
   - Read: Review applications and claims
   - Update: Assess claims and applications
   - Delete: Remove outdated assessments

4. **Finance Officer**
   - Create: Generate payment schedules
   - Read: View payment history
   - Update: Process payments and payouts
   - Delete: Remove unused schedules

5. **IT System Analyst**
   - Create: Create announcements
   - Read: View audit logs
   - Update: Edit announcements
   - Delete: Delete announcements

6. **HR/Admin Manager**
   - Create: Create staff accounts
   - Read: View staff details
   - Update: Modify staff info
   - Delete: Delete staff accounts

## Support

For issues or questions, please refer to:
- `CRUD_OPERATIONS_VERIFICATION.md` for detailed CRUD operation documentation
- `README.md` for system overview

