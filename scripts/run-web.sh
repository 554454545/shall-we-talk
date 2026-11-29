#!/bin/bash
# 后台启动或重启 Gin，写入 web.pid / web.log
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
PIDFILE="${ROOT}/Web/log/web.pid"
LOGFILE="${ROOT}/Web/log/web.log"
export PATH="${HOME}/software/go/bin:${PATH}"
mkdir -p "${ROOT}/Web/log"
cd "${ROOT}/Web"

if [ -f "${PIDFILE}" ]; then
  oldpid="$(cat "${PIDFILE}" || true)"
  if [ -n "${oldpid}" ] && kill -0 "${oldpid}" 2>/dev/null; then
    kill "${oldpid}" || true
    sleep 1
    if kill -0 "${oldpid}" 2>/dev/null; then
      kill -9 "${oldpid}" || true
    fi
  fi
  rm -f "${PIDFILE}"
fi

# 若仍有进程占用 8080，只结束监听该地址的本用户进程
if command -v ss >/dev/null 2>&1; then
  extra="$(ss -lntp 2>/dev/null | awk '/127\.0\.0\.1:8080/ {print}')"
  if [ -n "${extra}" ]; then
    echo "端口 8080 仍被占用：${extra}" >&2
  fi
fi

go build -o "${ROOT}/Web/server" .
export WEB_DIST="${ROOT}/App/dist"
nohup "${ROOT}/Web/server" >> "${LOGFILE}" 2>&1 &
echo $! > "${PIDFILE}"
echo "Gin 已启动，PID=$(cat "${PIDFILE}")，日志：${LOGFILE}"
