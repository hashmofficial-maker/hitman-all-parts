@ECHO OFF
REM
REM RUN Peacock and patcher + HITMAN, and close all on finish.
REM

TITLE Peacock
set "HITMAN=%~dp0"
set "PEACOCK=%HITMAN%\Peacock"
set "EXENAME=HITMAN3.exe"
cd "%PEACOCK%"
start "" /low /d "%PEACOCK%" PeacockPatcher.exe
start /B "Peacock" cmd /c "start Server.cmd"

cd "%HITMAN%\Retail"
"%EXENAME%"
:waitProcess
timeout /t 2 /nobreak >nul 2>&1
tasklist | find /i "%EXENAME%" >nul 2>&1
if errorlevel 1 goto killThemAll
goto waitProcess

:killThemAll
taskkill /F /FI "WINDOWTITLE eq Peacock*"
