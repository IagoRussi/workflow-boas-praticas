@echo off
setlocal
set "DEST=%USERPROFILE%\.kiro\skills"

echo.
echo ============================================
echo  Instalando skills do fluxo Matt Pocock
echo  Destino: %DEST%
echo ============================================
echo.

if not exist "%DEST%" mkdir "%DEST%"

xcopy /E /I /Y "%~dp0skills\*" "%DEST%\" >nul
if errorlevel 1 (
  echo ERRO: nao foi possivel copiar as skills.
  echo Tente a instalacao manual descrita no LEIA-ME.md
  echo.
  pause
  exit /b 1
)

echo Pronto! 7 skills instaladas.
echo.
echo Agora feche e abra o Kiro IDE, depois digite / no chat:
echo    /grill-me   /grill-with-docs   /to-prd   /to-issues
echo.
echo Lembrete: rode /setup-matt-pocock-skills uma vez por projeto
echo antes de usar /to-prd ou /to-issues.
echo.
pause
