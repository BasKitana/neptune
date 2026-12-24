# Install Neptune 0.1.0

The developer preview runs in your existing terminal. It bundles the customized Herdr engine. WezTerm and AI agents are optional. It leaves shell profiles, credentials, and agent settings alone. Your existing shell startup files still run.

The [walkthrough](https://baskitana.github.io/neptune/#walkthrough) shows a newer source build. The [right-side drag and sidebar fixes](../CHANGELOG.md#unreleased) are absent from v0.1.0. See [split controls](COMMANDS.md#split-and-regroup-terminals) for keyboard alternatives.

## Get the preview

Use the [release page](https://github.com/BasKitana/neptune/releases/tag/v0.1.0) to download an archive and compare its SHA-256 hash with `checksums.txt`. Extract the entire archive, keeping the launcher, engine, settings and notices together. Run `./neptune doctor` from the extracted folder. The builds are unsigned. Follow your device’s software policies.

Alternatively, review the [PowerShell](https://github.com/BasKitana/neptune/blob/v0.1.0/install.ps1) or [Bash](https://github.com/BasKitana/neptune/blob/v0.1.0/install.sh) installer before running it. These commands execute the installer from the release tag. They verify the archive against the checksum file from the same release.

### Windows x64 — PowerShell 7

```powershell
irm https://raw.githubusercontent.com/BasKitana/neptune/v0.1.0/install.ps1 | iex
```

Open a new terminal after installation. The installer adds `~/.neptune/bin` to your user PATH. If another profile defines a Neptune function, use `& "$HOME/.neptune/bin/neptune.cmd" doctor`. To skip the PATH change, save the script locally and run `./install.ps1 -NoPath`.

### Linux x64 and ARM64

```bash
curl -fsSL https://raw.githubusercontent.com/BasKitana/neptune/v0.1.0/install.sh | bash
```

The command lives at `~/.local/bin/neptune`. Add that directory to PATH if needed. Linux builds target glibc systems. Choose one installation method per machine.

### Homebrew on Apple Silicon or Linux

```sh
brew install baskitana/neptune/neptune
```

The [Homebrew tap](https://github.com/BasKitana/homebrew-neptune) uses the release archives on Linux. On Apple Silicon it builds the tagged source with Rust and Zig 0.16. The Mac build is experimental and pending verification. Use `brew upgrade baskitana/neptune/neptune` or `brew uninstall baskitana/neptune/neptune` for this method.

## First session

From a project directory in a fresh terminal, run these commands. If the version says `NEPTUNE v2`, [check which launcher is running](COMMANDS.md#which-launcher-is-running).

```sh
neptune --version
neptune doctor
neptune agents
neptune
```

Start any installed CLI in the workspace. Press **Ctrl+B**, release, then **?** for shortcuts or **q** to detach. Use `neptune --wezterm` to open an installed WezTerm. Run `neptune config` to create and locate a personal copy of the defaults. The launcher assigns each project path a distinct preview session. Herdr may also use its existing per-user state.

## Update or remove

Save the installer from the desired release and run it again for an update. Old managed versions stay on disk. To switch back, rerun the previous version’s installer. Save work and close the relevant processes before changing versions.

- PowerShell 7 uses `./install.ps1 -Action uninstall`.
- Bash uses `bash install.sh uninstall`.

These remove the managed command and archive its binaries under `~/.neptune/`. Personal settings remain. For a manually extracted archive, remove only the folder you extracted.

## Preview limits

The installer does not configure AI integrations or change approval settings. The separate [profile templates](../START-HERE.md) include broader permissions and are intended for manual setup. The [historical engine test failures](VERIFICATION.md#custom-herdr-build) concern tab dragging and API compatibility. Automated installation tests exercise the command line. They do not certify interactive mouse behavior on every platform.
