@echo off
rem Starts the finished Career Prep Agent on Windows. Double-click this file.
rem First time: it makes .env (your name and keys), a private Python and installs the libraries.
setlocal
cd /d "%~dp0"
title Career Prep Agent
set PYTHONUTF8=1

if not exist ".env" (
  copy ".env.example" ".env" >nul
  echo.
  echo   A settings file called .env was made, and Notepad opens it now.
  echo   Put in your name and your two free keys, save, close Notepad,
  echo   then double-click run_windows.bat again.
  echo     Groq key:   https://console.groq.com/keys
  echo     Tavily key: https://app.tavily.com
  echo.
  notepad ".env"
  pause
  exit /b 0
)

if not exist ".venv\Scripts\python.exe" (
  echo Making a private Python 3.12 for this app. This happens once.
  py -3.12 -m venv .venv
  if errorlevel 1 python -m venv .venv
)
if not exist ".venv\Scripts\python.exe" (
  echo.
  echo   Python 3.12 was not found. Install it from https://www.python.org/downloads/
  echo   and tick "Add python.exe to PATH" on the first screen, then run this again.
  pause
  exit /b 1
)

echo Checking the libraries. The first time this downloads about 300 MB and takes a few minutes.
".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -q -r requirements.txt
if errorlevel 1 (
  echo.
  echo   Installing the libraries failed. Check the internet and run this again.
  pause
  exit /b 1
)

".venv\Scripts\python.exe" check.py setup
if errorlevel 1 (
  echo.
  echo   Fix what the check says above, then run this again.
  pause
  exit /b 1
)

echo.
echo Starting the app. It opens in your browser. Keep this window open: closing it stops the app.
".venv\Scripts\python.exe" -m streamlit run app.py --server.showEmailPrompt false --browser.gatherUsageStats false
pause
