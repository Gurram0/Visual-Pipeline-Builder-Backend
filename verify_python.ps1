# PowerShell script to verify Python installation
Write-Host "Checking Python installation..." -ForegroundColor Cyan

# Check python command
Write-Host "`n1. Checking 'python' command..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✓ Python found: $pythonVersion" -ForegroundColor Green
    } else {
        Write-Host "   ✗ Python not found" -ForegroundColor Red
    }
} catch {
    Write-Host "   ✗ Python not found" -ForegroundColor Red
}

# Check pip
Write-Host "`n2. Checking 'pip' command..." -ForegroundColor Yellow
try {
    $pipVersion = pip --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✓ pip found: $pipVersion" -ForegroundColor Green
    } else {
        Write-Host "   ✗ pip not found" -ForegroundColor Red
        Write-Host "   Try: python -m pip --version" -ForegroundColor Yellow
    }
} catch {
    Write-Host "   ✗ pip not found" -ForegroundColor Red
}

# Check python -m pip
Write-Host "`n3. Checking 'python -m pip'..." -ForegroundColor Yellow
try {
    $pipModule = python -m pip --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✓ pip module found: $pipModule" -ForegroundColor Green
        Write-Host "`n✓ You can install requirements with: python -m pip install -r requirements.txt" -ForegroundColor Green
    } else {
        Write-Host "   ✗ pip module not found" -ForegroundColor Red
    }
} catch {
    Write-Host "   ✗ pip module not found" -ForegroundColor Red
}

Write-Host "`n" -NoNewline

