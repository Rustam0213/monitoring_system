#!/bin/bash

VENV=".venv"

if [ -d "$VENV" ] || [ -d "venv" ]; then
    echo "Virtual environment already exists."
else
    echo "Setting up environment..."

    if ! command -v python3 &> /dev/null; then
        echo "Python3 not found. Installing..."
        if command -v apt &> /dev/null; then
            sudo apt update && sudo apt install -y python3 python3-venv python3-pip
        elif command -v brew &> /dev/null; then
            brew install python
        else
            echo "Package manager not supported. Install Python manually: www.python.org"
            exit 1
        fi
    fi

    python3 -m venv "$VENV"
    
    if [ -f "requirements.txt" ]; then
        echo "Installing dependencies..."
        ./"$VENV"/bin/pip install --upgrade pip
        ./"$VENV"/bin/pip install -r requirements.txt
    fi

    echo "Setup complete."
fi
