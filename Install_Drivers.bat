@echo off
setlocal enabledelayedexpansion

:: Self-elevate to Administrator if not already elevated
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '%*' -Verb RunAs -Wait"
    exit /b %errorlevel%
)

set "BASE=%~dp0"
set "DRV=%BASE%Drivers_x64"
set "LOG=%BASE%install_log.txt"

echo === ZTE MF190S Driver Installation Log === > "%LOG%"
echo Date: %date% %time% >> "%LOG%"
echo. >> "%LOG%"

echo [1/5] Installing ZTE x64 drivers into Windows Driver Store...
for %%F in (massfilter.inf zteusbmodem.inf zteusbdiag.inf zteusbnmea.inf zteusbccid.inf) do (
    echo   - Installing %%F...
    echo --- %%F --- >> "%LOG%"
    pnputil /add-driver "%DRV%\%%F" /install >> "%LOG%" 2>&1
    echo ExitCode: !errorlevel! >> "%LOG%"
)

echo.
echo [2/5] Restarting ZTE USB Mass Storage device so massfilter activates...
echo --- Restarting VID_19D2 devices --- >> "%LOG%"
pnputil /restart-device /deviceid "USB\VID_19D2&PID_0154" >> "%LOG%" 2>&1
pnputil /restart-device /deviceid "USB\VID_19D2&PID_2000" >> "%LOG%" 2>&1
timeout /t 4 /nobreak >nul

echo.
echo [3/5] Scanning for switched Modem / COM Port interfaces...
echo --- pnputil /scan-devices --- >> "%LOG%"
pnputil /scan-devices >> "%LOG%" 2>&1
timeout /t 3 /nobreak >nul

echo.
echo [4/5] Checking if stick is still in CD-ROM mode...
pnputil /enum-devices /connected | findstr /I "PID_0154 PID_2000" >nul
if %errorlevel% equ 0 (
    echo   Still in CD-ROM mode, running ResetCDROM.exe...
    echo --- ResetCDROM.exe --- >> "%LOG%"
    if exist "%BASE%App\ResetCDROM.exe" (
        "%BASE%App\ResetCDROM.exe" >> "%LOG%" 2>&1
        timeout /t 4 /nobreak >nul
        pnputil /scan-devices >> "%LOG%" 2>&1
    )
)

echo.
echo [5/5] Connected ZTE / Modem devices:
echo --- Connected ZTE / Modem / Ports --- >> "%LOG%"
pnputil /enum-devices /connected | findstr /I /C:"19D2" /C:"ZTE" /C:"Modem" >> "%LOG%" 2>&1
pnputil /enum-devices /connected | findstr /I /C:"19D2" /C:"ZTE" /C:"Modem"

echo.
echo ========================================================
echo Done! If you see "ZTE Modem Device" or PID_0155 above,
echo your modem is ready! If it still shows PID_0154, unplug
echo the USB modem and plug it back in once.
echo Log saved to: "%LOG%"
echo ========================================================
if /I not "%~1"=="/nopause" pause
