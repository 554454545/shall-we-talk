#!/bin/bash
# 在本机 127.0.0.1:8080 启动 Gin（前台或作为服务调用）
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
export PATH="${HOME}/software/go/bin:${PATH}"
cd "${ROOT}"
export WEB_DIST="${ROOT}/App/dist"
exec "${ROOT}/Web/server"
