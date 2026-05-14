# Claude Code

本目录是 Claude Code 全局配置的示例版本，专注于可公开复用的部分。

## 入仓内容

- `.claude/settings.json`：模型、语言、状态栏、插件启用状态和 hook 入口。
- `.claude/tt-statusline.py`：Claude Code 底部状态栏脚本，显示项目名、5h/7d 配额、CTX、Token 用量和模型名。上游项目：https://github.com/stormzhang/token-tracker
- `.claude/hooks/notify-tmux.sh`：把 Claude/Codex 运行状态同步到 tmux window 名。

## tmux 状态联动说明

`notify-tmux.sh` 在 `UserPromptSubmit / Stop / Notification(permission_prompt)` 三个 hook 上被调用，分别把当前 tmux window 名加上 🔄 / ✅ / ❓ 前缀。配合本仓库 `tmux/.config/tmux/conf.d/status.conf` 提供的 byobu 风格状态栏，可以一眼看出哪个 tmux window 里的 agent 正在跑、跑完了、或在等你授权。

## Claude Code 状态栏说明

`settings.json` 中的 `statusLine.command` 固定指向 `~/.claude/tt-statusline.py`。脚本运行时会把 Claude 提供的原始状态数据缓存到本机 `~/.claude/tt-status.json`，仅用于本机查看和调试。

## 不入仓内容

- `.credentials.json`、认证 token、API key。
- `settings.json` 中的 `env`：不同机器的网络入口和认证方式不同，应通过 shell 本地环境或 `~/.secrets` 注入，不放进版本控制。
- `tt-status.json`：Claude Code 状态栏的本机缓存文件。
- `history.jsonl`、`projects/`、`file-history/`、`todos/`、`telemetry/`、`cache/`。
- `skills/` 目录：skill 由各 agent 自己管理，不通过 dotfiles 同步。
- `CLAUDE.md`：作者的全局偏好，与个人风格强相关，未纳入本示例仓库。建议你按自己的工作方式编写。

## 安装

```bash
./claude/install.sh
```

安装脚本只会创建符号链接到 `~/.claude/`，不会触碰任何登录态文件。
