@echo off
REM Start script for Student Management System
REM Runs both backend and frontend servers
REM Windows Batch File

echo ================================================
echo Student Management System - Starting Servers
echo ================================================
echo.

REM Check if dependencies are installed
if not exist "backend\node_modules\" (
    echo ERROR: Backend dependencies not installed!
    echo Please run install.bat first
    pause
    exit /b 1
)

if not exist "frontend\node_modules\" (
    echo ERROR: Frontend dependencies not installed!
    echo Please run install.bat first
    pause
    exit /b 1
)

echo Starting servers...
echo.
echo Backend will run on: http://localhost:3001
echo Frontend will run on: http://localhost:3000
echo.
echo Press Ctrl+C in each window to stop the servers
echo.
pause

REM Start backend in new window
start "Backend Server" cmd /k "cd backend && npm run dev"

REM Wait 3 seconds for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in new window
start "Frontend Server" cmd /k "cd frontend && npm run dev"

echo.
echo Both servers are starting...
echo Backend: http://localhost:3001
echo Frontend: http://localhost:3000
echo.
echo The application will open in your browser automatically.
echo.

