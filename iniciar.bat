@echo off
title Barber-Chatbot
echo ===========================================
echo         BARBER-CHATBOT - Iniciando
echo ===========================================
echo.

cd /d "%~dp0chatbot"

if not exist "venv\Scripts\activate.bat" (
    echo ERRO: Ambiente virtual nao encontrado.
    echo Execute primeiro o arquivo setup.bat
    pause
    exit /b 1
)

if not exist "models" (
    echo ERRO: Nenhum modelo treinado encontrado.
    echo Execute primeiro o arquivo treinar.bat
    pause
    exit /b 1
)

for /f %%i in ('dir /b /o-d "models\*.tar.gz" 2^>nul') do (
    set "MODELO=%%i"
    goto :found
)
:found
if not defined MODELO (
    echo ERRO: Nenhum modelo treinado encontrado.
    echo Execute primeiro o arquivo treinar.bat
    pause
    exit /b 1
)

echo [1/2] Iniciando servidor de acoes (porta 5055)...
start "Actions Server" cmd /k "cd /d "%~dp0chatbot" && call venv\Scripts\activate.bat && rasa run actions"

echo Aguardando actions server iniciar...
timeout /t 5 /nobreak > nul

echo [2/2] Iniciando servidor Rasa (porta 5005)...
start "Rasa Server" cmd /k "cd /d "%~dp0chatbot" && call venv\Scripts\activate.bat && rasa run --cors * --enable-api"

echo.
echo ===========================================
echo  Servidores iniciados!
echo  Abrindo o chatbot no navegador...
echo ===========================================
timeout /t 6 /nobreak > nul

start "" "%~dp0frontend\index.html"
