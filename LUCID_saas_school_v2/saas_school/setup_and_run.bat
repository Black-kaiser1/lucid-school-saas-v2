@echo off
title Lucid School — Setup
color 0A
echo.
echo  ============================================================
echo    LUCID SCHOOL MANAGEMENT SYSTEM — First-Time Setup
echo  ============================================================
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo  ERROR: Python not found!
    echo.
    echo  Please install Python 3.10+ from https://python.org
    echo  Make sure to check "Add Python to PATH" during install.
    echo.
    pause
    exit /b 1
)

echo  [1/3] Python found. Installing dependencies...
echo.
python -m pip install flask reportlab pillow werkzeug --quiet
echo  Core dependencies installed.

echo.
echo  [2/3] Installing desktop window support (pywebview)...
python -m pip install pywebview --quiet
if errorlevel 1 (
    echo  Note: pywebview not installed - app will open in browser instead.
    echo  This is fine and the app will still work normally.
) else (
    echo  Desktop window support installed!
)

echo.
echo  [3/3] Creating desktop shortcut...
python -c "
import os, sys
try:
    import winshell
    from win32com.client import Dispatch
    desktop = winshell.desktop()
    path = os.path.join(desktop, 'Lucid School.lnk')
    shell = Dispatch('WScript.Shell')
    shortcut = shell.CreateShortCut(path)
    shortcut.Targetpath = sys.executable.replace('python.exe','pythonw.exe')
    shortcut.Arguments  = '\"' + os.path.join(os.getcwd(),'launch_desktop.py') + '\"'
    shortcut.WorkingDirectory = os.getcwd()
    shortcut.Description = 'Lucid School Management System'
    shortcut.save()
    print('  Desktop shortcut created!')
except Exception as e:
    print('  (Shortcut creation skipped - run LucidSchool.vbs directly instead)')
" 2>nul

echo.
echo  ============================================================
echo    SETUP COMPLETE! Starting Lucid School now...
echo  ============================================================
echo.

:: Start the app
start "" pythonw launch_desktop.py

echo  App is starting. The window will appear shortly.
echo.
echo  If no window appears after 10 seconds:
echo    - Double-click LucidSchool.vbs  (no console window)
echo    - OR run: python launch_desktop.py
echo.
timeout /t 5 >nul
