# tmux shortcuts

This file is a quick reference for the bindings defined in this tmux config.

## Prefixes

- `C-s`: primary prefix
- `F12`: secondary prefix
- `C-s` after `C-s`: send prefix through to a nested tmux session

## Window and split actions

These bindings work without pressing a prefix first.

- `F2`: create a new window in the current pane path
- `C-F2`: split the current pane left/right
- `S-F2`: split the current pane top/bottom

## Direct navigation

These bindings work without pressing a prefix first.

- `F3`: previous window
- `F4`: next window
- `M-Left`: previous window
- `M-Right`: next window
- `M-Up`: previous session
- `M-Down`: next session
- `S-F3`: move to the pane on the left
- `S-F4`: move to the pane on the right

## Session and pane actions

- `F6`: detach from the current tmux session
- `C-F6`: kill the current pane
- `F7`: enter copy mode
- `F8`: rename the current window
- `C-F8`: rename the current session
- `M-F9`: toggle `synchronize-panes` for the current window
- `S-F11`: toggle zoom for the active pane
- `F5`: reload `~/.tmux.conf` and show a reload message

## Tools

- `prefix + g`: open lazygit in a temporary popup
- `prefix + G`: open lazygit in a normal tmux window, closing the window when lazygit exits

## Copy mode

The config uses `vi` keys in copy mode.

- `v`: begin selection
- `V`: select line
- `C-v`: toggle rectangle selection
- `y`: copy selection to the macOS clipboard with `pbcopy` and exit copy mode

## Notes

- `C-s` requires `stty -ixon` in your interactive shell config, otherwise many terminals will intercept it for flow control.
- `M-Left`, `M-Right`, `M-Up`, and `M-Down` depend on your terminal sending the expected Alt-arrow sequences.
