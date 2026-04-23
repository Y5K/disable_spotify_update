@echo off
:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrative privileges...
    powershell -Command "Start-Process '%~0' -Verb RunAs"
    exit /b
)

echo Creating Spotify Policy keys...

:: Define the path for 64-bit Windows
set "regPath=HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Policies\Spotify"

:: Create the key and add the DisableAutoUpdate DWORD
reg add "%regPath%" /v DisableAutoUpdate /t REG_DWORD /d 1 /f

if %errorLevel% equ 0 (
    echo.
    echo Success: Spotify auto-updates have been disabled in the Registry.
) else (
    echo.
    echo Error: Failed to update the Registry.
)

pause
