@echo off
echo ========================================================
echo Launching ZENTHMEXT Spatial Computing System
echo ========================================================

echo [1/2] Starting ZENTHMEXT Core Backend (FastAPI Python)...
start "Zenthmext-Core" cmd /k "cd /d %~dp0core && python main.py"

echo Waiting 5 seconds for backend initialization...
timeout /t 5 >nul

echo [2/2] Starting ZENTHMEXT Spatial Interface (Vite React)...
start "Zenthmext-Interface" cmd /k "cd /d %~dp0interface && npm run dev"

echo Waiting 5 seconds before opening browser...
timeout /t 5 >nul

echo Opening ZENTHMEXT Spatial Interface in browser...
start http://localhost:5173
