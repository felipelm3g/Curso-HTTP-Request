@echo off
setlocal

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo Este script precisa ser executado como Administrador.
  echo Clique com o botao direito e escolha "Executar como administrador".
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072; if (-not (Get-Command choco -ErrorAction SilentlyContinue)) { iex ((New-Object Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1')) }"
if %errorlevel% neq 0 exit /b %errorlevel%

if exist "%ChocolateyInstall%\bin\refreshenv.cmd" call "%ChocolateyInstall%\bin\refreshenv.cmd"

choco install -y git php
if %errorlevel% neq 0 exit /b %errorlevel%

if exist "%ChocolateyInstall%\bin\refreshenv.cmd" call "%ChocolateyInstall%\bin\refreshenv.cmd"

echo.
echo Instalacao finalizada. Se php/git nao forem encontrados abaixo, feche e reabra o terminal.
echo.

php -v
git --version

pause
