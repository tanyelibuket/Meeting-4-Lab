#!/bin/bash
# Start script for Student Management System
# Runs both backend and frontend servers
# Unix/Linux/Mac Bash Script

echo "================================================"
echo "Student Management System - Starting Servers"
echo "================================================"
echo ""

# Check if dependencies are installed
if [ ! -d "backend/node_modules" ]; then
    echo "ERROR: Backend dependencies not installed!"
    echo "Please run ./install.sh first"
    exit 1
fi

if [ ! -d "frontend/node_modules" ]; then
    echo "ERROR: Frontend dependencies not installed!"
    echo "Please run ./install.sh first"
    exit 1
fi

echo "Starting servers..."
echo ""
echo "Backend will run on: http://localhost:3001"
echo "Frontend will run on: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop the servers"
echo ""

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "Stopping servers..."
    kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
    exit 0
}

trap cleanup INT TERM

# Start backend in background
cd backend
npm run dev &
BACKEND_PID=$!
cd ..

# Wait 3 seconds for backend to start
sleep 3

# Start frontend in background
cd frontend
npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo "Both servers are running..."
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"
echo ""
echo "Backend: http://localhost:3001"
echo "Frontend: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop both servers"
echo ""

# Wait for both processes
wait

