#!/bin/bash
# 2026-12-11：从网关进程里起 MCP 时会继承 Hermes 的 PYTHONPATH（python3.14 的 site-packages），
# 它先于项目 .venv 生效，pydantic/pydantic_core 版本对不上 -> ImportError。这里先把这几个变量摘掉。
unset PYTHONPATH VIRTUAL_ENV PYTHONHOME
cd /home/haha/workspace/Horizon
exec uv run horizon-mcp "$@"
