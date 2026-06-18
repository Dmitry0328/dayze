@echo off
chcp 65001 >nul
title DayZ Server - Sportik PVE

echo ==========================================
echo Запуск DayZ Server...
echo ==========================================

if not exist "DayZServer_x64.exe" (
    echo [ERROR] Не знайдено DayZServer_x64.exe
    pause
    exit /b
)

if not exist "serverDZ.cfg" (
    echo [ERROR] Не знайдено serverDZ.cfg
    pause
    exit /b
)

if not exist "profiles" mkdir profiles
if not exist "logs" mkdir logs

echo.
echo Перевірка модів...
echo.

for %%M in (
    @CF
    @VPPAdminTools
    @CodeLock
    @VilnyiZSelaPVE
    @DabsFramework
    @DayZ-Expansion-Core
    @DayZ-Expansion-Navigation
    @EarlyWinterorlateFallinChernarus
) do (
    if not exist "%%M" (
        echo [WARNING] Не знайдена папка мода: %%M
    ) else (
        echo [OK] %%M
    )
)

echo.
echo ==========================================
echo Запуск сервера...
echo ==========================================
echo.

start "DayZ Server" DayZServer_x64.exe ^
-config=serverDZ.cfg ^
-port=2302 ^
-profiles=profiles ^
-mod=@CF;@DabsFramework;@DayZ-Expansion-Core;@DayZ-Expansion-Navigation;@VPPAdminTools;@CodeLock;@VilnyiZSelaPVE;@EarlyWinterorlateFallinChernarus ^
-adminLog ^
-netLog ^
-freezecheck

echo Очікування запуску сервера...
timeout /t 10 >nul

tasklist /FI "IMAGENAME eq DayZServer_x64.exe" | find /I "DayZServer_x64.exe" >nul

if errorlevel 1 (
    echo.
    echo ==========================================
    echo [ERROR] Сервер НЕ запустився!
    echo Перевір логи через logs_viewer.bat
    echo ==========================================
) else (
    echo.
    echo ==========================================
    echo [OK] Сервер успішно запущений.
    echo IP: 127.0.0.1:2302
    echo Назва: TEST PVE DIMKA
    echo ==========================================
)

echo.
echo Для перегляду помилок використовуй logs_viewer.bat
echo.

pause