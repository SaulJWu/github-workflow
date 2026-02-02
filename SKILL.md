---
name: github-workflow
description: GitHub CLI workflow for AI agent teams. Manage issues, PRs, code reviews, and sprint cycles using gh CLI. Use when creating/managing GitHub issues, pull requests, code commits, sprint planning, or running the three-agent team workflow (Viper PM + Chief + Peter).
---

# GitHub Workflow

## 初始化（每次新会话）

```bash
bash scripts/setup-gh.sh
```

确保gh已登录。如果未登录会提示操作。

## Issue管理

```bash
# 列出所有open issues
bash scripts/issue-ops.sh list

# 按label过滤
bash scripts/issue-ops.sh list --label P1

# 创建issue
bash scripts/issue-ops.sh create "标题" "描述" --label P1

# 关闭issue
bash scripts/issue-ops.sh close 42 "已修复"

# 扫描高优先级
bash scripts/issue-ops.sh scan

# 统计
bash scripts/issue-ops.sh stats
```

设置 `GH_REPO=owner/repo` 或在git目录中运行。

## PR管理

```bash
# 列出PRs
bash scripts/pr-ops.sh list

# 创建PR
bash scripts/pr-ops.sh create "标题" "描述"

# 检查CI状态
bash scripts/pr-ops.sh checks 55

# review PR改动
bash scripts/pr-ops.sh review 55

# 合并
bash scripts/pr-ops.sh merge 55
```

## 快速提交

```bash
# 普通提交
bash scripts/quick-commit.sh "修复首页样式"

# 关联issue
bash scripts/quick-commit.sh "修复价格显示" --fixes 42
```

自动 `git add -A && git commit && git push`。

## 三人团队工作流

详见 [references/workflow.md](references/workflow.md)。

核心循环：Viper PM扫描 → 创建Issue → Chief审查 → Peter实现 → Chief验收。

优先级：P0🔴 P1🟠 P2🟡 P3🟢
