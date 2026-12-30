@echo off
chcp 65001 >nul
title KayouX - Остановка

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Запустите этот файл от имени администратора!
    pause
    exit /b
)

echo Останавливаем winws.exe и драйвер WinDivert...
taskkill /f /im winws.exe >nul 2>&1
sc stop WinDivert >nul 2>&1
sc delete WinDivert >nul 2>&1

echo Готово! Всё остановлено.
timeout /t 2 >nul
