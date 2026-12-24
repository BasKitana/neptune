# Neptune

Neptune opens a terminal workspace for each project. Use your existing terminal or **WezTerm**. The bundled **Herdr** engine runs inside it and manages sessions, panes, tabs, and the sidebar. Start **Codex** or **Claude** in any pane when you want an agent.

https://github.com/user-attachments/assets/d5c784b8-04d3-4d73-aa74-0bc1867571bc

[Watch with English captions](https://baskitana.github.io/neptune/#walkthrough)

The walkthrough shows the current source build. The **v0.1.0 preview** predates the right-side split and sidebar sizing fixes. See the [changelog](CHANGELOG.md) for the differences.

## Install the developer preview

[Website](https://baskitana.github.io/neptune/) · [Downloads](https://github.com/BasKitana/neptune/releases/tag/v0.1.0) · [Installation and removal](docs/INSTALL.md)

**Windows x64 · PowerShell 7**

```powershell
irm https://raw.githubusercontent.com/BasKitana/neptune/v0.1.0/install.ps1 | iex
```

**Linux x64 and ARM64**

```bash
curl -fsSL https://raw.githubusercontent.com/BasKitana/neptune/v0.1.0/install.sh | bash
```

**Homebrew · Linux and experimental Apple Silicon source build**

```sh
brew install baskitana/neptune/neptune
```

Review the [PowerShell](https://github.com/BasKitana/neptune/blob/v0.1.0/install.ps1) and [Bash](https://github.com/BasKitana/neptune/blob/v0.1.0/install.sh) scripts before running remote code. No AI subscription is required to open a workspace. Run `neptune doctor` to verify the installation. The portable preview leaves your shell profiles and CLI permission settings alone.

## Open a project

Open a fresh terminal outside Herdr, change to your project folder, and run `neptune`. With the preview, use `neptune --wezterm` to launch in WezTerm if it is installed. The launcher derives the Herdr session name from the folder path. Run it again from the same folder to reconnect to a running workspace.

> The optional manual profiles default to full local tool access for Codex and Claude inside Neptune. See [permission settings](START-HERE.md#choose-permissions) before starting an agent.

- Run `codex` or `claude` in a shell. To continue a conversation, use `codex resume` or `claude --resume`.
- In the custom Herdr build, click **+** to open a shell. Drag the new tab toward an edge and release when **Split** appears. Drop it on **Join tabs** to group terminals again.
- Switch terminals in the sidebar. Use **×** to close a terminal tab.

See [daily commands and keyboard shortcuts](docs/COMMANDS.md) for pane navigation, saved chats, and diagnostics.

## Advanced setup from source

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

## Repository guide

| Directory | Contents |
| --- | --- |
| [terminal](terminal/) | Customized Herdr source and [Apache 2.0 license](terminal/LICENSE) |
| [integrations](integrations/) | Codex and Claude hook templates |
| [config](config/) | [Windows](config/windows/) and [Linux](config/linux/) profiles, WezTerm and Herdr settings |
| [scripts](scripts/) | Ubuntu and WSL launcher and updater entry point |
| [installers](installers/) | Preview launcher, packaging tools and pinned Herdr updater |
| [skills/neptune](skills/neptune/) | Agent instructions and runtime helpers |
| [tests](tests/) | Regression tests and offline benchmark |
| [docs](docs/) and [assets](assets/) | Guides, website and narrated walkthrough |

The [Ubuntu launcher](scripts/launch-neptune.sh) uses a cached build of the [pinned revision](config/herdr-ui-revision). It fetches that revision from `origin` on a cache miss. Local edits under `terminal/` require a separate development build. The [Windows profile](config/windows/profile.ps1) resolves `herdr` from PATH. Keep any existing custom executable path when merging updates.

## Development

Run the offline checks from the repository root:

```sh
python -m unittest discover -s tests -p 'test_*.py'
node tests/test_hook_entry.cjs
```

See [Contributing](CONTRIBUTING.md), [Verification](docs/VERIFICATION.md), and [third-party notices](THIRD_PARTY_NOTICES.md).

## License

[Apache 2.0](LICENSE). See [third-party notices](THIRD_PARTY_NOTICES.md) for bundled components.
