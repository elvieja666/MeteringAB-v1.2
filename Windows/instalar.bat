@echo off
rem Instala UNISON (VST3) en la carpeta de plugins VST3 de Windows.
net session >nul 2>&1
if %errorlevel% neq 0 (
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
set "DEST=%CommonProgramFiles%\VST3"
if not exist "%DEST%" mkdir "%DEST%"
if exist "%DEST%\UNISON.vst3" rmdir /s /q "%DEST%\UNISON.vst3"
xcopy "%~dp0UNISON.vst3" "%DEST%\UNISON.vst3\" /e /i /q /y >nul
if exist "%DEST%\UNISON.vst3" (
  echo.
  echo UNISON quedo instalado en %DEST%
  echo Abri tu DAW y, si no aparece, hace un rescan de plugins.
) else (
  echo.
  echo No se pudo instalar UNISON.
)
echo.
pause
