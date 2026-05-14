#!/usr/bin/env bash
# Claude Code 配置安装脚本
# 只链接 settings.json、状态栏脚本和 hooks；credentials、history、projects、skills、cache 均保留在本机。
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SRC_SETTINGS="$SCRIPT_DIR/.claude/settings.json"
SRC_HOOKS_DIR="$SCRIPT_DIR/.claude/hooks"
SRC_STATUSLINE="$SCRIPT_DIR/.claude/tt-statusline.py"
DST_DIR="$HOME/.claude"
DST_SETTINGS="$DST_DIR/settings.json"
DST_HOOKS_DIR="$DST_DIR/hooks"
DST_STATUSLINE="$DST_DIR/tt-statusline.py"

link_file() {
    local src="$1"
    local dst="$2"

    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        echo "[跳过] $dst 已指向正确目标。"
        return 0
    fi

    if [ -e "$dst" ] || [ -L "$dst" ]; then
        read -r -p "是否备份并覆盖 ${dst}？[y/N] " answer
        case "$answer" in
            [yY][eE][sS]|[yY])
                mv "$dst" "${dst}.bak"
                echo "[备份] $dst -> ${dst}.bak"
                ;;
            *)
                echo "已取消安装。"
                exit 0
                ;;
        esac
    fi

    ln -sfn "$src" "$dst"
    echo "[安装] $dst -> $src"
}

echo "=== Claude Code 配置安装脚本 ==="
echo ""
mkdir -p "$DST_HOOKS_DIR"

# settings.json 是 Claude Code 的统一行为配置；敏感登录态不在此文件中。
link_file "$SRC_SETTINGS" "$DST_SETTINGS"

# statusLine 脚本随 settings.json 一起入仓，避免依赖远端 npm/pip 包版本或本机 Python 包状态。
chmod +x "$SRC_STATUSLINE"
link_file "$SRC_STATUSLINE" "$DST_STATUSLINE"

# hooks 单文件链接，避免接管 ~/.claude/hooks 目录里未来的本机临时脚本。
for src in "$SRC_HOOKS_DIR"/*; do
    [ -f "$src" ] || continue
    chmod +x "$src"
    link_file "$src" "$DST_HOOKS_DIR/$(basename "$src")"
done

echo ""
echo "安装完成。"
echo "提示：Claude 登录态和 API Token 不入仓；如需环境变量，请放入 shell 本地配置或 ~/.secrets。"
