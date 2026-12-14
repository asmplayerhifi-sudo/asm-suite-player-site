@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title ASM SUITE PLAYER SITE - Central de Execucao

set "PROJ_ROOT=%~dp0"
if "%PROJ_ROOT:~-1%"=="\" set "PROJ_ROOT=%PROJ_ROOT:~0,-1%"
for %%I in ("%PROJ_ROOT%\..") do set "ECO_ROOT=%%~fI"
set "READER_BAT=%ECO_ROOT%\_0_INFRA\COMPONENTES_COMPARTILHADOS\markdown_reader\docs_launcher.bat"
if not exist "%READER_BAT%" set "READER_BAT=%ECO_ROOT%\COMPONENTES_COMPARTILHADOS\markdown_reader\docs_launcher.bat"
set "PORT=8091"
cd /d "%PROJ_ROOT%"

if "%~1"=="" goto :MENU
set "ARG1=%~1"
if /I "%ARG1%"=="--help" goto :HELP
if /I "%ARG1%"=="-h" goto :HELP
if /I "%ARG1%"=="--start" goto :DO_START
if /I "%ARG1%"=="--audit" goto :DO_AUDIT
if /I "%ARG1%"=="--docs" goto :DO_DOCS
if /I "%ARG1%"=="--diag" goto :DO_DIAG
echo [ERRO] Parametro desconhecido: %~1
exit /b 1

:MENU
cls
echo ============================================================================
echo   ASM SUITE PLAYER SITE - CENTRAL DE EXECUCAO
echo   Diretorio: %PROJ_ROOT%
echo ============================================================================
echo.
echo   [1] Iniciar Servidor Local ^(http://127.0.0.1:%PORT%^)
echo   [2] Auditar HTML / Assets / Links Markdown
echo   [3] Abrir Documentacao Markdown Offline
echo   [4] Diagnostico ^(Python / Node / Porta %PORT%^)
echo   [0] Sair
echo ============================================================================
set "OP="
set /p "OP=Selecione uma operacao: "
if "%OP%"=="" goto :MENU
if "%OP%"=="0" exit /b 0
if "%OP%"=="1" call :DO_START & goto :AFTER_OP
if "%OP%"=="2" call :DO_AUDIT & goto :AFTER_OP
if "%OP%"=="3" call :DO_DOCS & goto :AFTER_OP
if "%OP%"=="4" call :DO_DIAG & goto :AFTER_OP
echo [ERRO] Opcao invalida.
pause
goto :MENU

:AFTER_OP
set "RC=%ERRORLEVEL%"
echo [RESULTADO] Codigo de saida: %RC% ^| %TIME:~0,8%
pause
goto :MENU

:DO_START
if exist "%ECO_ROOT%\_scripts\launchers\iniciar\Iniciar_asm-suite-player-site.bat" (
    call "%ECO_ROOT%\_scripts\launchers\iniciar\Iniciar_asm-suite-player-site.bat"
    exit /b %ERRORLEVEL%
)
start "" "http://127.0.0.1:%PORT%/"
python -m http.server %PORT% --directory "%PROJ_ROOT%"
exit /b %ERRORLEVEL%

:DO_AUDIT
set "RC=0"
for %%F in ("index.html" "contact.html" "privacy.html" "terms.html" "sitemap.xml" "pt\index.html") do (
    if exist "%PROJ_ROOT%\%%~F" (echo [OK] %%~F presente.) else (echo [ERRO] %%~F ausente. & set "RC=1")
)
if exist "%READER_BAT%" call "%READER_BAT%" --root "%PROJ_ROOT%" --check-links
exit /b %RC%

:DO_DOCS
if exist "%READER_BAT%" (
    call "%READER_BAT%" --root "%PROJ_ROOT%" --ecosystem "%ECO_ROOT%"
    exit /b %ERRORLEVEL%
)
echo [AVISO] Leitor Markdown compartilhado ausente. README em "%PROJ_ROOT%\README.md".
exit /b 1

:DO_DIAG
where python >nul 2>nul && python --version || echo [AVISO] Python ausente.
netstat -aon | findstr ":%PORT%" || echo [INFO] Porta %PORT% livre.
exit /b 0

:HELP
echo Uso: EXECUTAR.bat [--start ^| --audit ^| --docs ^| --diag]
exit /b 0
