@echo off
REM Script para ejecutar Maven desde el proyecto
REM Este script resuelve problemas de acceso en Windows

setlocal enabledelayedexpansion

REM Cambiar al directorio del proyecto
cd /d "%~dp0"

REM Intentar ejecutar con Maven local o global
if exist "mvnw.cmd" (
    echo Ejecutando con Maven Wrapper...
    call mvnw.cmd test -X
) else (
    echo Ejecutando con Maven instalado...
    mvn test -X
)

pause
