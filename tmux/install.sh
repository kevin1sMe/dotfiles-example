#!/usr/bin/env bash
# tmux 配置安装脚本：把本目录下的 .tmux.conf 和 .config/tmux 软链接到 $HOME。
# 不依赖外部 deps.sh，缺失 tmux 或 git 时只做提示，不自动安装。
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SRC_CONF_DIR="$SCRIPT_DIR/.config/tmux"
SRC_TMUX_CONF="$SCRIPT_DIR/.tmux.conf"

DST_CONF_DIR="$HOME/.config/tmux"
DST_TMUX_CONF="$HOME/.tmux.conf"

echo "=== tmux 配置安装脚本 ==="
echo ""

# 依赖检查：仅提示，不自动安装
for cmd in tmux git; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "[提示] 未检测到 $cmd，请先用系统包管理器安装。"
    fi
done

echo "将创建以下符号链接："
echo "  $DST_TMUX_CONF  ->  $SRC_TMUX_CONF"
echo "  $DST_CONF_DIR   ->  $SRC_CONF_DIR"
echo ""

# 检查现有文件状态
conflicts=()

if [ -L "$DST_TMUX_CONF" ]; then
    cur_target="$(readlink "$DST_TMUX_CONF")"
    if [ "$cur_target" = "$SRC_TMUX_CONF" ]; then
        echo "[跳过] ~/.tmux.conf 已指向正确目标，无需变更。"
    else
        echo "[冲突] ~/.tmux.conf 是符号链接，当前指向: $cur_target"
        conflicts+=("$DST_TMUX_CONF")
    fi
elif [ -e "$DST_TMUX_CONF" ]; then
    echo "[冲突] ~/.tmux.conf 已存在（普通文件或目录）。"
    conflicts+=("$DST_TMUX_CONF")
fi

if [ -L "$DST_CONF_DIR" ]; then
    cur_target="$(readlink "$DST_CONF_DIR")"
    if [ "$cur_target" = "$SRC_CONF_DIR" ]; then
        echo "[跳过] ~/.config/tmux 已指向正确目标，无需变更。"
    else
        echo "[冲突] ~/.config/tmux 是符号链接，当前指向: $cur_target"
        conflicts+=("$DST_CONF_DIR")
    fi
elif [ -e "$DST_CONF_DIR" ]; then
    echo "[冲突] ~/.config/tmux 已存在（普通文件或目录）。"
    conflicts+=("$DST_CONF_DIR")
fi

# 如果有冲突，询问用户
if [ "${#conflicts[@]}" -gt 0 ]; then
    echo ""
    echo "以下路径将被覆盖（原内容将被备份到同名 .bak 文件）："
    for p in "${conflicts[@]}"; do
        echo "  $p  =>  ${p}.bak"
    done
    echo ""
    read -r -p "是否继续安装？[y/N] " answer
    case "$answer" in
        [yY][eE][sS]|[yY]) ;;
        *)
            echo "已取消安装。"
            exit 0
            ;;
    esac

    # 备份冲突项
    for p in "${conflicts[@]}"; do
        mv "$p" "${p}.bak"
        echo "[备份] $p -> ${p}.bak"
    done
fi

echo ""

# 创建 ~/.config 目录（若不存在）
mkdir -p "$HOME/.config"

# 安装符号链接（仅对尚未正确链接的目标操作）
if [ ! -L "$DST_TMUX_CONF" ] || [ "$(readlink "$DST_TMUX_CONF")" != "$SRC_TMUX_CONF" ]; then
    ln -sfn "$SRC_TMUX_CONF" "$DST_TMUX_CONF"
    echo "[安装] $DST_TMUX_CONF -> $SRC_TMUX_CONF"
fi

if [ ! -L "$DST_CONF_DIR" ] || [ "$(readlink "$DST_CONF_DIR")" != "$SRC_CONF_DIR" ]; then
    ln -sfn "$SRC_CONF_DIR" "$DST_CONF_DIR"
    echo "[安装] $DST_CONF_DIR -> $SRC_CONF_DIR"
fi

# TPM 插件管理器：tmux 配置最后会 run 该脚本，缺失时提示并可自动 clone。
if [ ! -x "$HOME/.tmux/plugins/tpm/tpm" ]; then
    echo ""
    echo "[依赖] 未找到 TPM：$HOME/.tmux/plugins/tpm/tpm"
    read -r -p "是否现在 clone TPM？[y/N] " answer
    case "$answer" in
        [yY][eE][sS]|[yY])
            mkdir -p "$HOME/.tmux/plugins"
            git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
            ;;
        *)
            echo "[跳过] 未安装 TPM；进入 tmux 后插件不会自动加载。"
            ;;
    esac
fi

echo ""
echo "安装完成。"
echo ""
echo "提示："
echo "  - 若在 tmux 内，按 F5 重新加载配置"
echo "  - 若在 shell 中，运行: tmux source-file ~/.tmux.conf"
echo "  - 建议在 ~/.zshrc 中加入 'stty -ixon' 以让 C-s 前缀正常工作"
