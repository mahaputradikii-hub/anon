#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ ! -d "$ROOT_DIR/server/node_modules" ]; then
  echo "[LinguaChat] Menginstal dependency server..."
  (cd "$ROOT_DIR/server" && npm install)
fi

if [ ! -d "$ROOT_DIR/client/node_modules" ]; then
  echo "[LinguaChat] Menginstal dependency client..."
  (cd "$ROOT_DIR/client" && npm install)
fi

if [ ! -f "$ROOT_DIR/server/.env" ]; then
  cp "$ROOT_DIR/server/.env.example" "$ROOT_DIR/server/.env"
fi

if [ ! -f "$ROOT_DIR/client/.env.local" ]; then
  cp "$ROOT_DIR/client/.env.example" "$ROOT_DIR/client/.env.local"
fi

cleanup() {
  echo ""
  echo "[LinguaChat] Menghentikan server..."
  if [ -n "${SERVER_PID:-}" ]; then
    kill "$SERVER_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

echo "[LinguaChat] Menjalankan Backend di http://localhost:4000 ..."
(cd "$ROOT_DIR/server" && npm run dev) &
SERVER_PID=$!

sleep 2

echo "[LinguaChat] Menjalankan Frontend di http://localhost:3000 ..."
cd "$ROOT_DIR/client" && npm run dev
