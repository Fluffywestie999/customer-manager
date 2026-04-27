#!/bin/bash
echo ""
echo "  ╔═══════════════════════════════╗"
echo "  ║     ClientVault — Starting    ║"
echo "  ╚═══════════════════════════════╝"
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "  ✗ Python 3 not found. Please install it from https://python.org"
    exit 1
fi

# Install dependencies
echo "  → Installing dependencies..."
pip3 install fastapi uvicorn pydantic --break-system-packages -q 2>/dev/null || \
pip3 install fastapi uvicorn pydantic -q 2>/dev/null || \
python3 -m pip install fastapi uvicorn pydantic -q

echo "  → Starting API server on http://localhost:8000"
echo "  → Open index.html in your browser to use the app"
echo ""
echo "  Press Ctrl+C to stop the server"
echo ""

cd "$(dirname "$0")"
python3 -m uvicorn api:app --host 0.0.0.0 --port 8000
