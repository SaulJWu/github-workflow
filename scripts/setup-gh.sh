#!/bin/bash
# 自动恢复 GitHub CLI 登录状态
# 每次新会话启动时运行

GH_CONFIG="/root/.config/gh/hosts.yml"

# 检查 gh 是否已安装
if ! command -v gh &>/dev/null; then
  echo "⚠️ gh CLI 未安装，正在安装..."
  apt-get update -qq && apt-get install -y -qq gh 2>/dev/null
fi

# 检查 gh 是否已登录
if gh auth status &>/dev/null; then
  echo "✅ gh CLI 已登录"
  gh auth status 2>&1 | grep "Logged in"
else
  # 尝试从配置文件恢复
  if [ -f "$GH_CONFIG" ]; then
    echo "🔧 配置文件存在，尝试恢复..."
    gh auth status 2>&1
  else
    echo "❌ 未登录且无配置文件"
    echo "请运行: echo 'YOUR_TOKEN' | gh auth login --with-token"
  fi
fi
