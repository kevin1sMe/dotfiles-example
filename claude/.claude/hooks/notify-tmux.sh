#!/usr/bin/env bash
# notify-tmux.sh - Claude/Codex hook 驱动的 tmux window 状态通知。
# 用法: notify-tmux.sh <running|done|input-required>
# 注意：非 tmux 环境会静默退出，避免影响普通 shell 会话。

set -euo pipefail

MODE="${1:-}"

# 安全降级：非 tmux 环境或参数缺失时直接退出。
[ -z "${TMUX:-}" ] && exit 0
[ -z "$MODE" ] && exit 0

PANE_ID="${TMUX_PANE:-}"
[ -z "$PANE_ID" ] && exit 0

# 获取当前 window 名，并剥离已有状态前缀，避免重复叠加。
CURRENT_WIN=$(tmux display-message -p -t "$PANE_ID" "#{window_name}" 2>/dev/null) || exit 0
BASE_NAME=$(echo "$CURRENT_WIN" | sed 's/^[🔄✅❓❌] //')

# 幂等处理：已经是 running 时不重复重命名。
if [ "$MODE" = "running" ] && [[ "$CURRENT_WIN" == "🔄 "* ]]; then
  exit 0
fi

case "$MODE" in
  running)        EMOJI="🔄" ;;
  done)           EMOJI="✅" ;;
  input-required) EMOJI="❓" ;;
  *)              exit 0 ;;
esac

tmux rename-window -t "$PANE_ID" "$EMOJI $BASE_NAME" 2>/dev/null || true

exit 0
