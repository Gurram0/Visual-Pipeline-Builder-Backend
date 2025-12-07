# Backend Installation Instructions

## Prerequisites
- Python 3.8 or higher
- pip (usually comes with Python)

## Installation Steps

### 1. Install Python (if not already installed)
- Download from: https://www.python.org/downloads/
- **Important**: Check "Add Python to PATH" during installation
- Restart your terminal after installation

### 2. Verify Python Installation
```powershell
python --version
# Should show: Python 3.x.x
```

### 3. Install Dependencies
Navigate to the backend folder and run:
```powershell
cd backend
python -m pip install -r requirements.txt
```

### 4. Run the Backend Server
```powershell
python -m uvicorn main:app --reload
```

Or if uvicorn is installed globally:
```powershell
uvicorn main:app --reload
```

The server will start on: http://localhost:8000

## Troubleshooting

### If `python` command doesn't work:
- Try `python3` instead
- Try `py` (Python launcher on Windows)
- Make sure Python is added to PATH

### If `pip` command doesn't work:
- Use `python -m pip` instead
- Example: `python -m pip install -r requirements.txt`

### Alternative: Use Virtual Environment (Recommended)
```powershell
# Create virtual environment
python -m venv venv

# Activate it (Windows PowerShell)
.\venv\Scripts\Activate.ps1

# Install dependencies
python -m pip install -r requirements.txt

# Run server
python -m uvicorn main:app --reload
```

