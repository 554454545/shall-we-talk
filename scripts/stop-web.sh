#!/bin/bash
# 停止后台 Gin
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
PIDFILE="${ROOT}/Web/log/web.pid"
if [ ! -f "${PIDFILE}" ]; then
  echo "未找到 ${PIDFILE}，可能没有在运行"
  exit 0
fi
pid="$(cat "${PIDFILE}")"
if [ -n "${pid}" ] && kill -0 "${pid}" 2>/dev/null; then
  kill "${pid}" || true
  sleep 1
  if kill -0 "${pid}" 2>/dev/null; then
    kill -9 "${pid}" || true
  fi
  echo "已停止 PID ${pid}"
else
  echo "进程已不在，清理 pid 文件"
fi
rm -f "${PIDFILE}"
