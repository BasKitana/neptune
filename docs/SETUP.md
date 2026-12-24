# Neptune setup reference

For the [portable preview](INSTALL.md), run `neptune config` to create or locate `~/.neptune/config/herdr.toml`. The rest of this guide covers [manual profiles](../START-HERE.md). These templates assume an existing shell and terminal installation. Merge only the relevant settings and keep backups outside the checkout.

## Windows profile

On Windows, copy `config/windows/DirectoryNames.format.ps1xml` beside the merged Neptune profile. Its directory listing view wraps full names in narrow panes.

In the PowerShell 7 executable used by WezTerm, use `$PROFILE` to locate the startup file, including when Documents is redirected to OneDrive. Add `. "$HOME/.config/neptune/profile.ps1"` to that file after merging the Neptune profile. Install `skills/neptune/scripts/doctor.ps1` in `~/.local/share/neptune/` for on-demand Windows diagnostics.

## Mouse input

The preview and the pinned Ubuntu launcher set `NEPTUNE_SNAP_PREVIEW=1` automatically. When using a manual profile with Neptune’s customized Herdr, set `$env:NEPTUNE_SNAP_PREVIEW = '1'` in PowerShell or `export NEPTUNE_SNAP_PREVIEW=1` in Bash before starting the local client. The flag enables the split overlay on local endpoints. It cannot add the [newer split fixes](../CHANGELOG.md#unreleased) to an older binary.

If the Neptune sidebar ignores clicks, set `mouse_capture = true` under `[ui]` in your active Herdr config. On Windows, the Neptune profile uses `~/.config/herdr/config.toml`. Choose **Reload config** in Herdr's global menu to apply the change to the open client. In WezTerm, hold Shift while dragging to select text with the terminal.

If moving the mouse types numbers or garbage into a PowerShell pane, install the verified Microsoft ConPTY runtime pair for WezTerm and update the launch shortcuts. Keep Herdr mouse capture enabled for tabs, splits, selection, and sidebar controls. Follow the [Windows mouse-input repair](WINDOWS-MOUSE-FIX.md).

## Task tracking and memory

FirstMate is the only task authority on hosts where its upstream runtime is installed and supported. Require the actual FM_HOME and installed instructions; retain task IDs, briefs, inboxes, worktrees, and recovery/session references. A compact current brief contains goal, decisions, relevant files, verified check/revision, blocker, next action. Load history only when needed. NEPTUNE diagnostic artifacts track launches/output, not a parallel backlog.

Check the destination’s installed instructions and `FM_HOME` before using FirstMate. If unavailable, work directly. Preserve existing `neptune.py` and `governance.sqlite3` data for legacy access. Keep the active database on its owning host outside synced folders.

## Permissions and sessions

In an active Neptune Herdr shell, the supplied profiles add `--no-daemon` to Codex. By default they also add `--sandbox danger-full-access` and `--ask-for-approval never` independently. Setting only a sandbox flag still leaves the approval default in effect, and vice versa. Claude defaults to `--permission-mode bypassPermissions` unless you supply a permission mode or the explicit skip-permissions flag.

Set [NEPTUNE_FULL_ACCESS=0](../START-HERE.md#choose-permissions) before launching to leave both CLIs’ permission settings to their native configuration. Codex still receives `--no-daemon`. Existing processes retain their launch settings. Native restrictions and destination permissions still apply.

Keep native session commands (`codex resume`, `claude --continue` / `--resume`) and current history. Do not copy session stores or auth through Git. Keep Herdr restore settings, clipboard, navigation, and the existing sidebar unchanged. The sidebar starts with the CLI name. Once the agent understands its assignment, it sets a short role for its own pane. The label persists across follow-up prompts and can change when the assignment changes.

## Hooks and runtime

The [hook adapter](../skills/neptune/scripts/hook-entry.cjs) expects Herdr’s session scripts in `~/.codex/` and `~/.claude/hooks/`, named `herdr-agent-state.ps1` on Windows or `herdr-agent-state.sh` on Ubuntu. Keep these installed separately. Merge windows.json / ubuntu.json for Codex and the corresponding -claude.json for Claude. Preserve unrelated hooks and native trust; remove retired NEPTUNE delegation handlers. Naming and worker reports are optional/nonblocking. Worker Stop reports are bounded evidence for review, not automatic success or acknowledgment loops. Install all current runtime scripts together. Existing portable Python/Codex repairs are bounded and local; do not download or replace credentials during repair.

## Usage

Prefer supported native usage/status evidence. local_tools.py can read explicit native Codex JSONL logs without returning chat contents or reading credentials. Missing data stays unknown. Context size, cached input, and subscription allowance are distinct. Do not install a daemon, cookie reader, extra model summarizer, or Hermes merely to claim savings. Read skills/neptune/references/local-tools.md for compact checks and log pagination.

## Keep the custom terminal UI in sync on Ubuntu or WSL

Point your existing Neptune shortcut at `bash /absolute/path/to/neptune/scripts/launch-neptune.sh` once. The updater fetches the pinned commit from the checkout’s `origin`. Verify that remote points to the Neptune repository. Then run `git pull --ff-only` in that checkout and reopen Neptune. On launch, the script builds and caches the Herdr revision pinned by the checkout if it is missing. Later launches reuse the cached binary. The [pin](../config/herdr-ui-revision) selects a standalone Herdr commit. Updating the checkout alone does not rebuild changes under `terminal/`. The updater needs Rust via rustup, Zig 0.16.0, and the Herdr build prerequisites on the first build. Existing Neptune settings and session files stay in their usual locations. This launcher is for Ubuntu/WSL. Native Windows builds use a different executable.
