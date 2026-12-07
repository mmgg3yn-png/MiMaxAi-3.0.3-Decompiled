#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

APP_DIR="${HOME}/freellmapi"
REPO_URL="https://github.com/tashfeenahmed/freellmapi.git"
LOG_FILE="${HOME}/freellmapi.log"

fail() { printf '\n[Mi_Max] ERROR: %s\n' "$*" >&2; exit 1; }
info() { printf '[Mi_Max] %s\n' "$*"; }

[ -n "${PREFIX:-}" ] || fail "This installer must be run inside Termux."
command -v git >/dev/null 2>&1 || fail "Git is missing. Run: pkg install git"
command -v node >/dev/null 2>&1 || fail "Node.js is missing. Run: pkg install nodejs-lts"

NODE_VERSION="$(node -p 'process.versions.node')"
NODE_MAJOR="${NODE_VERSION%%.*}"
NODE_MINOR="$(printf '%s' "$NODE_VERSION" | cut -d. -f2)"
if [ "$NODE_MAJOR" -lt 22 ] || { [ "$NODE_MAJOR" -eq 22 ] && [ "$NODE_MINOR" -lt 13 ]; }; then
  fail "FreeLLMAPI requires Node.js 22.13+. Current: $NODE_VERSION"
fi
if [ "$NODE_MAJOR" -ge 25 ]; then
  info "Node $NODE_VERSION is newer than the upstream tested range (<25). Continuing with engine checks relaxed; compatibility is not guaranteed."
fi

AVAILABLE_KB="$(df -Pk "$HOME" | awk 'NR==2 {print $4}')"
[ -n "$AVAILABLE_KB" ] || fail "Cannot read free storage."
if [ "$AVAILABLE_KB" -lt 1048576 ]; then
  fail "Less than 1 GiB free storage. Free space before installing; current free space is about $((AVAILABLE_KB / 1024)) MiB."
fi

if [ ! -d "$APP_DIR/.git" ]; then
  [ ! -e "$APP_DIR" ] || fail "$APP_DIR already exists and is not a Git repository."
  info "Cloning FreeLLMAPI into $APP_DIR"
  git clone --depth 1 "$REPO_URL" "$APP_DIR" || fail "Git clone failed."
else
  info "Updating existing FreeLLMAPI checkout"
  git -C "$APP_DIR" pull --ff-only || fail "Could not update repository cleanly."
fi

cd "$APP_DIR"
info "Installing dependencies. This may take a while on Android Go."
npm_config_engine_strict=false npm install --no-audit --no-fund || fail "npm install failed. Keep the complete first error output."

if command -v termux-wake-lock >/dev/null 2>&1; then
  termux-wake-lock || true
fi

info "Starting the local API and dashboard."
info "API:       http://127.0.0.1:3001/v1"
info "Dashboard: http://127.0.0.1:5173"
info "Keep this Termux session alive while using Mi_Max Ai."
npm run dev
