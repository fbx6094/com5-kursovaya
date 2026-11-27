@echo off
setlocal

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo NEED ADMIN RIGHTS TRYING TO SEND WINDOWS REQUEST...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "TCP_RULE=Screen Stream TCP 5000"
set "UDP_RULE=Screen Stream UDP 5001"

netsh advfirewall firewall delete rule name="%TCP_RULE%" >nul 2>&1
netsh advfirewall firewall delete rule name="%UDP_RULE%" >nul 2>&1

netsh advfirewall firewall add rule name="%TCP_RULE%" dir=in action=allow protocol=TCP localport=5000 profile=any
if errorlevel 1 goto :error

netsh advfirewall firewall add rule name="%UDP_RULE%" dir=in action=allow protocol=UDP localport=5001 profile=any
if errorlevel 1 goto :error

echo.
echo WINDOWS FIREWALL RULES UPDATED
echo TCP-PORT: 5000
echo UDP-PORT: 5001
pause
exit /b 0

:error
echo.
echo NOT SUCCESSFUL. PLEASE CHECK IF YOU HAVE ADMIN RIGHTS.
echo RESTART WITH ADMIN RIGHTS.
pause
exit /b 1
