# Claude Memory Repository

这个仓库用于存储和同步 [Claude Code](https://claude.ai/claude-code) 的持久化记忆文件。

## 用途

Claude Code 支持跨会话的持久记忆，记忆文件保存在本地的 `.claude/projects/` 目录下。本仓库将这些记忆文件备份到 GitHub，实现：

- **跨设备同步**：在多台机器上共享 Claude 的工作记忆
- **版本控制**：追踪记忆的变更历史
- **持久备份**：防止本地记忆文件丢失

## 目录结构

```
memory/
└── MEMORY.md        # 主记忆文件（自动加载）
└── *.md             # 按主题分类的详细记忆文件
```

## 自动同步

本仓库通过脚本自动将最新的记忆文件提交并推送到 GitHub。

### 手动同步

```bash
# 提交并推送最新记忆
git add .
git commit -m "chore: update claude memory"
git push
```

### 自动同步（定时任务）

可以配置 Windows 任务计划程序或 cron 定时执行同步脚本：

```bash
# 示例：每小时自动同步
# Windows Task Scheduler / cron: 0 * * * *
bash sync.sh
```

## 相关链接

- [Claude Code 官方文档](https://docs.anthropic.com/claude-code)
- [Claude Code 记忆功能说明](https://docs.anthropic.com/claude-code/memory)
