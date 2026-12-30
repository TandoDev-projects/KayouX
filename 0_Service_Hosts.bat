@echo off
chcp 65001 >nul
title KayouX - Установка службы

cd /d "%~dp0"

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Запустите этот файл от имени администратора!
    pause
    exit /b
)

echo Удаляем старую службу (если была)...
sc stop "KayouX_Zapret" >nul 2>&1
sc delete "KayouX_Zapret" >nul 2>&1

echo Создаем новую службу автозапуска (Preset 1)...
sc create "KayouX_Obhod" binPath= "\"%~dp0bin\winws.exe\" --wf-tcp=80,443 --wf-udp=443 --filter-udp=443 --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=\"%~dp0bin\quic_initial_www_google_com.bin\" --new --filter-tcp=443 --dpi-desync=fake,split2 --dpi-desync-ttl=4 --dpi-desync-fake-tls=\"%~dp0bin\tls_clienthello_www_google_com.bin\"" start= auto
sc start "KayouX_Obhod"

echo.
echo Служба KayouX_Obhod установлена и запущена!
pause
