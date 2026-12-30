@echo off
chcp 65001 >nul
title KayouX - Проверка сборки

cd /d "%~dp0"
echo Проверяем файлы сборки KayouX by TandoDev...

set "MISSING=0"
for %%F in (
    "bin\winws.exe"
    "bin\WinDivert.dll"
    "bin\WinDivert64.sys"
    "bin\cygwin1.dll"
    "bin\quic_initial_www_google_com.bin"
    "bin\tls_clienthello_www_google_com.bin"
) do (
    if not exist %%F (
        echo [ОШИБКА] Не найден файл: %%~F
        set "MISSING=1"
    )
)

if "%MISSING%"=="1" (
    echo.
    echo Проверьте папку bin\ и скопируйте недостающие файлы!
) else (
    echo.
    echo [OK] Все базовые файлы на месте! Сборка готова к работе.
)
pause
