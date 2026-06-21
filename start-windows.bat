@echo off
echo ========================================
echo   DeepGuard - Deepfake Detection System
echo ========================================
echo.

echo [1/4] Setting up Python virtual environment...
cd backend
if not exist venv (
    python -m venv venv
)
call venv\Scripts\activate

echo [2/4] Installing backend dependencies...
pip install -r requirements.txt --quiet

echo [3/4] Starting backend server...
start cmd /k "cd /d %CD% && venv\Scripts\activate && python main.py"

echo [4/4] Installing and starting frontend...
cd ..\frontend
call npm install --silent
start cmd /k "cd /d %CD% && npm start"

echo.
echo ✓ DeepGuard is starting!
echo   Backend:  http://localhost:8000
echo   Frontend: http://localhost:3000
echo   API Docs: http://localhost:8000/docs
echo.
pause
