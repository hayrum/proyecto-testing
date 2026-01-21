@REM Licensed to the Apache Software Foundation (ASF)
@REM under one or more contributor license agreements.
@REM See the NOTICE file distributed with this work
@REM for additional information regarding copyright ownership.

@echo off
setlocal enabledelayedexpansion

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%

@REM Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >nul 2>&1
if "%ERRORLEVEL%"=="0" goto init

echo.
echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto init

echo.
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
echo.
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.

goto fail

:init
@REM Get command-line arguments, handling Windows variants

if not "%OS%"=="Windows_NT" goto win9xME_args

:win9xME_args
@REM Slurp the command line arguments.
set CMD_LINE_ARGS=
set _SKIP=2

:win9xME_args_slurp
if "x%~1"=="x" goto execute

set CMD_LINE_ARGS=%*

:execute
@REM Setup the command line

set CLASSWORLDS_JAR=%APP_HOME%\.mvn\wrapper\maven-wrapper.jar
set CLASSWORLDS_PROPERTIES=%APP_HOME%\.mvn\wrapper\maven-wrapper.properties

cd /d "%APP_HOME%"

%JAVA_EXE% %MAVEN_OPTS% -classpath %CLASSWORLDS_JAR% "-Dclassworlds.conf=%CLASSWORLDS_PROPERTIES%" "-Dmaven.home=%APP_HOME%" org.apache.maven.wrapper.MavenWrapperMain %CMD_LINE_ARGS%

if "%ERRORLEVEL%"=="0" goto mainEnd

:fail
rem Set variable MAVEN_EXIT_ERROR_CODE if you want to use it outside this script
if not ""=="%MAVEN_EXIT_ERROR_CODE%" (
  set EXIT_CODE=%MAVEN_EXIT_ERROR_CODE%
) else (
  set EXIT_CODE=1
)

if not ""=="%MAVEN_TERM_OFFSET%" (
  %SYSTEMROOT%\System32\cmd.exe /C "exit /b %EXIT_CODE%"
  goto errorEnd
)

exit /b %EXIT_CODE%

:mainEnd
if "%OS%"=="Windows_NT" endlocal

:errorEnd
