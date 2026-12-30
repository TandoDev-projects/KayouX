@echo off
chcp 65001 >nul
title KayouX - 15_mgts_rostelecom
cd /d "%~dp0.."
net session >nul 2>&1 || (echo [!] Запустите от имени администратора! & pause & exit /b)
taskkill /f /im winws.exe >nul 2>&1
"bin\winws.exe" --wf-tcp=80,443 --wf-udp=443 --filter-udp=443 --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=bin\quic_initial_www_google_com.bin --new --filter-tcp=443 --hostlist=lists\list-general.txt --dpi-desync=fake,multisplit --dpi-desync-split-pos=1,midsld --dpi-desync-autottl=2 --dpi-desync-fooling=badseq --dpi-desync-fake-tls=bin\tls_clienthello_www_google_com.bin
pause
