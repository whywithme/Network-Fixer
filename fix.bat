@echo off
chcp 65001 >nul
title Network Fixer / Repair Tool
color 1f

:language_select
cls
echo ==========================================
echo    SELECT LANGUAGE / ВЫБЕРИТЕ ЯЗЫК
echo ==========================================
echo.
echo [1] English
echo [2] Русский
echo.
set /p lang="Type 1 or 2 and press Enter: "

if "%lang%"=="1" goto set_en
if "%lang%"=="2" goto set_ru
goto language_select

:: --- ENGLISH TEXT SETTINGS ---
:set_en
set txt_header=NETWORK REPAIR TOOL
set txt_admin=Please run this script as ADMINISTRATOR!
set txt_start=Press any key to start...
set txt_step1=1. Resetting IP address...
set txt_step2=2. Flushing DNS cache...
set txt_step3=3. Resetting TCP/IP protocols...
set txt_step4=4. Resetting Winsock (fixes connection errors)...
set txt_done=DONE! PLEASE RESTART YOUR COMPUTER.
goto start_process

:: --- НАСТРОЙКИ РУССКОГО ТЕКСТА ---
:set_ru
set txt_header=ИНСТРУМЕНТ ВОССТАНОВЛЕНИЯ СЕТИ
set txt_admin=Запустите этот скрипт от имени АДМИНИСТРАТОРА!
set txt_start=Нажмите любую кнопку для начала...
set txt_step1=1. Сброс IP адреса...
set txt_step2=2. Очистка кэша DNS...
set txt_step3=3. Сброс протоколов TCP/IP...
set txt_step4=4. Сброс Winsock (частая причина сбоев)...
set txt_done=ГОТОВО! ПЕРЕЗАГРУЗИТЕ КОМПЬЮТЕР.
goto start_process

:: --- ОСНОВНАЯ ЧАСТЬ ПРОГРАММЫ ---
:start_process
cls
echo ==========================================
echo    %txt_header%
echo ==========================================
echo %txt_admin%
echo.
echo %txt_start%
pause >nul
echo.

echo %txt_step1%
ipconfig /release
ipconfig /renew
echo.

echo %txt_step2%
ipconfig /flushdns
echo.

echo %txt_step3%
netsh int ip reset
echo.

echo %txt_step4%
netsh winsock reset
echo.

echo ==========================================
echo    %txt_done%
echo ==========================================
pause