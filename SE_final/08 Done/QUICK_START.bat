@echo off
title Life Insurance System - Quick Start
color 0A

echo.
echo ===============================================
echo   LIFE INSURANCE MANAGEMENT SYSTEM
echo   Quick Start Script
echo ===============================================
echo.

echo [1/3] Stopping any existing Java processes...
taskkill /F /IM java.exe /T >nul 2>&1
if %errorlevel% == 0 (
    echo    ✓ Existing processes stopped
) else (
    echo    ! No existing processes found
)

echo.
echo [2/3] Cleaning and compiling project...
call mvn clean compile -q
if %errorlevel% == 0 (
    echo    ✓ Build successful
) else (
    echo    ✗ Build failed! Check for errors.
    pause
    exit /b 1
)

echo.
echo [3/3] Starting Spring Boot application...
echo.
echo ===============================================
echo   Application starting...
echo   URL: http://localhost:8080
echo   Press Ctrl+C to stop the server
echo ===============================================
echo.

call mvn spring-boot:run

pause

