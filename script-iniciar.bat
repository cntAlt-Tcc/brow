@echo off
cd /d %~dp0
where docker >nul 2>&1
if errorlevel 1 (
  echo Erro: Docker nao encontrado. Instale o Docker antes de prosseguir.
  exit /b 1
)

docker compose version >nul 2>&1
if errorlevel 1 (
  where docker-compose >nul 2>&1
  if errorlevel 1 (
    echo Erro: Docker Compose nao encontrado. Instale o plugin docker compose ou docker-compose.
    exit /b 1
  )
)

if not exist .env (
  echo Erro: arquivo .env ausente. Copie .env.example e defina BROW_PASSWORD com uma senha segura.
  exit /b 1
)

echo Subindo o serviço Brow Browser...
powershell -Command "& { bash scripts/start-browser.sh }"

echo Pronto. Acesse http://127.0.0.1:5800 no seu navegador local.
pause
