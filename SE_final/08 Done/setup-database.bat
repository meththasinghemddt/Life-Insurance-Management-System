@echo off
echo Life Insurance Management System - Database Setup
echo ================================================
echo.

echo This script will help you set up the MySQL database.
echo Please make sure MySQL is running and you have the correct credentials.
echo.

set /p DB_USER="Enter MySQL username (default: root): "
if "%DB_USER%"=="" set DB_USER=root

set /p DB_PASS="Enter MySQL password: "

echo.
echo Creating database and tables...
echo.

mysql -u %DB_USER% -p%DB_PASS% < "Correct Working SQL code.sql"

if %ERRORLEVEL% equ 0 (
    echo.
    echo Database setup completed successfully!
    echo You can now run the application using run.bat
) else (
    echo.
    echo Database setup failed!
    echo Please check your MySQL credentials and ensure MySQL is running.
    echo You can also manually run the SQL script in your MySQL client.
)

echo.
pause

