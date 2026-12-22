@echo off
setlocal
cd /d "%~dp0"

rem Prefer the "python" on PATH (same interpreter as the README commands).
set "PY=python"
%PY% --version >nul 2>nul
if errorlevel 1 (
  py -3 --version >nul 2>nul
  if errorlevel 1 (
    echo [Lab 06] Python was not found. Install Python 3.10+ and enable "Add python.exe to PATH".
    pause
    exit /b 1
  )
  set "PY=py -3"
)

%PY% -c "import flask" >nul 2>nul
if errorlevel 1 (
  echo [Lab 06] Flask is missing. Installing requirements...
  %PY% -m pip install -r requirements.txt
  if errorlevel 1 (
    echo [Lab 06] Could not install requirements. Run: %PY% -m pip install -r requirements.txt
    pause
    exit /b 1
  )
)

echo [Lab 06] Starting server... open the URL printed below in your browser.
%PY% -m src.webapp
echo.
echo [Lab 06] Server stopped.
pause
