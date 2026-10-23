#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
RESOURCES_DIR="$SCRIPT_DIR/../Resources"
PYTHON="$RESOURCES_DIR/python/bin/python3"
PORT=52109

start_server() {
  cd "$RESOURCES_DIR/frontend"
  "$PYTHON" -m http.server "$PORT" --bind 127.0.0.1 > /dev/null 2>&1 &
  SERVER_PID=$!
}

start_desktop() {
  PYTHONPATH="$RESOURCES_DIR" "$PYTHON" -m src
}

cleanup() {
  kill "$SERVER_PID" 2>/dev/null
}

trap cleanup EXIT

start_server
start_desktop

