@echo off
chcp 65001 >nul
setlocal
pushd "%~dp0"

rem ==========================================================================
rem  Inicia o LAS / LAZ Toolkit (suporta caminhos locais e pastas de rede UNC)
rem ==========================================================================

if exist "dist\Ferramentas_LAZ\Ferramentas_LAZ.exe" (
    pushd "dist\Ferramentas_LAZ"
    start "" "Ferramentas_LAZ.exe"
    if errorlevel 1 (
        echo [ERRO] Falha ao iniciar dist\Ferramentas_LAZ\Ferramentas_LAZ.exe.
        popd
        popd
        pause
        exit /b 1
    )
    popd
) else if exist ".venv\Scripts\pythonw.exe" (
    start "" ".venv\Scripts\pythonw.exe" "Ferramentas_LAZ.py"
    if errorlevel 1 (
        echo [ERRO] Falha ao iniciar a aplicacao com .venv\Scripts\pythonw.exe.
        popd
        pause
        exit /b 1
    )
) else (
    where pyw >nul 2>nul
    if not errorlevel 1 (
        start "" pyw "Ferramentas_LAZ.py"
    ) else (
        start "" pythonw "Ferramentas_LAZ.py"
    )
    if errorlevel 1 (
        echo [ERRO] Python nao encontrado. Execute build_exe.bat ou instale Python 3.11+.
        popd
        pause
        exit /b 1
    )
)

popd
exit /b 0
