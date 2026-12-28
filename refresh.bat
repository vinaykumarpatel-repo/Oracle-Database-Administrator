
@echo off
title CHROME AUTO REFRESH DASHBOARD

:: =================================
:: CHROME AUTO REFRESH - BAT
:: =================================

set "URL=https://google.com"
set "INTERVAL=20"
set /a COUNT=0

:: Find Chrome
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"

if not exist "%CHROME%" (
    set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
)

if not exist "%CHROME%" (
    set "CHROME=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
)

if not exist "%CHROME%" (
    echo Chrome not found!
    pause
    exit /b
)

:: Open Chrome
start "" "%CHROME%" --new-window "%URL%"

timeout /t 5 /nobreak >nul

echo =================================
echo       CHROME AUTO REFRESH
echo =================================
echo URL: %URL%
echo Interval: %INTERVAL% seconds
echo Press CTRL+C to stop.
echo.

:REFRESH

timeout /t %INTERVAL% /nobreak >nul

:: Send F5 using PowerShell
powershell -NoProfile -Command ^
 "$s=New-Object -ComObject WScript.Shell; if($s.AppActivate('Google Chrome')){$s.SendKeys('{F5}')}"

set /a COUNT+=1

cls

echo =================================
echo      CHROME REFRESH DASHBOARD
echo =================================
echo Status        : RUNNING
echo Refresh Count : %COUNT%
echo Last Refresh  : %TIME%
echo Interval      : %INTERVAL% seconds
echo Next Refresh  : In %INTERVAL% seconds
echo =================================

goto REFRESH
