@echo off
setlocal
pushd "%~dp0" || exit /b 1
title StellarLightTech Server
set "J=java.exe"
if defined JAVA8_HOME set "J=%JAVA8_HOME%\bin\java.exe"
if defined STL_JAVA set "J=%STL_JAVA%"
"%J%" -Djava.net.useSystemProxies=true -cp server-tools STLServer %*
set "RC=%ERRORLEVEL%"
if "%RC%"=="9009" echo Install 64-bit Java 8 or set JAVA8_HOME.
popd
if "%~1"=="" pause
exit /b %RC%
