#!/bin/bash

echo "Installing requirements..."
python3 -m pip install -r deps.txt -q

echo ""
echo "Starting Web Dashboard..."
echo "Open http://localhost:8081 in your browser"
echo ""
python3 dashboard.py
