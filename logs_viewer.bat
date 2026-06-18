@echo off
chcp 65001 >nul
title DayZ Server Logs Viewer

echo ==========================================
echo DayZ Server Logs Viewer
echo ==========================================
echo.

:menu
echo Що показати?
echo.
echo 1 - Останні помилки
echo 2 - Всі останні логи
echo 3 - Адмін-лог: хто що робив
echo 4 - NetLog: підключення/відключення
echo 5 - Script log
echo 6 - Server console log
echo 7 - Live режим помилок
echo 8 - Вийти
echo.

set /p choice=Вибери пункт: 

if "%choice%"=="1" goto errors
if "%choice%"=="2" goto all
if "%choice%"=="3" goto admin
if "%choice%"=="4" goto net
if "%choice%"=="5" goto script
if "%choice%"=="6" goto console
if "%choice%"=="7" goto live
if "%choice%"=="8" exit

goto menu

:errors
cls
echo ===== ОСТАННІ ПОМИЛКИ =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include '*.log','*.RPT','*.ADM' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 5 | ForEach-Object { Write-Host ''; Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 80 | Select-String -Pattern 'error|warning|cannot|missing|exception|crash|unknown|failed|NULL pointer' -CaseSensitive:$false }"
pause
cls
goto menu

:all
cls
echo ===== ВСІ ОСТАННІ ЛОГИ =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include '*.log','*.RPT','*.ADM' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 5 | ForEach-Object { Write-Host ''; Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 120 }"
pause
cls
goto menu

:admin
cls
echo ===== ADMIN LOG =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include '*.ADM' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object { Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 150 }"
pause
cls
goto menu

:net
cls
echo ===== NET LOG =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include '*net*.log','*.RPT' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 3 | ForEach-Object { Write-Host ''; Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 120 | Select-String -Pattern 'connect|disconnect|player|steam|battleye|kick|timeout' -CaseSensitive:$false }"
pause
cls
goto menu

:script
cls
echo ===== SCRIPT LOG =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include 'script*.log' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object { Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 200 }"
pause
cls
goto menu

:console
cls
echo ===== SERVER CONSOLE LOG =====
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include 'server_console*.log' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object { Write-Host '---' $_.FullName; Get-Content $_.FullName -Tail 200 }"
pause
cls
goto menu

:live
cls
echo ===== LIVE РЕЖИМ ПОМИЛОК =====
echo Натисни Ctrl + C щоб вийти
echo.
powershell -NoProfile -Command "Get-ChildItem -Path 'profiles' -Include '*.log','*.RPT','*.ADM' -Recurse -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object { Get-Content $_.FullName -Wait -Tail 20 | Select-String -Pattern 'error|warning|cannot|missing|exception|crash|unknown|failed|NULL pointer|connect|disconnect|kick' -CaseSensitive:$false }"
pause
cls
goto menu