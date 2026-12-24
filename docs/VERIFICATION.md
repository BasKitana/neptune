# Verify Neptune

Run these checks from the root of the main checkout. Use PowerShell 7 for the Windows profile and Bash for the Ubuntu profile. On Windows, Git Bash can run the Bash fixture.

```text
python -m unittest discover -s tests -p 'test_*.py'
node tests/test_hook_entry.cjs
pwsh -NoProfile -File tests/test_profile.ps1
bash tests/test_profile.sh
python tests/benchmark_output.py
```

## What the checks cover

- Python tests cover the legacy task database, worker selection, output retrieval, timeouts and error handling.
- Node tests simulate CLI naming, Grok compatibility, session registration, worker reports and inactive hooks.
- The shell tests use stub CLIs to check launch flags and resume arguments. The PowerShell suite also checks folder history and archiving.
- The benchmark uses a mocked launch and a fixed transcript. It measures output size and helper calls. It cannot establish changes in subscription allowance.

## Package a preview

1. Set the same three-part release version in [install.sh](../install.sh) and [install.ps1](../install.ps1). Update the versioned examples in the README, [installation guide](INSTALL.md) and Pages site. The legacy shell profile version is independent.
2. Run [Build terminal engines](../.github/workflows/engine.yml) on main. Changes under `terminal/` trigger this automatically. Keep the numeric run ID from the Actions URL. Artifacts expire after five days.
3. Run [Package and test preview](../.github/workflows/preview.yml) on main with that ID. The workflow checks the terminal source tree, packages each launcher and tests installation, bad checksums, updates, removal and settings preservation in temporary homes. Enable the optional Mac job for a native Apple Silicon build.
4. Review the draft and its SHA-256 file before publishing. For an existing release, the workflow leaves the release intact and retains the new test artifacts in Actions. Keep unsigned builds marked as previews.
5. Recheck the published downloads and update the [Homebrew formula](https://github.com/BasKitana/homebrew-neptune/blob/main/Formula/neptune.rb) with the verified digests and source revision. Pages serves `docs/` from main.

## Custom Herdr build

From [terminal/](../terminal/) in this checkout, run `cargo test --locked --lib` for the terminal library and `cargo test --locked --bin herdr` for the application. Add `--offline` if the dependencies are cached.

The right-side drop regression test is ignored by default. From `terminal/` in Bash, run `NEPTUNE_SNAP_PREVIEW=1 cargo test --locked --bin herdr neptune_drag_right_emits_dock_for_active_and_inactive_tab -- --ignored`. In PowerShell, set `$env:NEPTUNE_SNAP_PREVIEW = '1'` in a fresh test shell and run the same Cargo command. Confirm the test ran and passed.

### Historical results

On Windows at `0423d0b4`, the library passed. The application run had 3,378 passes, 11 ignored tests and two failures. Recheck these before relying on tab drag behavior or API compatibility.

- `tab_click_waits_for_release_and_drag_reorders_by_stable_id`
- `advertised_client_shell_method_shapes_stay_at_the_v1_contract`

## Live checks

Record the launcher version and engine revision. With the sidebar expanded, check that both pane borders fit. Drag a second tab to each edge, regroup the tabs, then split the right pane again. Compare the result with the [walkthrough](https://baskitana.github.io/neptune/#walkthrough). Record results separately for the released preview and a source build.

Use a genuine Herdr session for sidebar naming, mouse actions, native permissions, session restoration and worker delivery. Never synthesize pane IDs for live commands. Follow the [startup checks](../START-HERE.md#verify-the-setup) and [Windows mouse checks](WINDOWS-MOUSE-FIX.md) where relevant. Verify FirstMate separately on hosts where it is installed.
