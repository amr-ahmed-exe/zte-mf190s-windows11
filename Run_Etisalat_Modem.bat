@echo off
taskkill /F /IM "Etisalat USB Modem.exe" >nul 2>&1
timeout /t 1 /nobreak >nul
pnputil /enum-devices /connected | findstr /I "PID_0154 PID_2000" >nul
if %errorlevel% equ 0 (
    "%~dp0App\ResetCDROM.exe" >nul 2>&1
    timeout /t 4 /nobreak >nul
)
start "" "%~dp0App\Etisalat USB Modem.exe"
