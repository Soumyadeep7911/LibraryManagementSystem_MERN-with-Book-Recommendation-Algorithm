@echo off
title Library Management System Launcher
echo ========================================================
echo   STARTING LIBRARY MANAGEMENT SYSTEM
echo ========================================================
echo.
echo [1/3] Launching Backend (Port 5000)...
start "LMS Backend" cmd /k "cd backend && npm run dev"

echo [2/3] Launching Frontend (Port 5173)...
start "LMS Frontend" cmd /k "cd frontend && npm run dev"

echo [3/3] Waiting for servers to initialize...
timeout /t 10

echo.
echo Launching Browser...
start http://localhost:5173

echo.
echo ========================================================
echo   KEEP THE TERMINAL WINDOWS OPEN!
echo ========================================================
echo If the site fails to load:
echo 1. Check the other two windows for Red Error Messages.
echo 2. Ensure MongoDB is running.
pause
