# Daily commands

## Which launcher is running?

Run `neptune --version` outside Herdr. The [developer preview](INSTALL.md) prints `Neptune 0.1.0`. The [manual profiles](../START-HERE.md) print `NEPTUNE v2`. These are separate launchers with different settings and session names.

If both are installed, run `Get-Command neptune -All` in PowerShell or `type -a neptune` in Bash. To bypass a profile function, use `& "$HOME/.neptune/bin/neptune.cmd" --version` after the Windows installer or `~/.local/bin/neptune --version` after the Linux installer.

## Developer preview

| Command | What it does |
| --- | --- |
| `neptune` | Open or reconnect to the current directory’s workspace from outside Herdr. |
| `neptune --wezterm` | Start the preview in an installed WezTerm from the current directory. |
| `neptune doctor` | Check the bundled Herdr executable and validate its settings. |
| `neptune agents` | Look for Codex, Claude, Grok and WezTerm on PATH. This does not check sign-in. |
| `neptune config` | Create `~/.neptune/config/herdr.toml` if missing and print its location. |
| `neptune --help` | List supported launcher options. |

## Manual profiles

Run these commands after [loading the matching shell profile](../START-HERE.md). Both templates use the current project directory to choose a Herdr session. From your home directory they first switch to `NEPTUNE_PROJECTS`, which defaults to Documents/Projects in PowerShell and `~/Projects` in Bash.

| Command | What it does |
| --- | --- |
| `neptune` | Open or attach to the project session. Inside Herdr the launcher skips creating a nested session. |
| `neptune --version` | Print the shell template’s version, currently `NEPTUNE v2`. |
| `proj` | Change to the projects directory. |
| `codex` or `claude` | Start a CLI in this pane. See [permissions](../START-HERE.md#choose-permissions) before launching. |
| `codex resume` or `claude --resume` | Choose a saved conversation in the native CLI. |
| `claude --continue` | Continue the previous Claude conversation. |

### PowerShell 7 profile

| Command | What it does |
| --- | --- |
| `neptune doctor` | Check WezTerm paths and compare ConPTY files against the [tested pair](WINDOWS-MOUSE-FIX.md). Requires `doctor.ps1`. |
| `grok` | Label the pane and forward arguments to an existing Grok executable. |
| `stack` | List saved Codex chats for this folder. |
| `stack 1` | Resume the first chat from the displayed list. |
| `stack -Archive 1` | Archive that chat and print the restore command on success. |

The profile loads `workflow-stack.ps1` when installed. In an active Neptune Herdr shell, the first prompt and each directory change show up to six recent chats. Run `stack` again before selecting a number if you changed folders.

Some installed profiles also provide `neptune history`, `checkpoint`, `resume`, and `recover` through `checkpoints.cjs`. This checkout lacks that helper and those subcommands. Preserve existing integrations during updates. Use the native resume commands above on a fresh setup.

## Split and regroup terminals

Click **+** to create a second terminal. Drag its tab toward the left or right edge for columns, or the top or bottom edge for rows. Release over **Split**. To regroup terminals, drag a tab over another pane until **Join tabs** appears and release.

The [walkthrough](https://baskitana.github.io/neptune/#walkthrough) shows the source build. If a right-side drop fails in v0.1.0, focus the target pane and use **Ctrl+B**, then **v** to open a new shell beside it. The original tab stays in place. For manual builds, check [mouse settings](SETUP.md#mouse-input).

## Herdr shortcuts

Press **Ctrl+B**, release, then press the listed key. Use **?** after the prefix to check your active bindings.

| Key after prefix | Action |
|---|---|
| v / - | Split side-by-side / top-bottom |
| h j k l | Focus left/down/up/right |
| Tab / z | Next pane / zoom toggle |
| b / r | Toggle sidebar / enter resize mode |
| c / n / p | New / next / previous tab |
| 1..9 | Select tab |
| Shift+T / Shift+W | Rename tab / workspace |
| w | Workspace picker |
| [ | Keyboard copy mode: Space selects, movement extends, y copies, Esc exits |
| Shift+R | Reload config |
| q | Detach, keeping session running |
| x / Shift+X | Close pane / tab; may terminate its processes |

Both WezTerm templates use **Ctrl+Shift+C** to copy and **Ctrl+V** or **Ctrl+Shift+V** to paste. Hold **Shift** while dragging for WezTerm selection. Both Herdr templates enable mouse capture and copy on selection.

See [local checks and saved output](../skills/neptune/references/local-tools.md) and [optional visible workers](../skills/neptune/references/visible-agents.md).
