#!/bin/bash
# 快速提交并推送
# 用法: quick-commit.sh <message> [--fixes <issue-number>]

MSG="$1"
FIXES=""

if [ -z "$MSG" ]; then
  echo "用法: quick-commit.sh <message> [--fixes <issue-number>]"
  exit 1
fi

shift
while [[ $# -gt 0 ]]; do
  case "$1" in
    --fixes) FIXES="$2"; shift 2 ;;
    *) shift ;;
  esac
done

if [ -n "$FIXES" ]; then
  MSG="$MSG (fixes #$FIXES)"
fi

git add -A
git commit -m "$MSG"
git push origin "$(git branch --show-current)"

echo "✅ 已提交并推送: $MSG"
