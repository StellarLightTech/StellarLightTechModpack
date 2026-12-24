@echo off
setlocal
cd /d "%~dp0"
if exist packwiz-dev\tools\sync.py cd packwiz-dev
if not defined HTTP_PROXY set "HTTP_PROXY=http://127.0.0.1:7897"
if not defined HTTPS_PROXY set "HTTPS_PROXY=http://127.0.0.1:7897"
set "GAME=%~1"
if not defined GAME set "GAME=%CD%\.\.\.minecraft"
python -X utf8 tools\sync.py pull "%GAME%"
set "RC=%ERRORLEVEL%"
if "%~1"=="" pause
exit /b %RC%
