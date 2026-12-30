@echo off
chcp 65001 >nul
title KayouX by TandoDev
cd /d "%~dp0"
net session >nul 2>&1 || (powershell -Command "Start-Process '%~f0' -Verb RunAs" & exit /b)

:menu
cls
echo === KAYOUX BY TANDODEV ===
echo [1] Операторы РФ (по 2 варианта на каждого провайдера)
echo [2] Запустить пресет из папки presets\
echo [3] Настройки (Автозапуск, Списки, Удалить все пресеты)
echo [4] Остановить (STOP)
echo [0] Выход
set /p c="Выбор: "
if "%c%"=="1" goto ops
if "%c%"=="2" goto prs
if "%c%"=="3" goto cfg
if "%c%"=="4" (taskkill /f /im winws.exe >nul 2>&1 & sc stop WinDivert >nul 2>&1 & sc delete WinDivert >nul 2>&1 & echo Остановлено! & timeout /t 2 >nul & goto menu)
if "%c%"=="0" exit /b
goto menu

:ops
cls
echo === ВЫБОР ОПЕРАТОРА РФ (2 ВАРИАНТА НА КАЖДОГО) ===
echo  [1] Уфанет (v1 - TS)             [2] Уфанет (v2 - BadSeq)
echo  [3] Ростелеком / МГТС (v1)       [4] Ростелеком / МГТС (v2)
echo  [5] Дом.ру / ТТК (v1)            [6] Дом.ру / ТТК (v2)
echo  [7] Билайн (v1)                  [8] Билайн (v2)
echo  [9] МТС (v1)                    [10] МТС (v2)
echo [11] МегаФон / Yota (v1)         [12] МегаФон / Yota (v2)
echo [13] Tele2 / Т2 (v1)             [14] Tele2 / Т2 (v2)
echo [15] Универсальный (v1 - Combo)  [16] Универсальный (v2 - Soft)
echo  [0] Назад
set /p o="Номер профиля: "
if "%o%"=="0" goto menu
taskkill /f /im winws.exe >nul 2>&1
set "B=bin\winws.exe"
set "L=lists\list-general.txt"
set "Q=bin\quic_initial_www_google_com.bin"
set "T=bin\tls_clienthello_www_google_com.bin"
set "V=bin\tls_clienthello_vk_com.bin"
set "U=--wf-tcp=80,443 --wf-udp=443,50000-50100 --filter-udp=443 --hostlist=%L% --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=%Q% --new --filter-udp=50000-50100 --filter-l7=discord,stun --dpi-desync=fake --dpi-desync-repeats=6 --new"

if "%o%"=="1" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multidisorder --dpi-desync-split-pos=1,midsld --dpi-desync-fooling=ts --dpi-desync-repeats=6 --dpi-desync-fake-tls=%T%
if "%o%"=="2" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multidisorder --dpi-desync-split-pos=1,midsld --dpi-desync-fooling=badseq --dpi-desync-repeats=6 --dpi-desync-fake-tls=%T%
if "%o%"=="3" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multisplit --dpi-desync-split-pos=1,midsld --dpi-desync-autottl=2 --dpi-desync-fooling=badseq --dpi-desync-fake-tls=%T%
if "%o%"=="4" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=multisplit --dpi-desync-split-seqovl=652 --dpi-desync-split-pos=2 --dpi-desync-split-seqovl-pattern=%T%
if "%o%"=="5" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,fakeddisorder --dpi-desync-split-pos=2 --dpi-desync-ttl=5 --dpi-desync-fake-tls=%T%
if "%o%"=="6" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multisplit --dpi-desync-split-seqovl=568 --dpi-desync-split-pos=1 --dpi-desync-fooling=badsum --dpi-desync-fake-tls=%V%
if "%o%"=="7" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,fakedsplit --dpi-desync-autottl=2 --dpi-desync-fooling=md5sig --dpi-desync-fake-tls=%T%
if "%o%"=="8" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,disorder2 --dpi-desync-ttl=4 --dpi-desync-fooling=badseq --dpi-desync-fake-tls=%V%
if "%o%"=="9" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=multisplit --dpi-desync-split-pos=2 --dpi-desync-split-seqovl=336 --dpi-desync-split-seqovl-pattern=%T%
if "%o%"=="10" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,split2 --dpi-desync-ttl=3 --dpi-desync-fooling=datanoack --dpi-desync-fake-tls=%T%
if "%o%"=="11" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=syndata,multisplit --dpi-desync-split-pos=1,sniext+1 --dpi-desync-fake-syndata=%T%
if "%o%"=="12" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multisplit --dpi-desync-split-pos=sniext+1 --dpi-desync-autottl=2 --dpi-desync-fake-tls=%V%
if "%o%"=="13" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,disorder2 --dpi-desync-fooling=badsum --dpi-desync-fake-tls=%V%
if "%o%"=="14" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fakedsplit --dpi-desync-split-pos=1 --dpi-desync-fooling=badseq --dpi-desync-fake-tls=%T%
if "%o%"=="15" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=fake,multisplit --dpi-desync-split-seqovl=652 --dpi-desync-split-pos=2 --dpi-desync-autottl=2 --dpi-desync-fake-tls=%T%
if "%o%"=="16" start "KX" /min "%B%" %U% --filter-tcp=80,443 --hostlist=%L% --dpi-desync=split2 --dpi-desync-split-pos=2 --dpi-desync-fooling=badseq
echo [OK] Профиль #%o% запущен в фоне! & timeout /t 2 >nul & goto menu

:prs
cls
setlocal enabledelayedexpansion
set n=0
for %%f in ("presets\*.bat") do (set /a n+=1 & set "f_!n!=%%~f" & echo [!n!] %%~nxf)
echo [0] Назад
set /p p="Номер пресета: "
if "%p%"=="0" (endlocal & goto menu)
if defined f_%p% (start "" "!f_%p%!" & endlocal & timeout /t 2 >nul & goto menu)
endlocal & goto prs

:cfg
cls
echo [1] Добавить в автозапуск (Уфанет)   [2] Убрать из автозапуска
echo [3] Список сайтов (list-general)    [4] Исключения (list-exclude)
echo [5] УДАЛИТЬ ВСЕ ПРЕСЕТЫ (presets\)  [0] Назад
set /p s="Настройка: "
if "%s%"=="1" (sc stop KX >nul 2>&1 & sc delete KX >nul 2>&1 & sc create KX binPath= "\"%~dp0bin\winws.exe\" --wf-tcp=80,443 --wf-udp=443,50000-50100 --filter-udp=443 --hostlist=\"%~dp0lists\list-general.txt\" --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-fake-quic=\"%~dp0bin\quic_initial_www_google_com.bin\" --new --filter-tcp=80,443 --hostlist=\"%~dp0lists\list-general.txt\" --dpi-desync=fake,multidisorder --dpi-desync-split-pos=1,midsld --dpi-desync-fooling=ts --dpi-desync-repeats=6 --dpi-desync-fake-tls=\"%~dp0bin\tls_clienthello_www_google_com.bin\"" start= auto & sc start KX & pause & goto cfg)
if "%s%"=="2" (sc stop KX >nul 2>&1 & sc delete KX >nul 2>&1 & echo Удалено! & pause & goto cfg)
if "%s%"=="3" (notepad "lists\list-general.txt" & goto cfg)
if "%s%"=="4" (notepad "lists\list-exclude.txt" & goto cfg)
if "%s%"=="5" (set /p y="Удалить ВСЕ пресеты? (Y/N): " & if /i "%y%"=="Y" (del /f /q "presets\*.bat" "presets\*.cmd" >nul 2>&1 & echo Очищено!) & pause & goto cfg)
if "%s%"=="0" goto menu
goto cfg
