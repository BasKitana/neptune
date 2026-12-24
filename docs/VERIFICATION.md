# Verify Neptune

Run these checks from the root of the main checkout. Use PowerShell 7 for the Windows profile and Bash for the Ubuntu profile. On Windows, Git Bash can run the Bash fixture.

```text
python -m unittest discover -s scripts/intelligence -p 'test_*.py'
node scripts/intelligence/test_hook_entry.cjs
pwsh -NoProfile -File scripts/intelligence/test_profile.ps1
bash scripts/intelligence/test_profile.sh
python scripts/intelligence/benchmark_output.py
```

## What the checks cover

- Python tests cover the legacy task database, worker selection, output retrieval, timeouts and error handling.
- Node tests simulate CLI naming, Grok compatibility, session registration, worker reports and inactive hooks.
- The shell tests use stub CLIs to check launch flags and resume arguments. The PowerShell suite also checks folder history and archiving.
- The benchmark uses a mocked launch and a fixed transcript. It measures output size and helper calls. It cannot establish changes in subscription allowance.

## Custom Herdr build

The terminal source lives on [neptune/terminal-motion](https://github.com/BasKitana/neptune/tree/neptune/terminal-motion). In a separate checkout of the [pinned revision](../config/herdr-ui-revision), run `cargo test --locked --lib` for the terminal library and `cargo test --locked --bin herdr` for the application. Add `--offline` if the dependencies are cached.

On Windows at `0423d0b4`, the library passed. The application run had 3,378 passes, 11 ignored tests and two failures. Recheck these before relying on tab drag behavior or API compatibility.

- `tab_click_waits_for_release_and_drag_reorders_by_stable_id`
- `advertised_client_shell_method_shapes_stay_at_the_v1_contract`

## Live checks

Use a genuine Herdr session for sidebar naming, mouse actions, native permissions, session restoration and worker delivery. Never synthesize pane IDs for live commands. Follow the [startup checks](../START-HERE.md#verify-the-setup) and [Windows mouse checks](WINDOWS-MOUSE-FIX.md) where relevant. Verify FirstMate separately on hosts where it is installed.
