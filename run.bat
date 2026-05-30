@echo off
REM Automated PDF Marking System - Startup Script
echo ========================================
echo  Automated PDF Marking System
echo ========================================
echo.

REM Choose the virtual environment directory (.venv preferred)
set "VENV_DIR=.venv"
if not exist "%VENV_DIR%\" (
    if exist "venv\" (
        set "VENV_DIR=venv"
    ) else (
        echo Creating virtual environment...
        python -m venv "%VENV_DIR%"
        echo Virtual environment created.
        echo.
    )
)

REM Activate virtual environment
echo Activating virtual environment from %VENV_DIR%...
call "%VENV_DIR%\Scripts\activate.bat"

REM Check if dependencies are installed
echo Checking dependencies...
"%VENV_DIR%\Scripts\python.exe" -m pip list | findstr /i "streamlit" >nul
if errorlevel 1 (
    echo Installing dependencies...
    "%VENV_DIR%\Scripts\python.exe" -m pip install -r requirements.txt
    echo Dependencies installed.
    echo.
)

REM Launch the application
echo Launching Automated PDF Marking System...
echo.
echo The application will open in your browser at: http://localhost:8501
echo Press Ctrl+C to stop the server.
echo.

"%VENV_DIR%\Scripts\python.exe" -m streamlit run app.py

pause
