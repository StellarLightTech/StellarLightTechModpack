@echo off
cd /d "%~dp0"
if not exist forge-1.12.2-14.23.5.2864.jar (
  echo Install Forge 1.12.2-14.23.5.2864 server here first.
  exit /b 1
)
java -Xms2G -Xmx8G -jar forge-1.12.2-14.23.5.2864.jar nogui
