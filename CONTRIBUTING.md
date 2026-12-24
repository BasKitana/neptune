# Contributing to Neptune

Start with the [repository guide](README.md#repository-guide). Use a topic branch and keep changes focused. Keep personal profiles, authentication data, chat transcripts and generated builds out of Git.

Run the [offline checks](docs/VERIFICATION.md) for the affected platform. For terminal changes, read [Herdr’s contributor guide](terminal/CONTRIBUTING.md) and run Cargo from `terminal/`. To try local edits, build with `cargo build --locked` there and use the resulting executable in a separate test session. The [Ubuntu launcher](scripts/launch-neptune.sh) builds the pinned revision. The portable preview uses its bundled engine. Set [the split preview flag](docs/SETUP.md#mouse-input) when testing tab drags in a local build.

For a terminal import, preserve upstream history and licensing. Verify the imported tree against the intended Herdr commit and update [the launcher pin](config/herdr-ui-revision) when the build is ready for users. The updater runs Cargo at the fetched repository root, so the pin must refer to a standalone Herdr tree.

Include the platform, results and any untested behavior in your pull request. Follow [SECURITY.md](SECURITY.md) for sensitive reports.
