#!/bin/bash
# GitHub PR 操作工具
# 用法: pr-ops.sh <command> [args]

REPO="${GH_REPO:-}"
CMD="$1"
shift

require_repo() {
  if [ -z "$REPO" ]; then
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
    gh pr list --repo "$REPO" --json number,title,author,headRefName,state,reviewDecision \
      --jq '.[] | "  #\(.number) [\(.headRefName)] \(.title) by \(.author.login) → \(.reviewDecision // "pending")"'
    ;;
  create)
    require_repo
    TITLE="$1"; shift
    BODY="$1"; shift
    gh pr create --repo "$REPO" --title "$TITLE" --body "$BODY" "$@"
    ;;
  checks)
    require_repo
    NUM="$1"
    gh pr checks "$NUM" --repo "$REPO"
    ;;
  merge)
    require_repo
    NUM="$1"; shift
    gh pr merge "$NUM" --repo "$REPO" --squash --delete-branch "$@"
    ;;
  review)
    require_repo
    NUM="$1"
    echo "📋 PR #$NUM 详情:"
    gh pr view "$NUM" --repo "$REPO" --json title,body,files,additions,deletions \
      --jq '"  标题: \(.title)\n  文件: \(.files | length)个\n  +\(.additions) -\(.deletions)\n\n  改动文件:\n\(.files | map("    \(.path) (+\(.additions) -\(.deletions))") | join("\n"))"'
    ;;
  *)
    echo "用法: pr-ops.sh <list|create|checks|merge|review> [args]"
    echo "环境变量: GH_REPO=owner/repo"
    ;;
esac
