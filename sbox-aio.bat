@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ========================================
REM CONFIG
REM ========================================
set "REPO_URL=https://github.com/Facepunch/sbox-public.git"
set "FOLDER_NAME=sbox-public"
set "APP_FILE=engine\Sandbox.Engine\Application.cs"
set "PATCH_PS1=%TEMP%\sbox_patch.ps1"

echo ========================================
echo     S^&Box AIO Auto Setup / Updater
echo ========================================
echo.

REM ========================================
REM CHECK GIT
REM ========================================
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [SBOX] Git not found in PATH.
    pause
    exit /b
)

REM ========================================
REM CLONE OR UPDATE
REM ========================================
set "IS_NEW=0"

if not exist "%FOLDER_NAME%" (
    echo [SBOX] Cloning repository...
    git clone %REPO_URL%
    if %errorlevel% neq 0 (
        echo [SBOX] Clone failed.
        pause
        exit /b
    )
    set "IS_NEW=1"
) else (
    echo [SBOX] Repository exists. Updating...
)

cd /d "%FOLDER_NAME%"

REM ========================================
REM GIT CHECK BEFORE STASH
REM ========================================
git rev-parse --is-inside-work-tree >nul 2>&1
if %errorlevel%==0 (
    echo [SBOX] Stashing changes...
    git stash >nul 2>&1
)

REM ========================================
REM PULL LATEST
REM ========================================
echo [SBOX] Checking updates...

set "PULL_OUT=%TEMP%\sbox_pull.txt"
git pull > "%PULL_OUT%"
type "%PULL_OUT%"

set "UPDATED=1"

findstr /C:"Already up to date." "%PULL_OUT%" >nul
if not errorlevel 1 (
    set "UPDATED=0"
)

REM ========================================
REM CREATE PATCH SCRIPT
REM ========================================
echo [SBOX] Creating patch script...

del "%PATCH_PS1%" >nul 2>&1

>>"%PATCH_PS1%" echo $p = "%CD%\%APP_FILE%"
>>"%PATCH_PS1%" echo if (-not (Test-Path $p)) { Write-Host "File missing"; exit 1 }
>>"%PATCH_PS1%" echo $c = [System.IO.File]::ReadAllText($p)
>>"%PATCH_PS1%" echo $c = $c -replace "590830","480"
>>"%PATCH_PS1%" echo [System.IO.File]::WriteAllText($p,$c)

REM ========================================
REM APPLY PATCH
REM ========================================
echo [SBOX] Applying AppID patch...

powershell -NoProfile -ExecutionPolicy Bypass -File "%PATCH_PS1%"

if %errorlevel% neq 0 (
    echo [SBOX] Failed to patch AppID.
    del "%PATCH_PS1%" >nul 2>&1
    pause
    exit /b
)

del "%PATCH_PS1%" >nul 2>&1

REM ========================================
REM BUILD LOGIC
REM ========================================
set "BUILD_NEEDED=0"

if "%IS_NEW%"=="1" set "BUILD_NEEDED=1"
if "%UPDATED%"=="1" set "BUILD_NEEDED=1"
if not exist "game\sbox-dev.exe" set "BUILD_NEEDED=1"

if "%BUILD_NEEDED%"=="1" (
    echo [SBOX] Build required. Running Bootstrap...
    call Bootstrap.bat

    if %errorlevel% neq 0 (
        echo [SBOX] Bootstrap failed.
        pause
        exit /b
    )
) else (
    echo [SBOX] Build already valid. Skipping.
)

REM ========================================
REM LAUNCH
REM ========================================
if exist "game\sbox-dev.exe" (
    echo [SBOX] Launching S^&Box...
    start "" "game\sbox-dev.exe"
) else (
    echo [SBOX] Build missing. Run Bootstrap.bat manually.
)

echo.
echo ========================================
echo Done.
echo ========================================
pause
