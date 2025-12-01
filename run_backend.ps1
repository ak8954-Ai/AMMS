# run_backend.ps1
# Usage: run this from PowerShell to start the backend from the repository root.

# Resolve script directory (project root)
$root = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Path to the backend package folder
$backend = Join-Path $root 'Casagrand-Backend'

if (-not (Test-Path $backend)) {
    Write-Error "Backend folder not found: $backend"
    exit 1
}

Set-Location $backend

# Activate virtual environment (assumes venv at repo root '.venv')
$venvActivate = Join-Path $root '.venv\Scripts\Activate.ps1'
if (Test-Path $venvActivate) {
    & $venvActivate
} else {
    Write-Warning "Virtual environment activation script not found at $venvActivate. Make sure your venv is activated."
}

# Run uvicorn using python -m so the current working directory is on sys.path
python -m uvicorn app.main.main:app --reload --port 8000
