#!/bin/bash
# 自动同步 Claude 记忆到 GitHub

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
MEMORY_SRC="$HOME/.claude/projects"

cd "$REPO_DIR"

# 复制最新记忆文件
if [ -d "$MEMORY_SRC" ]; then
    cp -r "$MEMORY_SRC"/*/memory/ "$REPO_DIR/memory/" 2>/dev/null || true
fi

# 检查是否有变更
if git diff --quiet && git diff --staged --quiet; then
    echo "No changes to sync."
    exit 0
fi

# 提交并推送
git add .
git commit -m "chore: sync claude memory - $(date '+%Y-%m-%d %H:%M:%S')"
git push

echo "Memory synced successfully."
