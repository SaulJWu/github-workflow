#!/bin/bash
# GitHub Issue 操作工具
# 用法: issue-ops.sh <command> [args]

REPO="${GH_REPO:-}"
CMD="$1"
shift

usage() {
  echo "用法: issue-ops.sh <command> [args]"
  echo ""
  echo "命令:"
  echo "  list [--label <label>]     列出open的issues"
  echo "  create <title> <body> [--label <label>] [--priority P0|P1|P2|P3]"
  echo "  close <number> [comment]   关闭issue并可选添加评论"
  echo "  assign <number> <user>     分配issue"
  echo "  scan                       扫描待处理的P0/P1 issues"
  echo "  stats                      issue统计概览"
  echo ""
  echo "环境变量: GH_REPO=owner/repo"
}

require_repo() {
  if [ -z "$REPO" ]; then
    # 尝试从git获取
    REPO=$(gh repo view --json nameWithOwner -q '.nameWithOwner' 2>/dev/null)
    if [ -z "$REPO" ]; then
      echo "❌ 请设置 GH_REPO=owner/repo 或在git目录中运行"
      exit 1
    fi
  fi
}

case "$CMD" in
  list)
    require_repo
    gh issue list --repo "$REPO" "$@" --json number,title,labels,assignees,createdAt \
      --jq '.[] | "  #\(.number) [\(.labels | map(.name) | join(","))] \(.title) → \(.assignees | map(.login) | join(",") | if . == "" then "未分配" else . end)"'
    ;;
  create)
    require_repo
    TITLE="$1"; shift
    BODY="$1"; shift
    gh issue create --repo "$REPO" --title "$TITLE" --body "$BODY" "$@"
    ;;
  close)
    require_repo
    NUM="$1"; shift
    COMMENT="$1"
    if [ -n "$COMMENT" ]; then
      gh issue close "$NUM" --repo "$REPO" --comment "$COMMENT"
    else
      gh issue close "$NUM" --repo "$REPO"
    fi
    ;;
  assign)
    require_repo
    NUM="$1"; USER="$2"
    gh issue edit "$NUM" --repo "$REPO" --add-assignee "$USER"
    ;;
  scan)
    require_repo
    echo "🔍 扫描待处理高优先级Issues..."
    echo ""
    echo "=== P0 (紧急) ==="
    gh issue list --repo "$REPO" --label "P0" --json number,title --jq '.[] | "  🔴 #\(.number) \(.title)"'
    echo ""
    echo "=== P1 (高优先级) ==="
    gh issue list --repo "$REPO" --label "P1" --json number,title --jq '.[] | "  🟠 #\(.number) \(.title)"'
    echo ""
    echo "=== P2 (普通) ==="
    gh issue list --repo "$REPO" --label "P2" --json number,title --jq '.[] | "  🟡 #\(.number) \(.title)"'
    ;;
  stats)
    require_repo
    OPEN=$(gh issue list --repo "$REPO" --state open --json number --jq 'length')
    CLOSED_WEEK=$(gh issue list --repo "$REPO" --state closed --json closedAt --jq "[.[] | select(.closedAt > \"$(date -d '7 days ago' -u +%Y-%m-%dT%H:%M:%SZ)\")] | length")
    echo "📊 Issue统计 ($REPO)"
    echo "  Open: $OPEN"
    echo "  本周关闭: $CLOSED_WEEK"
    ;;
  *)
    usage
    ;;
esac
