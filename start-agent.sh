#!/bin/bash
# 启动 Agent TARS (UI-TARS Desktop) 配置 DeepSeek V4 Flash
export NODE_TLS_REJECT_UNAUTHORIZED=0
cd "$(dirname "$0")"
echo "🚀 启动 Agent TARS - DeepSeek V4 Flash"
echo "   配置: agent.config.yml"
echo ""
agent-tars serve -c ./agent.config.yml --open
