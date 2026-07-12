$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$backendDir = Join-Path $scriptRoot 'backend'
Set-Location $backendDir

$rootVenvPath = Join-Path $scriptRoot '.venv'
$venvPython = Join-Path $rootVenvPath 'Scripts\python.exe'

function Get-PythonLauncherVersion {
  param([string[]]$versions = @('3.13', '3.11', '3.10'))
  $launcher = Get-Command py.exe -ErrorAction SilentlyContinue
  if (-not $launcher) { return $null }

  foreach ($ver in $versions) {
    try {
      py.exe -$ver --version 2>$null
      if ($LASTEXITCODE -eq 0) {
        return $ver
      }
    } catch {
      continue
    }
  }
  return $null
}

function Get-VenvPythonVersion {
  if (-not (Test-Path $venvPython)) { return $null }
  try {
    $verText = & $venvPython --version 2>&1
    if ($verText -match 'Python\s+(\d+\.\d+)') {
      return $matches[1]
    }
  } catch {
    return $null
  }
  return $null
}

$acceptedVenvVersions = @('3.13', '3.11', '3.10')
$venvVersion = Get-VenvPythonVersion
if ($venvVersion -and ($acceptedVenvVersions -contains $venvVersion)) {
  Write-Host "Existing virtual environment uses Python $venvVersion"
} else {
  if (Test-Path $rootVenvPath) {
    Write-Host "Removing existing virtual environment with Python $venvVersion"
    Remove-Item -Recurse -Force $rootVenvPath
  }
  $pyVersion = Get-PythonLauncherVersion
  if ($pyVersion) {
    Write-Host "Creating virtual environment with Python $pyVersion"
    py.exe -$pyVersion -m venv $rootVenvPath
  } else {
    Write-Host "py.exe not found; creating virtual environment with default python"
    python -m venv $rootVenvPath
  }
}

if (-not (Test-Path $venvPython)) {
  Throw "Virtual environment Python not found at $venvPython. Ensure .venv can be created in $scriptRoot."
}

Write-Host "Using virtual environment Python: $venvPython"
& $venvPython -m pip install --no-user --upgrade pip wheel setuptools
& $venvPython -m pip install --no-user -r .\requirements.txt
& $venvPython train_model.py
& $venvPython -m uvicorn main:app --reload --port 8000
