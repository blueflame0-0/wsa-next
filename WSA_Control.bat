@echo off
setlocal
title WSA-Next Control

:menu
cls
echo ==================================
echo        WSA-Next Control
echo ==================================
echo   [1] Stop WSA  (free the RAM)
echo   [2] Start WSA
echo   [3] Exit
echo.
choice /c 123 /n /m "Choose 1, 2 or 3: "
if errorlevel 3 goto :eof
if errorlevel 2 goto start_wsa
if errorlevel 1 goto stop_wsa
goto menu

:stop_wsa
echo.
echo Stopping WSA...
wsaclient /shutdown >nul 2>&1
timeout /t 4 /nobreak >nul
taskkill /f /im WsaClient.exe >nul 2>&1
taskkill /f /im WsaService.exe >nul 2>&1
timeout /t 3 /nobreak >nul
tasklist /fi "imagename eq vmmemWSA" 2>nul | find /i "vmmemWSA" >nul
if errorlevel 1 (
    echo Done. vmmemWSA is no longer running.
) else (
    echo vmmemWSA is still running.
    echo Try running this file as Administrator, or use:
    echo    hcsdiag list
    echo    hcsdiag kill ^<id^>
)
echo.
pause
goto menu

:start_wsa
echo.
echo Starting WSA...
wsaclient /launch wsa://system >nul 2>&1
if errorlevel 1 (
    start "" explorer.exe shell:appsFolder\MicrosoftCorporationII.WindowsSubsystemForAndroid_8wekyb3d8bbwe!App
)
echo Started. You can close the Android window that opens;
echo the subsystem keeps running in the background.
echo.
pause
goto menu
