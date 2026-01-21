@echo off
REM Script para ejecutar pruebas Karate con Maven y generar reportes HTML
REM Compatible con Windows

setlocal enabledelayedexpansion

echo.
echo ════════════════════════════════════════
echo   Ejecutor de Pruebas Karate
echo ════════════════════════════════════════
echo.

REM Check if mvnw.cmd exists
if not exist "mvnw.cmd" (
    echo Error: mvnw.cmd no encontrado
    echo Asegúrate de estar en la carpeta raíz del proyecto
    pause
    exit /b 1
)

REM Verificar Java
echo Verificando Java...
java -version 2>&1
if errorlevel 1 (
    echo Error: Java no encontrado o no esta en el PATH
    pause
    exit /b 1
)
echo.

echo Directorio actual: %cd%
echo.

echo Limpiando compilaciones anteriores...
call mvnw.cmd clean
echo.

echo Descargando dependencias...
call mvnw.cmd install -DskipTests
echo.

echo Ejecutando todas las pruebas...
call mvnw.cmd test
echo.

echo ════════════════════════════════════════
echo Pruebas completadas
echo ════════════════════════════════════════
echo.

REM Check if reports were generated
if exist "target\karate-reports" (
    echo Reporte Karate generado:
    echo    target\karate-reports\karate-summary.html
)

if exist "target\surefire-reports" (
    echo Reporte Surefire generado:
    echo    target\surefire-reports\index.html
)

echo.

REM Optional: Open report in browser
set /p "open_report=¿Abrir reporte en navegador? (s/n): "
if /i "%open_report%"=="s" (
    if exist "target\karate-reports\karate-summary.html" (
        start "report" "target\karate-reports\karate-summary.html"
    )
)

echo.
pause
