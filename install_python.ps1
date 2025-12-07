# Script to help install Python
Write-Host "Python Installation Helper" -ForegroundColor Cyan
Write-Host "=========================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Option 1: Microsoft Store (Easiest)" -ForegroundColor Yellow
Write-Host "1. Opening Microsoft Store..." -ForegroundColor Green
Start-Process "ms-windows-store://pdp/?ProductId=9NRWMJP3717K"

Write-Host ""
Write-Host "Option 2: Official Python Website" -ForegroundColor Yellow
Write-Host "1. Opening Python download page..." -ForegroundColor Green
Start-Process "https://www.python.org/downloads/"

Write-Host ""
Write-Host "Installation Instructions:" -ForegroundColor Cyan
Write-Host "-------------------------" -ForegroundColor Cyan
Write-Host ""
Write-Host "For Microsoft Store:" -ForegroundColor Yellow
Write-Host "  - Click 'Install' in the Microsoft Store window" -ForegroundColor White
Write-Host "  - Wait for installation to complete" -ForegroundColor White
Write-Host "  - Restart your terminal" -ForegroundColor White
Write-Host ""
Write-Host "For Official Installer:" -ForegroundColor Yellow
Write-Host "  - Download Python 3.12 or 3.11" -ForegroundColor White
Write-Host "  - Run the installer" -ForegroundColor White
Write-Host "  - IMPORTANT: Check 'Add Python to PATH' at the bottom!" -ForegroundColor Red
Write-Host "  - Click 'Install Now'" -ForegroundColor White
Write-Host "  - Restart your terminal after installation" -ForegroundColor White
Write-Host ""
Write-Host "After installation, run: .\verify_python.ps1" -ForegroundColor Green
Write-Host ""

