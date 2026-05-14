# tmux dotfiles

This directory contains a standalone personal tmux configuration. It keeps a small modular structure, preserves the most-used byobu-style navigation keys, and does not depend on byobu or `tmux-with-agent`.

## What this config includes

- `C-s` as the primary prefix
- `F12` as a secondary prefix
- direct window creation and splitting with `F2`, `C-F2`, and `S-F2`
- direct window switching with `F3` and `F4`
- direct window switching with `M-Left` and `M-Right`
- direct session switching with `M-Up` and `M-Down`
- direct pane switching with `S-F3` and `S-F4`
- common session actions such as detach, copy mode, rename, and pane sync
- quick pane zoom on `S-F11`
- reload on `F5`
- vi-style copy mode with `pbcopy` integration on macOS
- a minimal status bar focused on session and window state

## File layout

- `.tmux.conf`: bootstrap file for `~/.tmux.conf`
- `.config/tmux/tmux.conf`: main entrypoint
- `.config/tmux/conf.d/base.conf`: terminal features and tmux defaults
- `.config/tmux/conf.d/keys.conf`: prefix and key bindings
- `.config/tmux/conf.d/macos.conf`: macOS clipboard integration
- `.config/tmux/conf.d/status.conf`: status bar styling
- `.config/tmux/conf.d/plugins.conf`: TPM plugin declarations
- `.config/tmux/bin/`: helper scripts used by status and window naming

## Dependencies

- `install.sh` can optionally clone TPM when missing
- TPM still requires plugin installation inside tmux with `prefix + I` on first use
- The config uses `C-s` as prefix; shell configs should disable XON/XOFF with `stty -ixon`

## Install

```bash
./tmux/install.sh
```

## Reload

- inside tmux: press `F5`
- from a shell: `tmux source-file ~/.tmux.conf`

## Prefix keys

- primary prefix: `C-s`
- secondary prefix: `F12`

The config also binds `C-s` to `send-prefix`, so nested tmux sessions can still receive the prefix when needed.

## Prerequisite for `C-s`

`C-s` is commonly captured by terminal flow control. Disable XON/XOFF in your interactive shell setup so tmux can use it reliably as the prefix:

```sh
stty -ixon
```

For `zsh`, put that in `~/.zshrc` or another interactive shell startup fragment.

## Shortcut reference

The complete keybinding reference is in [SHORTCUTS.md](./SHORTCUTS.md).
