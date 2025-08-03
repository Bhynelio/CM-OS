@echo off
title CM-OS v1.0
mode con cols=80 lines=30
color 0a
setlocal enabledelayedexpansion

:: Инициализация системы
if not exist "CM-OS_Data\CMOS32\Users" mkdir "CM-OS_Data\CMOS32\Users"
if not exist "CM-OS_Data\CMOS32\Notepads" mkdir "CM-OS_Data\CMOS32\Notepads"
if not exist "CM-OS_Data\CMOS32\Games" mkdir "CM-OS_Data\CMOS32\Games"

:: Авторизация
:login
cls
echo.
echo   === CM-OS Login ===
echo.
if not exist "CM-OS_Data\CMOS32\Users\%username%.usr" (
    set /p "username=Create username: "
    set /p "password=Set password: "
    echo !password! > "CM-OS_Data\CMOS32\Users\!username!.usr"
) else (
    set /p "password=Enter password: "
    set /p "stored_pass=<CM-OS_Data\CMOS32\Users\!username!.usr"
    if not "!password!"=="!stored_pass!" (
        echo Invalid password!
        timeout /t 2 >nul
        goto login
    )
)

:: Главное меню
:main_menu
cls
echo.
echo   === CM-OS v1.0 ===
echo   User: !username!
echo.
echo   1. Calculator
echo   2. Notepad
echo   3. Snake Game
echo   4. Settings
echo   5. Shutdown
echo.
set /p "choice=Select: "

if "!choice!"=="1" goto calculator
if "!choice!"=="2" goto notepad
if "!choice!"=="3" goto snake_game
if "!choice!"=="4" goto settings
if "!choice!"=="5" exit
goto main_menu

:: [Остальные функции как в предыдущей версии...]
