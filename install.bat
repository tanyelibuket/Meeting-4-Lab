@echo off
REM Installation script for Student Management System
REM Windows Batch File

echo ================================================
echo Student Management System - Setup Script
echo ================================================
echo.

REM Check if Node.js is installed
echo [1/4] Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    echo Recommended version: v18 or higher
    pause
    exit /b 1
)

echo Node.js is installed:
node --version
echo.

REM Check if npm is installed
echo [2/4] Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: npm is not installed!
    pause
    exit /b 1
)

echo npm is installed:
npm --version
echo.

REM Install backend dependencies
echo [3/4] Installing backend dependencies...
cd backend
if not exist "package.json" (
    echo ERROR: backend/package.json not found!
    pause
    exit /b 1
)
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install backend dependencies!
    pause
    exit /b 1
)
echo Backend dependencies installed successfully!
cd ..
echo.

REM Install frontend dependencies
echo [4/4] Installing frontend dependencies...
cd frontend
if not exist "package.json" (
    echo ERROR: frontend/package.json not found!
    pause
    exit /b 1
)
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install frontend dependencies!
    pause
    exit /b 1
)
echo Frontend dependencies installed successfully!
cd ..
echo.

echo ================================================
echo Installation completed successfully!
echo ================================================
echo.
echo Next steps:
echo 1. Open TWO terminal windows
echo 2. Terminal 1: cd backend && npm run dev
echo 3. Terminal 2: cd frontend && npm run dev
echo 4. Open browser: http://localhost:3000
echo.
echo Or use the start.bat script to run both servers
echo.
pause

