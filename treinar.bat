@echo off
title Barber-Chatbot - Treinamento
echo ===========================================
echo       BARBER-CHATBOT - Treinando modelo
echo ===========================================
echo.

cd /d "%~dp0chatbot"

call venv\Scripts\activate.bat

python -m pip install --force-reinstall "setuptools==67.8.0" -q

echo Treinando modelo Rasa... (pode demorar alguns minutos)
rasa train

echo.
echo ===========================================
echo  Modelo treinado! Agora execute: iniciar.bat
echo ===========================================
pause
