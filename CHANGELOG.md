# Changelog

## Unreleased

- Fixed drag-to-split so stacked tabs can split into both left and right halves, including nested panes inside a right-hand split.
- Matched the initial sidebar width to the rendered layout so the expanded sidebar no longer clips the right pane.
- Added a narrated walkthrough to the [README](README.md) and [website](https://baskitana.github.io/neptune/#walkthrough), with English captions on the website.

## [0.1.0](https://github.com/BasKitana/neptune/releases/tag/v0.1.0) · Developer preview

- Published portable archives for Windows x64, Linux x64 and Linux ARM64 with checksums and per-user installers.
- Added `neptune doctor`, `neptune agents`, `neptune config` and `neptune --wezterm` to the preview launcher.

- Added the customized Herdr source under `terminal/` with its history and license.
- Moved hook templates to `integrations/`, platform settings to `config/windows/` and `config/linux/`, and demo media to `assets/`.
- Moved regression checks to `tests/` and the Herdr updater to `installers/`. The existing updater and launcher paths remain available.
