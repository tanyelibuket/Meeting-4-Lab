#!/bin/bash
# Installation script for Student Management System
# Unix/Linux/Mac Bash Script

echo "================================================"
echo "Student Management System - Setup Script"
echo "================================================"
echo ""

# Check if Node.js is installed
echo "[1/4] Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed!"
    echo "Please install Node.js from https://nodejs.org/"
    echo "Recommended version: v18 or higher"
    exit 1
fi

echo "Node.js is installed:"
node --version
echo ""

# Check if npm is installed
echo "[2/4] Checking npm installation..."
if ! command -v npm &> /dev/null; then
    echo "ERROR: npm is not installed!"
    exit 1
fi

echo "npm is installed:"
npm --version
echo ""

# Install backend dependencies
echo "[3/4] Installing backend dependencies..."
if [ ! -f "backend/package.json" ]; then
    echo "ERROR: backend/package.json not found!"
    exit 1
fi

cd backend
npm install
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install backend dependencies!"
    exit 1
fi
echo "Backend dependencies installed successfully!"
cd ..
echo ""

# Install frontend dependencies
echo "[4/4] Installing frontend dependencies..."
if [ ! -f "frontend/package.json" ]; then
    echo "ERROR: frontend/package.json not found!"
    exit 1
fi

cd frontend
npm install
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install frontend dependencies!"
    exit 1
fi
echo "Frontend dependencies installed successfully!"
cd ..
echo ""

echo "================================================"
echo "Installation completed successfully!"
echo "================================================"
echo ""
echo "Next steps:"
echo "1. Open TWO terminal windows"
echo "2. Terminal 1: cd backend && npm run dev"
echo "3. Terminal 2: cd frontend && npm run dev"
echo "4. Open browser: http://localhost:3000"
echo ""
echo "Or use the start.sh script to run both servers"
echo ""

