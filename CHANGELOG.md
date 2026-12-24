# Changelog

## Unreleased

- Added the customized Herdr source under `terminal/` with its history and license.
- Moved hook templates to `integrations/`, platform settings to `config/windows/` and `config/linux/`, and demos to `assets/`.
- Moved regression checks to `tests/` and the Herdr updater to `installers/`. The existing updater and launcher paths remain available.
- Fixed drag-to-split so stacked tabs can split into both left and right halves, including nested panes inside a right-hand split.
- Made the initial sidebar sizing match the rendered layout so the right pane is no longer clipped when the sidebar is expanded.
