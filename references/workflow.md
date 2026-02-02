# 三人团队工作流

## 角色

### Viper PM（产品经理）
- 持续代码审计，创建Issue
- 每次扫描一个方面（CSS → 功能 → 代码质量 → 性能 → UX轮换）
- 每次最多创建1-2个Issue

### Chief Engineer（主工程师）
- 架构决策，复杂修复，最终审查
- 子agent卡住>10分钟时介入
- 数据库迁移、安全/支付关键代码

### Peter（开发者）
- 执行明确定义的任务
- 输入：GitHub Issues（P1/P2，scope清晰）
- 输出：带 `(fixes #X)` 的commit
- 一次只做一个issue

## Issue优先级

- **P0** 🔴 紧急：系统崩溃、数据丢失、安全漏洞 → Chief立即处理
- **P1** 🟠 高：核心功能故障、用户体验严重受损 → Peter优先处理
- **P2** 🟡 普通：功能改进、UI优化 → 排队处理
- **P3** 🟢 低：nice-to-have、代码清理 → 空闲时处理

## 工作循环

```
Viper PM 扫描 → 创建 Issue #N
    ↓
Chief 审查优先级 → 分配给 Peter
    ↓
Peter 实现 → build → push → 关闭 #N
    ↓
Chief 验收 → 下一轮
```

## 成功指标
- 速度：5-10 issues/天
- 质量：build通过，无console.log
- 节奏：30分钟心跳驱动循环

## 升级规则
- P0 → Chief立即接手
- 模型失败 → 切换GLM/Kimi fallback
- Token耗尽 → 停子agent，压缩上下文
