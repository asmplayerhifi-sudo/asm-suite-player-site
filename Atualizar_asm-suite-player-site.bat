@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title Atualizar asm-suite-player-site (Git)

set "PROJ_DIR=%~dp0"
if "%PROJ_DIR:~-1%"=="\" set "PROJ_DIR=%PROJ_DIR:~0,-1%"

set "ECO_ROOT="
set "SCRIPTS_DIR="
call :FIND_SCRIPTS "%PROJ_DIR%\.."
if not defined SCRIPTS_DIR call :FIND_SCRIPTS "%PROJ_DIR%\..\.."
if not defined SCRIPTS_DIR (
    echo [ERRO] Pasta _scripts nao localizada a partir de "%PROJ_DIR%".
    pause
    exit /b 1
)
goto :AFTER_SCRIPTS

:FIND_SCRIPTS
set "_BASE=%~f1"
if exist "%_BASE%\_scripts\repos_manifest.json" (
    set "ECO_ROOT=%_BASE%"
    set "SCRIPTS_DIR=%_BASE%\_scripts"
    exit /b 0
)
if exist "%_BASE%\dev-scripts\repos_manifest.json" (
    set "ECO_ROOT=%_BASE%"
    set "SCRIPTS_DIR=%_BASE%\dev-scripts"
    exit /b 0
)
for /d %%S in ("%_BASE%\*") do if not defined SCRIPTS_DIR if /I not "%%~xS"==".old" if /I not "%%~xS"==".bak" if /I not "%%~xS"==".backup" if /I not "%%~xS"==".tmp" if exist "%%~fS\repos_manifest.json" (
    set "ECO_ROOT=%_BASE%"
    set "SCRIPTS_DIR=%%~fS"
)
exit /b 0

:AFTER_SCRIPTS

set "_SL_BAT=%SCRIPTS_DIR%\helpers\_script_log.bat"
if exist "%_SL_BAT%" call "%_SL_BAT%" init "Atualizar_asm-suite-player-site.bat" "%~1 %~2"

where git >nul 2>nul
if errorlevel 1 (
    if exist "%_SL_BAT%" call "%_SL_BAT%" end "Atualizar_asm-suite-player-site.bat" "1" "Git nao encontrado no PATH"
    echo [ERRO] Git nao encontrado no PATH.
    pause
    exit /b 1
)

set "MODE=pull"
set "INTERACTIVE="
if "%~1"=="" goto :MENU

:PARSE_ARGS
if "%~1"=="" goto :RUN
if /I "%~1"=="--help" goto :SHOW_HELP
if /I "%~1"=="-h" goto :SHOW_HELP
if /I "%~1"=="--status" set "MODE=status" & shift & goto :PARSE_ARGS
if /I "%~1"=="--check" set "MODE=status" & shift & goto :PARSE_ARGS
if /I "%~1"=="--pull" set "MODE=pull" & shift & goto :PARSE_ARGS
if /I "%~1"=="--rebase" set "MODE=rebase" & shift & goto :PARSE_ARGS
if exist "%_SL_BAT%" call "%_SL_BAT%" end "Atualizar_asm-suite-player-site.bat" "1" "Opcao invalida: %~1"
echo [ERRO] Opcao invalida: "%~1"
exit /b 1

:MENU
cls
echo ============================================================================
echo   ATUALIZAR asm-suite-player-site (GIT)
echo   Projeto : %PROJ_DIR%
echo   Scripts : %SCRIPTS_DIR%
echo ============================================================================
echo.
echo   [1] Atualizar asm-suite-player-site (git pull --ff-only)
echo   [2] Atualizar asm-suite-player-site com rebase (git pull --rebase --autostash)
echo   [3] Verificar apenas status remoto (--status)
echo   [0] Sair
echo ============================================================================
set "CH="
set /p "CH=Escolha a operacao (0-3): "
if "%CH%"=="" goto :MENU
if "%CH%"=="0" (
    if exist "%_SL_BAT%" call "%_SL_BAT%" end "Atualizar_asm-suite-player-site.bat" "0" "menu_exit"
    exit /b 0
)
if "%CH%"=="1" set "MODE=pull" & set "INTERACTIVE=1" & goto :RUN
if "%CH%"=="2" set "MODE=rebase" & set "INTERACTIVE=1" & goto :RUN
if "%CH%"=="3" set "MODE=status" & set "INTERACTIVE=1" & goto :RUN
echo [ERRO] Opcao invalida: "%CH%"
pause
goto :MENU

:RUN
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPTS_DIR%\helpers\_update_repo.ps1" -Mode "%MODE%" -RepoDir "%PROJ_DIR%" -RepoName "asm-suite-player-site" -ScriptsRoot "%SCRIPTS_DIR%" -EcoRoot "%ECO_ROOT%"
set "_RC=%ERRORLEVEL%"
if exist "%_SL_BAT%" call "%_SL_BAT%" end "Atualizar_asm-suite-player-site.bat" "%_RC%" "mode=%MODE%"
if defined INTERACTIVE (
    echo.
    pause
)
exit /b %_RC%

:SHOW_HELP
echo Uso: Atualizar_asm-suite-player-site.bat [--pull ^| --rebase ^| --status ^| --check]
echo Atualiza o repositorio asm-suite-player-site (%PROJ_DIR%) via Git.
exit /b 0
