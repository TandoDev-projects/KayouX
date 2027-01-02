@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title KayouX by TandoDev v1.1.0
cd /d "%~dp0"
net session >nul 2>&1 || (powershell -Command "Start-Process '%~f0' -Verb RunAs" & exit /b)

:: === КРУПНЫЙ ЖИРНЫЙ ШРИФТ (24pt) ДЛЯ ОКНА KAYOUX ===
reg add "HKCU\Console\KayouX by TandoDev v1.1.0" /v FaceName /t REG_SZ /d "Lucida Console" /f >nul
reg add "HKCU\Console\KayouX by TandoDev v1.1.0" /v FontSize /t REG_DWORD /d 0x00180000 /f >nul
reg add "HKCU\Console\KayouX by TandoDev v1.1.0" /v FontWeight /t REG_DWORD /d 0x000002bc /f >nul

:: === ВЕРСИЯ И АВТО-ПРОВЕРКА ПОСЛЕДНЕГО РЕЛИЗА НА GITHUB ===
set "VER=1.1.0"
set "BDATE=2027-01-02"
set "GH_PATH=/TandoDev-projects/KayouX/releases"
set "RURL=https://github.com%GH_PATH%"

for /f %%i in ('powershell -Command "[int]((Get-Date)-[datetime]'%BDATE%').TotalDays"') do if %%i GTR 7 goto exp
set "RVER=%VER%"
for /f "delims=" %%v in ('powershell -NoProfile -Command "try{$u=(Invoke-WebRequest -Uri '%RURL%/latest' -MaximumRedirection 0 -ErrorAction SilentlyContinue).Headers.Location; if($u -match 'v?([0-9]+\.[0-9]+\.[0-9]+)'){$matches[1]}else{'%VER%'}}catch{'%VER%'}"') do set "RVER=%%v"

:: === АВТО-СОЗДАНИЕ ВСЕХ СПИСКОВ ===
if not exist "lists" mkdir "lists"
if not exist "lists\autohostlist.txt" type nul > "lists\autohostlist.txt"

if not exist "lists\list-youtube.txt" (
    for %%Y in (youtube.com youtu.be yt.be googlevideo.com gvt1.com gvt2.com ytimg.com ggpht.com https://ggpht.com https://googleapis.com youtube-nocookie.com) do echo %%Y>>"lists\list-youtube.txt"
)
if not exist "lists\list-discord.txt" (
    for %%D in (discord.com discord.gg discord.co discord.media discord.new discord.gift discordapp.com discordapp.net discordcdn.com discordstatus.com dis.gd) do echo %%D>>"lists\list-discord.txt"
)
if not exist "lists\list-general.txt" (
    for %%G in (instagram.com facebook.com twitter.com x.com soundcloud.com spotify.com roblox.com rutracker.org virustotal.com cloudflare-ech.com web.telegram.org) do echo %%G>>"lists\list-general.txt"
)
:: === СБОРКА НЕЗАВИСИМЫХ КАНАЛОВ ===
set "LY=lists\list-youtube.txt"
set "LD=lists\list-discord.txt"
set "LG=lists\list-general.txt"
set "LA=lists\autohostlist.txt"
set "Q=bin\quic_initial_www_google_com.bin"
set "T=bin\tls_clienthello_www_google_com.bin"
set "V=bin\tls_clienthello_vk_com.bin"

set "C_YT=--filter-udp=443 --hostlist=!LY! --dpi-desync=fake --dpi-desync-repeats=8 --dpi-desync-fake-quic=!Q! --new --filter-tcp=80,443 --hostlist=!LY! --dpi-desync=fake,multidisorder --dpi-desync-split-pos=1,midsld --dpi-desync-fooling=badseq --dpi-desync-repeats=6 --dpi-desync-fake-tls=!T!"
set "C_DS=--filter-udp=443 --hostlist=!LD! --dpi-desync=fake --dpi-desync-repeats=8 --dpi-desync-fake-quic=!Q! --new --filter-udp=50000-65535 --filter-l7=discord,stun --dpi-desync=fake --dpi-desync-repeats=8 --new --filter-tcp=80,443 --hostlist=!LD! --dpi-desync=fake,multisplit --dpi-desync-split-pos=1,midsld --dpi-desync-autottl=2 --dpi-desync-fooling=badseq --dpi-desync-fake-tls=!T!"
set "C_OT=--filter-tcp=80,443 --hostlist=!LG! --hostlist-auto=!LA! --hostlist-auto-fail-threshold=2 --dpi-desync=fake,multidisorder --dpi-desync-split-pos=1,midsld --dpi-desync-fooling=badseq --dpi-desync-repeats=6 --dpi-desync-fake-tls=!T! --new --filter-tcp=80,443 --hostlist-auto=!LA! --dpi-desync=syndata,multisplit --dpi-desync-split-pos=1,sniext+1 --dpi-desync-autottl=2 --dpi-desync-fooling=md5sig,badsum --dpi-desync-fake-syndata=!V!"

set "KX_ARGS=--wf-tcp=80,443 --wf-udp=443,50000-65535 !C_YT! --new !C_DS! --new !C_OT!"

:menu
cls
color 0B
echo ==================================================================
echo                     KAYOUX BY TANDODEV [v!VER!]
echo ==================================================================
if not "!RVER!"=="!VER!" (
    echo  [!] ДОСТУПНО ОБНОВЛЕНИЕ: v!RVER! ^(Нажмите 00 для скачивания^)
    echo ==================================================================
)
tasklist /fi "imagename eq winws.exe" | find /i "winws.exe" >nul
if !errorlevel!==0 (
    echo  Статус: [ АКТИВНО ] ^(YouTube + Discord + Web + Auto-Learn^)
) else (
    echo  Статус: [ ОСТАНОВЛЕНО ]
)
echo ==================================================================
echo  [1] Запустить KayouX
echo  [2] Остановить KayouX (STOP)
echo  [3] Умное добавление сайта / сервиса (сам подставит все домены!)
echo  [4] Включить быстрый DNS (Cloudflare 1.1.1.1) + сброс кэша
echo  [5] Сбросить DNS на автоматический (от провайдера)
echo  [6] Добавить в автозапуск Windows
echo  [7] Убрать из автозапуска Windows
echo  [8] Открыть список сайтов (list-general.txt) в Блокноте
echo  [9] Очистить авто-обучение (autohostlist.txt)
if not "!RVER!"=="!VER!" echo  [00] Скачать обновление v!RVER! с GitHub
echo  [0] Выход
echo ==================================================================
set /p c=" Выберите пункт > "

if "!c!"=="1" goto act_start
if "!c!"=="2" goto act_stop
if "!c!"=="3" goto act_smart_add
if "!c!"=="4" goto act_dns_on
if "!c!"=="5" goto act_dns_off
if "!c!"=="6" goto act_srv_on
if "!c!"=="7" goto act_srv_off
if "!c!"=="8" goto act_edit
if "!c!"=="9" goto act_clear
if "!c!"=="00" goto act_upd
if "!c!"=="0" exit /b
goto menu

:act_smart_add
cls
echo ==================================================================
echo               УМНОЕ ДОБАВЛЕНИЕ САЙТА ИЛИ СЕРВИСА
echo ==================================================================
echo  Введите название сервиса или адрес сайта (например:
echo  chatgpt, roblox, spotify, steam, tiktok, twitch, instagram
echo  или любой свой домен вроде example.com)
echo  [0] Назад в меню
echo ==================================================================
set "DOM_IN="
set /p DOM_IN=" Сайт или сервис > "
if not defined DOM_IN goto act_smart_add
if "!DOM_IN!"=="0" goto menu

set "DOM_IN=!DOM_IN:https://=!"
set "DOM_IN=!DOM_IN:http://=!"
set "DOM_IN=!DOM_IN:/=!"
set "PACK=!DOM_IN!"
set "KNOWN=0"
set "W=www."

echo !DOM_IN! | findstr /i "chatgpt openai" >nul && (set "KNOWN=1" & set "PACK=chatgpt.com openai.com https://openai.com https://oaistatic.com oaiusercontent.com")
echo !DOM_IN! | findstr /i "roblox" >nul && (set "KNOWN=1" & set "PACK=roblox.com !W!roblox.com rbxcdn.com https://rbxcdn.com https://roblox.com https://roblox.com")
echo !DOM_IN! | findstr /i "spotify" >nul && (set "KNOWN=1" & set "PACK=spotify.com https://spotify.com scdn.co i.scdn.co audio-ak-spotify-com.akamaized.net")
echo !DOM_IN! | findstr /i "steam" >nul && (set "KNOWN=1" & set "PACK=steampowered.com https://steampowered.com steamcommunity.com steamstatic.com steamcontent.com")
echo !DOM_IN! | findstr /i "tiktok" >nul && (set "KNOWN=1" & set "PACK=tiktok.com !W!tiktok.com tiktokv.com tiktokcdn.com musical.ly byteoversea.com")
echo !DOM_IN! | findstr /i "twitch" >nul && (set "KNOWN=1" & set "PACK=twitch.tv !W!twitch.tv jtvnw.net ttvnw.net")
echo !DOM_IN! | findstr /i "insta" >nul && (set "KNOWN=1" & set "PACK=instagram.com !W!instagram.com cdninstagram.com fbcdn.net")
echo !DOM_IN! | findstr /i "twitter x.com" >nul && (set "KNOWN=1" & set "PACK=x.com twitter.com twimg.com https://twimg.com https://twimg.com t.co")
echo !DOM_IN! | findstr /i "netflix" >nul && (set "KNOWN=1" & set "PACK=netflix.com !W!netflix.com nflxext.com nflximg.net nflxvideo.net")
echo !DOM_IN! | findstr /i "telegram" >nul && (set "KNOWN=1" & set "PACK=telegram.org web.telegram.org t.me desktop.telegram.org telesco.pe")

set "PACK=!PACK:https://=!"
set "PACK=!PACK:http://=!"

echo.
if "!KNOWN!"=="1" (
    echo  [i] Сервис распознан! Добавляем полный пакет доменов:
) else (
    echo  [i] Добавляем домен в список обхода:
)

set /a ADDED=0
for %%W in (!PACK!) do (
    findstr /i /x "%%W" "lists\list-general.txt" >nul
    if errorlevel 1 (
        echo %%W>>"lists\list-general.txt"
        echo   [+] Добавлен: %%W
        set /a ADDED+=1
    ) else (
        echo   [=] Уже есть: %%W
    )
)

echo.
if !ADDED! GTR 0 (
    echo  [OK] Добавлено новых доменов: !ADDED!. Перезапускаем KayouX...
    tasklist /fi "imagename eq winws.exe" | find /i "winws.exe" >nul && (
        taskkill /f /im winws.exe >nul 2>&1
        start "KayouX_Core" /min "bin\winws.exe" !KX_ARGS!
    )
) else (
    echo  [i] Все домены этого сервиса уже были в списке!
)
pause
goto menu

:act_start
taskkill /f /im winws.exe >nul 2>&1
start "KayouX_Core" /min "bin\winws.exe" !KX_ARGS!
echo.
echo  [OK] KayouX успешно запущен!
timeout /t 2 >nul
goto menu

:act_stop
taskkill /f /im winws.exe >nul 2>&1
sc stop WinDivert >nul 2>&1
sc delete WinDivert >nul 2>&1
echo.
echo  [OK] KayouX остановлен, драйвер выгружен.
timeout /t 2 >nul
goto menu

:act_dns_on
for /f "tokens=3*" %%i in ('netsh interface show interface ^| findstr /i "Connected Подключено"') do (
    netsh interface ip set dns name="%%j" static 1.1.1.1 >nul 2>&1
    netsh interface ip add dns name="%%j" 8.8.8.8 index=2 >nul 2>&1
)
ipconfig /flushdns >nul
echo.
echo  [OK] DNS 1.1.1.1 / 8.8.8.8 установлен и кэш очищен!
pause
goto menu

:act_dns_off
for /f "tokens=3*" %%i in ('netsh interface show interface ^| findstr /i "Connected Подключено"') do (
    netsh interface ip set dns name="%%j" dhcp >nul 2>&1
)
ipconfig /flushdns >nul
echo.
echo  [OK] DNS сброшен на автоматический!
pause
goto menu

:act_srv_on
sc stop KayouX_Service >nul 2>&1
sc delete KayouX_Service >nul 2>&1
sc create KayouX_Service binPath= "\"%~dp0bin\winws.exe\" !KX_ARGS!" start= auto
sc start KayouX_Service
echo.
echo  [OK] KayouX установлен в автозапуск Windows!
pause
goto menu

:act_srv_off
sc stop KayouX_Service >nul 2>&1
sc delete KayouX_Service >nul 2>&1
echo.
echo  [OK] Служба автозапуска удалена!
pause
goto menu

:act_edit
notepad "lists\list-general.txt"
goto menu

:act_clear
type nul > "lists\autohostlist.txt"
echo.
echo  [OK] Список авто-обучения очищен!
timeout /t 2 >nul
goto menu

:act_upd
start "" "!RURL!"
goto menu

:exp
cls
color 0C
taskkill /f /im winws.exe >nul 2>&1
echo ==================================================================
echo                [!] СРОК ДЕЙСТВИЯ ВЕРСИИ ИСТЕК [!]
echo ==================================================================
echo  С момента выхода KayouX v!VER! прошло более 7 дней.
echo  Пожалуйста, скачайте актуальную версию на GitHub!
echo.
echo  [1] Открыть страницу скачивания
echo  [0] Выход
echo ==================================================================
set /p e=" Выбор > "
if "!e!"=="1" start "" "!RURL!"
exit /b