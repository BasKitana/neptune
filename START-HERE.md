# Manual setup for Neptune

For a prebuilt workspace, use the [preview installer](docs/INSTALL.md). The preview includes Herdr and needs no profile changes. Its version is `Neptune 0.1.0`. The manual profiles report `NEPTUNE v2` and can take precedence over the installed command. See [which launcher is running](docs/COMMANDS.md#which-launcher-is-running). The instructions below are for integrating the shell profiles by hand.

Neptune uses an existing terminal and shell installation. Choose the instructions for the shell where you run your projects. For an update, back up your active configuration and merge only the changes you need. Keep your runtime paths, hooks, sign-ins, session history, worktrees, and recovery records.

## Choose permissions

The supplied shell profiles give Codex and Claude full local tool access by default in Neptune. To keep each CLI’s native permissions, set this before launching Neptune, or put it in your shell startup file before loading the Neptune profile.

**PowerShell 7**

```powershell
$env:NEPTUNE_FULL_ACCESS = '0'
```

**Bash**

```bash
export NEPTUNE_FULL_ACCESS=0
```

Explicit CLI permission flags take precedence. See [Permissions and sessions](docs/SETUP.md#permissions-and-sessions) for the exact defaults.

## Windows

For the split previews in the [walkthrough](https://baskitana.github.io/neptune/#walkthrough), use a [current Neptune build of Herdr](CONTRIBUTING.md) and [enable split previews](docs/SETUP.md#mouse-input) before launching.

1. In PowerShell 7, run `Get-Command herdr` and check which executable it resolves to. The [profile template](config/windows/profile.ps1) uses that command. Keep any existing custom Herdr path if you use Neptune’s tab and sidebar controls.
2. Merge [herdr.toml](config/windows/herdr.toml) into `~/.config/herdr/config.toml`. Merge the [Windows WezTerm settings](config/windows/wezterm.lua) into your active WezTerm configuration if you want it to open Neptune automatically.
3. Merge the profile template into `~/.config/neptune/profile.ps1`. Place [DirectoryNames.format.ps1xml](config/windows/DirectoryNames.format.ps1xml) beside it. Open the PowerShell startup file identified by `$PROFILE` and add the following line once.

```powershell
. "$HOME/.config/neptune/profile.ps1"
```

4. Follow [Agent integration](#agent-integration), then open a fresh PowerShell window. Run `neptune doctor` for diagnostics. If mouse movement types characters into a pane, see the [Windows mouse repair](docs/WINDOWS-MOUSE-FIX.md).

## Ubuntu and WSL

1. Merge [environment.bash](config/linux/environment.bash) into `~/.config/neptune/environment.bash` and [herdr.toml](config/linux/herdr.toml) into `~/.config/herdr/config.toml`. Add this line once to your interactive `~/.bashrc`.

```bash
source "$HOME/.config/neptune/environment.bash"
```

2. For an installed Herdr on PATH, run `neptune` from Bash. The [WSL WezTerm template](config/linux/wezterm.lua) expects a distribution named `Ubuntu` and an executable [launcher](config/linux/neptune) at `~/.local/bin/neptune`.
3. For the pinned version of the custom tab interface, run `bash /absolute/path/to/neptune/scripts/launch-neptune.sh` from your project folder. Substitute the actual checkout path. The first launch builds the pinned Herdr revision using Rust, Zig 0.16.0, and Herdr’s build dependencies. See [how the updater selects a revision](docs/SETUP.md#keep-the-custom-terminal-ui-in-sync-on-ubuntu-or-wsl). Later launches reuse the cached build. The current pin predates the [right-side split fix](CHANGELOG.md#unreleased). After updating the checkout, reopen through this same launcher.

## Agent integration

Use Node.js for the hooks and Python for the helper scripts. Install the files from [skills/neptune/scripts](skills/neptune/scripts/) together under `~/.local/share/neptune/`. For agent instructions, review the [Neptune skill](skills/neptune/SKILL.md) and [global guidance](config/GLOBAL-AGENTS.md) alongside your existing rules.

Merge the matching hooks into the CLI you use. Keep Herdr’s session-state scripts and existing unrelated hooks. Review hook trust in each CLI.

| Shell | Codex | Claude |
| --- | --- | --- |
| PowerShell | [Windows hooks](integrations/windows.json) | [Windows hooks](integrations/windows-claude.json) |
| Bash | [Ubuntu hooks](integrations/ubuntu.json) | [Ubuntu hooks](integrations/ubuntu-claude.json) |

## Verify the setup

1. Open a fresh shell outside Herdr. Run `neptune --version` to check that the shell profile loaded. This reports the launcher version.
2. Change to a project folder and run `neptune`, or use the custom Ubuntu launcher above. Check that Herdr opens a shell in your project. Running `neptune` inside Herdr skips starting a nested session.
3. Start your preferred CLI and check the pane label. Use `codex resume` or `claude --resume` to reopen a saved conversation.

See [daily commands](docs/COMMANDS.md) for shortcuts and saved chats. For source changes, see [offline checks](docs/VERIFICATION.md). Maintainers should also read [AGENTS.md](AGENTS.md) before changing an existing installation.
