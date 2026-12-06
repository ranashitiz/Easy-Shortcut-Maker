@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"

:: ---------------- SETTINGS ----------------
:: 1 = name the shortcut after the game's folder  (e.g. "Cyberpunk 2077")
:: 0 = name the shortcut after the .exe file      (e.g. "game_x64")
set "USE_FOLDER_NAME=1"
:: ------------------------------------------

set count=0

:: Find all .exe files in this folder (skipping common non-game executables)
for /f "delims=" %%f in ('dir /b /a-d "*.exe" 2^>nul ^| findstr /i /v /r "unins crash vc_redist vcredist dxsetup dotnet redist setup installer helper"') do (
    set /a count+=1
    set "exe!count!=%%f"
)

if !count! EQU 0 (
    echo No game executable found in this folder.
    pause
    exit /b
)

if !count! EQU 1 (
    set "choice=1"
) else (
    echo Found the following executables in this folder:
    echo.
    for /l %%i in (1,1,!count!) do (
        call echo   [%%i] %%exe%%i%%
    )
    echo.
    set /p "choice=Enter the number of the executable to create a shortcut for: "
)

call set "exeName=%%exe!choice!%%"

if not defined exeName (
    echo Invalid selection.
    pause
    exit /b
)

set "GAME_DIR=%~dp0"
set "GAME_EXE=!GAME_DIR!!exeName!"
set "GAME_NAME=!exeName:~0,-4!"

:: Optionally use the folder name for the shortcut instead of the exe name
if "!USE_FOLDER_NAME!"=="1" (
    set "FOLDER_NAME="
    for %%I in ("!GAME_DIR!.") do set "FOLDER_NAME=%%~nxI"
    if defined FOLDER_NAME set "GAME_NAME=!FOLDER_NAME!"
)

echo.
echo Creating shortcut "!GAME_NAME!" for !exeName! ...

powershell -NoProfile -Command "$d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -COM WScript.Shell).CreateShortcut((Join-Path $d ($env:GAME_NAME + '.lnk'))); $s.TargetPath=$env:GAME_EXE; $s.WorkingDirectory=$env:GAME_DIR; $s.IconLocation=($env:GAME_EXE + ',0'); $s.Save()"

if errorlevel 1 (
    echo Failed to create the shortcut.
) else (
    echo Shortcut created on your Desktop!
)

endlocal
pause