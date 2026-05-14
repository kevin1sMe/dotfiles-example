# Codex

本目录只示范一件事：把 Codex 的运行状态接入和 Claude Code 一样的 `notify-tmux.sh`，从而让 tmux window 名上也能显示 🔄 / ✅。

## 入仓内容

- `.codex/hooks.json`：Codex 的 hook 配置，复用 `~/.claude/hooks/notify-tmux.sh`。

## 安装

把 `.codex/hooks.json` 软链接或拷贝到 `$HOME/.codex/hooks.json` 即可。前提是先按本仓库 `claude/install.sh` 把 `notify-tmux.sh` 链接到 `~/.claude/hooks/`。

> 注意：作者自用的 `~/.codex/config.toml` 和其他 Codex 设置含模型路由 / API endpoint，与个人订阅状态强相关，**未纳入本示例仓库**。
