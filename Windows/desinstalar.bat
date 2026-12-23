@echo off
rem Desinstala UNISON (VST3).
net session >nul 2>&1
if %errorlevel% neq 0 (
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
set "DEST=%CommonProgramFiles%\VST3"
if exist "%DEST%\UNISON.vst3" rmdir /s /q "%DEST%\UNISON.vst3"
echo.
echo UNISON fue desinstalado.
echo.
pause
