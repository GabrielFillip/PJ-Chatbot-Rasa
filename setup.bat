@echo off
title Barber-Chatbot - Setup
echo ===========================================
echo       BARBER-CHATBOT - Instalacao
echo ===========================================
echo.

cd /d "%~dp0chatbot"

echo [1/3] Criando ambiente virtual Python 3.10...
py -3.10 -m venv venv
if errorlevel 1 (
    echo.
    echo ERRO: Python 3.10 nao encontrado.
    echo Baixe em: https://www.python.org/downloads/release/python-31011/
    echo Marque "Add Python to PATH" durante a instalacao.
    pause
    exit /b 1
)

echo [2/3] Ativando ambiente virtual...
call venv\Scripts\activate.bat

echo [3/3] Instalando Rasa e dependencias (pode demorar varios minutos)...
python -m pip install --upgrade pip
pip install "setuptools<66" wheel
pip install randomname --use-pep517
pip install rasa==3.6.20
pip install setuptools

echo.
echo ===========================================
echo  Instalacao concluida!
echo  Agora execute: treinar.bat
echo ===========================================
pause
