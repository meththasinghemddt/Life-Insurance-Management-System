@echo off
echo ========================================
echo   Policy Cancellation Migration
echo ========================================
echo.
echo This script will add cancellation tracking columns to the policies table.
echo.
echo Please enter your MySQL root password when prompted.
echo.
pause

mysql -u root -p < database-migration-cancellation.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   Migration completed successfully!
    echo ========================================
    echo.
    echo New columns added to policies table:
    echo   - cancellation_date
    echo   - cancellation_reason
    echo.
    echo You can now run the application.
) else (
    echo.
    echo ========================================
    echo   Migration failed!
    echo ========================================
    echo.
    echo Please check:
    echo   1. MySQL is running
    echo   2. Password is correct
    echo   3. Database exists
)

echo.
pause

