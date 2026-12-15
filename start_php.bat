@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   Iniciando servidor PHP para API
echo ========================================

REM Verificar se o PHP esta instalado
php --version >nul 2>&1
if %errorlevel% neq 0 (
    if exist "C:\xampp\php\php.exe" (
        set PHP_PATH=C:\xampp\php\php.exe
    ) else if exist "C:\Program Files\xampp\php\php.exe" (
        set PHP_PATH=C:\Program Files\xampp\php\php.exe
    ) else (
        echo [ERRO] PHP não encontrado! Adicione ao PATH ou instale o XAMPP.
        pause
        exit /b 1
    )
) else (
    set PHP_PATH=php
)

echo [INFO] Usando PHP de: !PHP_PATH!
echo [INFO] Servidor rodando em: http://127.0.0.1:8000
echo Mantenha esta janela aberta.

"!PHP_PATH!" -S 127.0.0.1:8000 -t . router.php
