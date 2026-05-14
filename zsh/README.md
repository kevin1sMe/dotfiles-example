# zsh 片段示例

本仓库**不提供完整 zsh 配置**——作者真正使用的 zsh 配置分了 10 多个加载层，与本机平台、主机名、私有工具强耦合，不适合作为通用示例发布。

这里只摘录博文里提到的一段「tmux popup 启动加速」技巧，让你可以单独抄进自己已有的 zshrc 里。

## tmux popup 跳过重型版本管理器初始化

`tmux/.config/tmux/conf.d/keys.conf` 里把 `prefix + t` 绑定为打开一个浮窗，启动命令是：

```tmux
bind-key t display-popup -E -w 90% -h 90% -d "#{pane_current_path}" "TMUX_POPUP=1 exec zsh -i"
```

注意它给浮窗里的 zsh 注入了 `TMUX_POPUP=1` 环境变量。配合下面这段 zsh 片段，浮窗里就会跳过 `nvm` / `goenv` 这类重型版本管理器的初始化，启动延迟通常从 700ms+ 降到 100ms 以内：

```zsh
# 仅在「非 tmux popup」环境里加载 nvm / goenv 等重型工具
# popup 用于临时命令，跳过这些初始化可以显著缩短弹窗出现时间
# 注意：popup 中如需临时使用 Node/Go 版本管理，可手动 source nvm.sh 或执行 goenv init
if [[ -z "${TMUX_POPUP:-}" ]]; then
  # nvm 初始化
  [ -s "${NVM_DIR:-$HOME/.nvm}/nvm.sh" ] && . "${NVM_DIR:-$HOME/.nvm}/nvm.sh"

  # goenv 初始化
  if command -v goenv >/dev/null 2>&1; then
    eval "$(goenv init - zsh)"
  fi
fi
```

把它放到你 zshrc 的合适位置（通常是「已经定义好 PATH、即将加载语言版本管理器」那一段）即可。

## 同类思路

任何"只在交互式 shell 启动时需要、但与临时命令无关"的初始化，都可以按 `TMUX_POPUP` 这个开关分流。例如：

- `fastfetch` / `neofetch` 之类的 ASCII 欢迎画面
- 显示当前 git 状态、磁盘使用率的 prompt 预热
- 自动登录 1Password CLI、加载 secrets 等耗时步骤

popup 设计上就是「快进快出」，跳过这些步骤完全不影响功能。
