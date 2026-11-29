@echo off
setlocal EnableExtensions DisableDelayedExpansion
title victory VVV - quick setup / selector

set "REPO=%~dp0"
if "%REPO:~-1%"=="\" set "REPO=%REPO:~0,-1%"
set "CFG=%REPO%\game-path.txt"

echo ============================================================================
echo   victory VVV  -  VIctory-NVIDIA 923e38c (C5FF280B)
echo   RTX 3060 Ti 8GB / 16GB RAM
echo ============================================================================
echo.

set "EXE=%REPO%\victory.exe"
if not exist "%EXE%" set "EXE=%REPO%\target\release\victory.exe"
if not exist "%EXE%" (
  echo ERROR: victory.exe not found. Put it beside this file.
  pause
  exit /b 1
)

:menu
echo Select what to run:
echo   [1] Auto setup + play  (recommended - find game, save, warm, launch)
echo   [2] Play (use saved game path, no menu next time)
echo   [3] Choose game folder manually (game_scarlett_master.exe)
echo   [4] Clear saved game path
echo   [5] Exit
echo.
if exist "%CFG%" (
  set /p "SAVED=" < "%CFG%"
  echo  Saved game: %SAVED%
  echo.
)
set "CHOICE="
set /p "CHOICE=Enter 1-5: "
if "%CHOICE%"=="1" goto auto
if "%CHOICE%"=="2" goto play
if "%CHOICE%"=="3" goto choose
if "%CHOICE%"=="4" goto clear
if "%CHOICE%"=="5" exit /b 0
echo Invalid choice.
echo.
goto menu

:choose
echo.
echo Drag game_scarlett_master.exe onto this window, or type its full path.
set "GAMEPATH="
set /p "GAMEPATH=Game exe path: "
set "GAMEPATH=%GAMEPATH:"=%"
if not exist "%GAMEPATH%" (
  echo Not found: %GAMEPATH%
  pause
  goto menu
)
for %%F in ("%GAMEPATH%") do set "GAMEDIR=%%~dpF"
if "%GAMEDIR:~-1%"=="\" set "GAMEDIR=%GAMEDIR:~0,-1%"
>"%CFG%" echo %GAMEDIR%
echo Saved game folder: %GAMEDIR%
echo.
goto menu

:clear
if exist "%CFG%" del "%CFG%" /f /q
echo Saved game path cleared.
echo.
goto menu

:auto
echo.
echo Searching for game_scarlett_master.exe ...
set "GAMEDIR="
for %%D in (
  "%REPO%"
  "%REPO%\.."
  "%CD%"
  "%USERPROFILE%\Downloads\GTA6.Xbox.v1.0.2.1-CYBERLEEK"
  "%USERPROFILE%\Downloads"
  "C:\Games"
  "D:\"
  "E:\"
) do (
  if not defined GAMEDIR if exist "%%~D\game_scarlett_master.exe" set "GAMEDIR=%%~D"
)
if not defined GAMEDIR (
  echo Game not found automatically.
  goto choose
)
>"%CFG%" echo %GAMEDIR%
echo Auto-detected game folder: %GAMEDIR%
echo Saved to %CFG%
echo.
goto play

:play
if not exist "%CFG%" (
  echo No saved game path. Run Auto setup (1) first.
  pause
  goto menu
)
set /p "GAMEDIR=" < "%CFG%"
set "GAME=%GAMEDIR%\game_scarlett_master.exe"
if not exist "%GAME%" (
  echo Game missing at %GAME%
  echo Run Auto setup (1) or Choose (3) again.
  pause
  goto menu
)
echo Launching: %GAME%
echo.
call "%REPO%\Play-RTX3060Ti.bat"
exit /b %errorlevel%
