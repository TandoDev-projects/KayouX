@echo off
chcp 65001 >nul
title KayouX - 10_general_alt10
cd /d "%~dp0.."
net session >nul 2>&1 || (echo [!] Запустите от имени администратора! & pause & exit /b)
taskkill /f /im winws.exe >nul 2>&1
"bin\winws.exe" --wf-tcp=80,443 --wf-udp=443 --filter-udp=443 --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=bin\quic_initial_www_google_com.bin --new --filter-tcp=443 --hostlist=lists\list-general.txt --dpi-desync=syndata,multisplit --dpi-desync-split-pos=1,sniext+1 --dpi-desync-fake-syndata=bin\tls_clienthello_www_google_com.bin
pause
