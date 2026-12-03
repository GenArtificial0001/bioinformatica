@echo off
REM Levanta servidor HTTP local en puerto 8743 para la presentacion web
REM Mata cualquier proceso existente en ese puerto antes de levantar

setlocal enabledelayedexpansion
cd /d "%~dp0presentacion_web"

REM Intenta matar el proceso en puerto 8743 (si existe)
for /f "tokens=5" %%a in ('netstat -aon ^| find "8743"') do (
  taskkill /PID %%a /F 2>nul
)

REM Espera un poquito para liberar el puerto
timeout /t 1 /nobreak >nul

REM Levanta Python http.server
echo.
echo [+] Levantando servidor HTTP en http://localhost:8743
echo [+] Carpeta: %cd%
echo.
python -m http.server 8743

pause
