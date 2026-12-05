@echo off
setlocal

REM ============================================================
REM  Admin Bypass (RunAsInvoker Launcher)
REM  Usage: admin-bypass.bat "C:\Path\To\Program.exe" [args...]
REM ============================================================

if "%~1"=="" (
    echo Usage: %~nx0 "C:\Path\To\Program.exe" [arguments...]
    echo.
    echo Drag and drop an .exe onto this script, or pass its path as an argument.
    pause
    exit /b 1
)

if not exist "%~1" (
    echo Error: "%~1" was not found.
    pause
    exit /b 1
)

REM Optional logging: set LOG=1 below (or as an env var) to keep a run history
set "LOG=0"
if "%LOG%"=="1" (
    echo %date% %time% - Launched "%~1" %2 %3 %4 %5 %6 %7 %8 %9 >> "%~dp0admin-bypass.log"
)

set "__COMPAT_LAYER=RUNASINVOKER"
start "" /min "%~1" %2 %3 %4 %5 %6 %7 %8 %9

endlocal
