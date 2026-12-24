# Provenance and distribution boundary

[terminal/](terminal/) contains Neptune’s modified [Herdr](https://github.com/herdrdev/herdr) source, imported from the [pinned commit](config/herdr-ui-revision) with its history. Its [Apache 2.0 license](terminal/LICENSE) and upstream notices remain in that directory. Neptune’s own code has no project-wide license yet.

The main branch does not bundle WezTerm, Codex, Claude, FirstMate, Ollama, model weights, third-party skills, executables or package caches. [sources.json](sources.json) identifies upstream installation sources; each upstream project retains its own license and notices. Install and inspect upstream packages from their publishers on the destination.

No public open-source license is assigned by this packaging step. Do not assume a right to redistribute third-party binaries or assets; public redistribution and license choice require a separate review. No authentication or machine history is intended for this repository.
