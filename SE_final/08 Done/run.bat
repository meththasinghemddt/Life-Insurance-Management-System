@echo off
echo Setting up Java environment...
set JAVA_HOME=C:\Program Files\Java\jdk-17
set PATH=%JAVA_HOME%\bin;%PATH%

echo.
echo Building and running Life Insurance Management System...
echo.

echo Step 1: Cleaning and compiling...
call mvnw.cmd clean compile
if %ERRORLEVEL% neq 0 (
    echo Build failed! Please check the errors above.
    pause
    exit /b 1
)

echo.
echo Step 2: Starting the application...
echo The application will be available at: http://localhost:8080
echo.
echo Press Ctrl+C to stop the application
echo.

call mvnw.cmd spring-boot:run

pause

