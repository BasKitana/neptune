# Provenance and distribution boundary

[terminal/](terminal/) contains Neptune’s modified [Herdr](https://github.com/herdrdev/herdr) source, imported from the [pinned commit](config/herdr-ui-revision) with its history. Its [Apache 2.0 license](terminal/LICENSE) and upstream notices remain in that directory. Neptune’s own code is licensed under [Apache 2.0](LICENSE). Third-party code and assets retain their original terms.

The main branch does not bundle WezTerm, Codex, Claude, FirstMate, Ollama, model weights, third-party skills, executables or package caches. [sources.json](sources.json) identifies upstream installation sources; each upstream project retains its own license and notices. Install and inspect upstream packages from their publishers on the destination.

Preview packages include the modified Herdr engine built from the release source. The [Ubuntu launcher](scripts/launch-neptune.sh) separately builds the pinned revision. Windows packages also include Microsoft ConPTY with its license and notices. See the licenses directory in each package.
