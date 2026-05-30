#!/bin/bash

# Automated PDF Marking System - Startup Script

echo "========================================"
echo "  Automated PDF Marking System"
echo "========================================"
echo ""

# Prefer .venv but fall back to venv if already present
VENV_DIR=".venv"
if [ ! -d "$VENV_DIR" ]; then
    if [ -d "venv" ]; then
        VENV_DIR="venv"
    fi
fi

if [ ! -d "$VENV_DIR" ]; then
    echo "Creating virtual environment..."
    python3 -m venv .venv
    VENV_DIR=".venv"
    echo "Virtual environment created."
    echo ""
fi

# Activate virtual environment
echo "Activating virtual environment from $VENV_DIR..."
source "$VENV_DIR/bin/activate"

# Check if dependencies are installed
echo "Checking dependencies..."
"$VENV_DIR/bin/python" -m pip list | grep -i streamlit > /dev/null
if [ $? -ne 0 ]; then
    echo "Installing dependencies..."
    "$VENV_DIR/bin/python" -m pip install -r requirements.txt
    echo "Dependencies installed."
    echo ""
fi

# Launch the application
echo "Launching Automated PDF Marking System..."
echo ""
echo "The application will open in your browser at: http://localhost:8501"
echo "Press Ctrl+C to stop the server."
echo ""

"$VENV_DIR/bin/python" -m streamlit run app.py
