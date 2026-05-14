# dotfiles-example

这是博文《[逃离 IDE：我的纯终端 AI 编程工作流实践](https://your-blog/post/2026/2026-05-14-terminal-centric-development/)》的配套示例配置。

它**不是**作者完整的 dotfiles 仓库，只挑选了博文中引用、且可安全公开的关键片段，方便读者复刻同款工作流。

## 目录结构

```text
.
├── tmux/         byobu 风格的 tmux 配置，含浮窗、lazygit 集成、自动 window 命名
├── lazygit/      lazygit 配置，含 delta pager 和 AI commit 候选选单
├── claude/       Claude Code 全局配置：状态栏脚本、tmux 状态联动 hook
├── codex/        把 Codex 的运行状态接入同一份 notify-tmux.sh
└── zsh/          只是一份 README，摘录 tmux popup 加速启动用到的 zsh 片段
```

## 安装

每个子目录都自带一个独立的 `install.sh`，按需运行即可。它们做的都是**创建符号链接到 $HOME**，不会覆盖任何已有文件（冲突会提示备份）。

```bash
./tmux/install.sh
./lazygit/install.sh
./claude/install.sh
# codex 没有 install.sh，请手动把 codex/.codex/hooks.json 链接到 ~/.codex/hooks.json
```

## 这个仓库**不**包含什么

- 任何 API key / token / 登录凭证（Claude、Codex 的 credentials 都在本机 `~/.claude/.credentials.json`，从不入仓）
- 作者个人的 `CLAUDE.md` / `AGENTS.md`（与个人偏好强相关）
- 作者自研的内网工具（如某些 PreToolUse hook 调用的私有命令）
- 完整的 zsh / git / cursor / opencode / fastfetch 配置（与本机环境强耦合）

## 依赖

- [tmux](https://github.com/tmux/tmux) ≥ 3.2
- [TPM](https://github.com/tmux-plugins/tpm)（tmux 配置最后一行 `run`，install.sh 可代为 clone）
- [lazygit](https://github.com/jesseduffield/lazygit) + [delta](https://github.com/dandavison/delta)
- [Claude Code](https://claude.ai/code) 和（可选）[Codex CLI](https://github.com/openai/codex)

`lazygit` 配置里用到了一个名为 `ai-commit-candidates` 的命令——它是一个抽象接口，你需要自行实现一个脚本：从 `git diff --staged` 生成若干条候选 commit message，每行输出一条即可。

## License

MIT。详见 [LICENSE](./LICENSE)。
