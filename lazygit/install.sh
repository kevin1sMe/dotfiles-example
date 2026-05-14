#!/usr/bin/env bash
# lazygit 配置安装脚本
# 将 config.yml 软链接到 ~/.config/lazygit/
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SRC_DIR="$SCRIPT_DIR/.config/lazygit"
DST_DIR="$HOME/.config/lazygit"

echo "=== lazygit 配置安装脚本 ==="
echo ""

# 依赖检查：仅提示
for cmd in lazygit delta; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "[提示] 未检测到 $cmd，请先用系统包管理器安装。"
    fi
done

if ! command -v ai-commit-candidates >/dev/null 2>&1; then
    echo "[提示] 未找到 ai-commit-candidates；Ctrl+A AI commit 自定义命令将不可用。"
    echo "       该脚本需要你自行实现：每行输出一条候选 commit message。"
fi

echo "将创建以下符号链接："
echo "  $DST_DIR  ->  $SRC_DIR"
echo ""

# 检查冲突
if [ -L "$DST_DIR" ]; then
    cur_target="$(readlink "$DST_DIR")"
    if [ "$cur_target" = "$SRC_DIR" ]; then
        echo "[跳过] ~/.config/lazygit 已指向正确目标，无需变更。"
        echo ""
        echo "安装完成。"
        exit 0
    else
        echo "[冲突] ~/.config/lazygit 是符号链接，当前指向: $cur_target"
        read -r -p "是否覆盖（原内容备份到 .bak）？[y/N] " answer
        case "$answer" in
            [yY][eE][sS]|[yY])
                mv "$DST_DIR" "${DST_DIR}.bak"
                echo "[备份] $DST_DIR -> ${DST_DIR}.bak"
                ;;
            *)
                echo "已取消安装。"
                exit 0
                ;;
        esac
    fi
elif [ -e "$DST_DIR" ]; then
    echo "[冲突] ~/.config/lazygit 已存在（普通目录）。"
    read -r -p "是否覆盖（原内容备份到 .bak）？[y/N] " answer
    case "$answer" in
        [yY][eE][sS]|[yY])
            mv "$DST_DIR" "${DST_DIR}.bak"
            echo "[备份] $DST_DIR -> ${DST_DIR}.bak"
            ;;
        *)
            echo "已取消安装。"
            exit 0
            ;;
    esac
fi

echo ""

# 确保 ~/.config 存在
mkdir -p "$HOME/.config"

# 创建符号链接
ln -sfn "$SRC_DIR" "$DST_DIR"
echo "[安装] $DST_DIR -> $SRC_DIR"

echo ""
echo "安装完成。"
echo ""
echo "提示："
echo "  - 配置中使用了 delta 作为 pager 和 ai-commit-candidates 自定义命令"
echo "  - 确保已安装 delta，并在 \$PATH 中提供 ai-commit-candidates 脚本"
