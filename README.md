# neptune

Neptune opens a terminal workspace for each project. **WezTerm** provides the terminal window. **Herdr** runs inside it and manages sessions, panes, tabs, and the sidebar. Start **Codex** or **Claude** in any pane when you want an agent.

[Watch the 57-second showcase](media/neptune-showcase.mp4) · [Watch the narrated walkthrough](docs/neptune-demo.mp4)

## Open a project

Already configured? Open PowerShell 7 or Bash outside Herdr, change to your project folder, and run `neptune`. The launcher derives the Herdr session name from the folder path. Run it again from the same folder to reconnect to a running workspace.

> The supplied profiles default to full local tool access for Codex and Claude inside Neptune. See [permission settings](START-HERE.md#choose-permissions) before starting an agent.

- Run `codex` or `claude` in a shell. To continue a conversation, use `codex resume` or `claude --resume`.
- In the custom Herdr build, click **+** to open a shell. Drag a tab to a pane edge to split the view or onto a pane to group tabs.
- Switch terminals in the sidebar. Use **×** to close a terminal tab.

See [daily commands and keyboard shortcuts](docs/COMMANDS.md) for pane navigation, saved chats, and diagnostics.

## Set up or update

This repository contains configuration templates, launchers, and agent hooks. Cloning it leaves your installed profiles unchanged.

Clone the repository and enter the project folder.

```sh
git clone https://github.com/BasKitana/neptune.git
cd neptune
```

If you already cloned `BasKitana/neptune-setup`, keep your checkout and update its HTTPS remote from inside that folder.

```sh
git remote set-url origin https://github.com/BasKitana/neptune.git
```

Follow [START-HERE.md](START-HERE.md) for [Windows](START-HERE.md#windows) or [Ubuntu and WSL](START-HERE.md#ubuntu-and-wsl).

## Where the interface lives

The [custom Herdr source](https://github.com/BasKitana/neptune/tree/neptune/terminal-motion) lives on the `neptune/terminal-motion` branch. The [revision file](config/herdr-ui-revision) selects the build used by the [Ubuntu launcher](scripts/launch-neptune.sh). The [Windows profile template](config/windows/profile.ps1) runs `herdr` from PATH. If your installed profile already selects a custom executable, preserve that setting when merging updates.

## Development

Run the offline checks from the repository root:

```sh
python -m unittest discover -s scripts/intelligence -p 'test_*.py'
node scripts/intelligence/test_hook_entry.cjs
```

See [Verification](docs/VERIFICATION.md) for details.
