@echo off
chcp 65001 >nul
title KayouX - 14_discord_voice_fix
cd /d "%~dp0.."
net session >nul 2>&1 || (echo [!] Запустите от имени администратора! & pause & exit /b)
taskkill /f /im winws.exe >nul 2>&1
"bin\winws.exe" --wf-tcp=80,443 --wf-udp=443,50000-50100 --filter-udp=443 --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=bin\quic_initial_www_google_com.bin --new --filter-udp=50000-50100 --filter-l7=discord,stun --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-discord=bin\discord-ip-discovery-with-port.bin --new --filter-tcp=443 --hostlist=lists\list-general.txt --dpi-desync=fake,split2 --dpi-desync-autottl=2 --dpi-desync-fake-tls=bin\tls_clienthello_www_google_com.bin
pause
