@echo off
echo.
echo   ClientVault -- Starting
echo.

python --version >nul 2>&1
if errorlevel 1 (
    echo   Python not found. Please install from https://python.org
    pause
    exit /b 1
)

echo   Installing dependencies...
pip install fastapi uvicorn pydantic -q

echo   Starting API server on http://localhost:8000
echo   Open index.html in your browser to use the app
echo.
echo   Press Ctrl+C to stop the server
echo.

cd /d "%~dp0"
python -m uvicorn api:app --host 0.0.0.0 --port 8000
pause
