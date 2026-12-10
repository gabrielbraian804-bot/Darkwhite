@echo off
chcp 65001 >nul
setlocal
set "GH=%LOCALAPPDATA%\Microsoft\WinGet\Packages\GitHub.cli_Microsoft.Winget.Source_8wekyb3d8bbwe\bin\gh.exe"
set "REPO=gabrielbraian804-bot/portfolio"
cd /d "%~dp0"
echo.
echo ==============================================
echo   PUBLICAR O PORTFOLIO NO GITHUB PAGES
echo ==============================================
echo.

if not exist "%GH%" (
  echo [X] GitHub CLI nao encontrado em:
  echo     %GH%
  echo     Instale com: winget install --id GitHub.cli --scope user
  goto fim
)

"%GH%" auth status >nul 2>&1
if errorlevel 1 (
  echo [1/4] Entrar no GitHub - siga as perguntas e autorize no navegador
  echo       GitHub.com  -^>  HTTPS  -^>  Y  -^>  Login with a web browser
  echo.
  "%GH%" auth login --hostname github.com --git-protocol https --web
  if errorlevel 1 (
    echo.
    echo [X] O login nao foi concluido. Rode de novo este arquivo.
    goto fim
  )
) else (
  echo [1/4] Ja estava logado no GitHub
)

echo.
echo [2/4] Criando o repositorio %REPO% e enviando os arquivos
"%GH%" repo create %REPO% --public --source=. --remote=origin --push
if errorlevel 1 (
  echo       Repositorio ja existia, enviando por git push...
  git remote remove origin >nul 2>&1
  git remote add origin https://github.com/%REPO%.git
  git push -u origin main
)

echo.
echo [3/4] Ligando o GitHub Pages
"%GH%" api -X POST repos/%REPO%/pages -f "source[branch]=main" -f "source[path]=/" >nul 2>&1
if errorlevel 1 (
  echo       Pages ja estava ligado ou sera ativado no primeiro push.
) else (
  echo       Pages ligado na branch main.
)

echo.
echo [4/4] Pronto. O site fica no ar em 1 a 2 minutos:
echo       https://gabrielbraian804-bot.github.io/portfolio/

:fim
echo.
pause
