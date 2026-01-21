@echo off
REM Script alternativo para ejecutar Maven
REM Busca Maven en rutas comunes o usa la versión instalada

setlocal enabledelayedexpansion

cd /d "%~dp0"

REM Verificar si Maven está disponible
where mvn >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo Ejecutando con Maven instalado...
    call mvn test
) else (
    REM Buscar Maven en Program Files
    set MAVEN_HOME=
    for /d %%i in ("C:\Program Files\*maven*") do (
        set MAVEN_HOME=%%i
        goto found
    )
    
    for /d %%i in ("C:\Program Files (x86)\*maven*") do (
        set MAVEN_HOME=%%i
        goto found
    )
    
    :found
    if defined MAVEN_HOME (
        echo Ejecutando con Maven desde: !MAVEN_HOME!
        call "!MAVEN_HOME!\bin\mvn.cmd" test
    ) else (
        echo ERROR: Maven no encontrado en PATH
        echo Por favor instala Maven desde: https://maven.apache.org/download.cgi
        pause
    )
)

pause
