@echo off
echo ================================================
echo Life Insurance Management System
echo Database Setup Instructions
echo ================================================
echo.

echo The application needs the database 'v1_16_thuli_life_insurance' to be created.
echo.

echo Please choose one of the following options:
echo.
echo 1. If you have MySQL Workbench or phpMyAdmin:
echo    - Open your MySQL client
echo    - Run the SQL script: create-database.sql
echo    - Or copy and paste the contents of create-database.sql
echo.
echo 2. If you have MySQL command line:
echo    - Open Command Prompt as Administrator
echo    - Navigate to this folder
echo    - Run: mysql -u root -p ^< create-database.sql
echo.
echo 3. If you have XAMPP/WAMP:
echo    - Start MySQL service
echo    - Open phpMyAdmin in browser
echo    - Import the create-database.sql file
echo.
echo 4. Manual setup:
echo    - Create database: v1_16_thuli_life_insurance
echo    - Run the SQL commands from create-database.sql
echo.

echo Default MySQL credentials (if not changed):
echo Username: root
echo Password: 0332221797
echo.

echo After setting up the database, you can run the application with:
echo run.bat
echo.

pause

