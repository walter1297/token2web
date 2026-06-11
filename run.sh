#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

echo "[bridge] 安装依赖..."
pip install -q django 2>&1

echo "[bridge] 启动开发服务器..."
echo "[bridge] 访问 http://localhost:8000"
python manage.py runserver
