@echo off
setlocal
set "ROOT_DIR=%~dp0"

if not exist "%ROOT_DIR%server\node_modules" (
  echo [LinguaChat] Menginstal dependency server...
  cd /d "%ROOT_DIR%server" && call npm install
)

if not exist "%ROOT_DIR%client\node_modules" (
  echo [LinguaChat] Menginstal dependency client...
  cd /d "%ROOT_DIR%client" && call npm install
)

if not exist "%ROOT_DIR%server\.env" (
  copy "%ROOT_DIR%server\.env.example" "%ROOT_DIR%server\.env" >nul
)

if not exist "%ROOT_DIR%client\.env.local" (
  copy "%ROOT_DIR%client\.env.example" "%ROOT_DIR%client\.env.local" >nul
)

echo [LinguaChat] Membuka terminal Backend dan Frontend...
start "LinguaChat Server" cmd /k "cd /d %ROOT_DIR%server && npm run dev"
timeout /t 2 /nobreak >nul
start "LinguaChat Client" cmd /k "cd /d %ROOT_DIR%client && npm run dev"
endlocal
