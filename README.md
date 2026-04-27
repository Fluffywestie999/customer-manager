# ClientVault — Customer Manager

A full-stack customer management app with a REST API backend and web UI.

## What's included

| File | Purpose |
|------|---------|
| `api.py` | Python/FastAPI REST API backend |
| `index.html` | Web-based frontend UI |
| `customers.db` | SQLite database (auto-created on first run) |
| `start.sh` | Startup script for Mac/Linux |
| `start.bat` | Startup script for Windows |
| `requirements.txt` | Python dependencies |

## Requirements

- **Python 3.8+** — Download from https://python.org if not installed
- A modern web browser (Chrome, Firefox, Edge, Safari)

## How to run

### Mac / Linux
1. Open Terminal in this folder
2. Run: `chmod +x start.sh && ./start.sh`

### Windows
1. Double-click `start.bat`

### Manual start (any OS)
```bash
pip install fastapi uvicorn pydantic
python -m uvicorn api:app --host 0.0.0.0 --port 8000
```

## Using the app

1. Start the server using one of the methods above
2. Open `index.html` in your browser
3. The app will connect to the API at `http://localhost:8000`

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /customers | List all customers (supports ?search=) |
| POST | /customers | Create a new customer |
| GET | /customers/{id} | Get a single customer |
| PUT | /customers/{id} | Update a customer |
| DELETE | /customers/{id} | Delete a customer |
| GET | /health | Health check |

Interactive API docs are available at: **http://localhost:8000/docs**

## Customer Fields

- Name (required)
- Email (required, unique)
- Phone
- Date of Birth
- Company
- Address
- Notes
