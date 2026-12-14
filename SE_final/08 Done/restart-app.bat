@echo off
echo ========================================
echo   Restart Application - Fix Whitelabel
echo ========================================
echo.
echo This will stop any running instance and restart the app.
echo.

echo Step 1: Killing any running Java processes...
taskkill /F /IM java.exe 2>nul
if %ERRORLEVEL% EQU 0 (
    echo   Old instance stopped successfully!
) else (
    echo   No running instance found or already stopped.
)

echo.
echo Step 2: Cleaning and rebuilding...
call mvn clean compile -q

if %ERRORLEVEL% EQU 0 (
    echo   Build successful!
) else (
    echo   Build failed! Check errors above.
    pause
    exit /b 1
)

echo.
echo Step 3: Starting application...
echo.
echo ========================================
echo Application starting...
echo Once you see "Started LifeInsuranceSystemApplication"
echo Open browser to: http://localhost:8080
echo Login as: cse1 / pass123
echo ========================================
echo.

call mvn spring-boot:run

