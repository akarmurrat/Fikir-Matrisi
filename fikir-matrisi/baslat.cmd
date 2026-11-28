@echo off
title Fikir Matrisi (yerel)
cd /d "%~dp0"
echo Fikir Matrisi yerel olarak baslatiliyor...
echo Yapay zeka icin Ollama ya da LM Studio acik olmali.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0dev\serve.ps1" -Root "%~dp0." -Open
pause
