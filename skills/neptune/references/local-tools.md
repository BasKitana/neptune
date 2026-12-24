# Compact local tools

Run the installed helper directly from a shell. For example, in PowerShell run these commands from the repository root. In Bash use `python3` in place of `python`. Substitute the returned `details_path` for the placeholder.

```powershell
python "$HOME/.local/share/neptune/local_tools.py" check --timeout 120 -- node tests/test_hook_entry.cjs
python "$HOME/.local/share/neptune/local_tools.py" details "<details_path>" --field stderr --offset 0 --limit 2000
```

The portable launcher and supplied profiles do not define `neptune check` or `neptune details`. Use those shortcuts only if your installed profile supports them. The helper defaults to a 120-second timeout.

- `check --cwd <directory> -- <executable> <arguments...>`: runs once without shell interpolation; returns exit code, timeout state, bounded stdout/stderr tails, and details_path. A failed check also exits nonzero. Full output stays in a local JSON file.
- `details <details_path> --field stdout --offset 0 --limit 2000`: retrieves a page. Omit field for a saved worker event. Follow next_offset; shortened explicitly indicates omissions. Limit is 1..12000 characters. To inspect stderr, use `--field stderr`.
- `usage <explicit-native-Codex-log.jsonl> ...`: returns the latest cumulative native token totals and reported rate-limit data. It does not return chat content, read credentials, estimate missing counts, or infer subscription savings. Treat absent evidence as unknown. Claude and other log formats remain unsupported.

Logs live under ~/.local/state/neptune/details, outside the project and Git. They can contain command output; preserve normal private host storage. Full native agent history remains in the native CLI session. Worker status does not fetch transcripts; `inspect NAME --transcript` explicitly requests the recent 120 lines, paginated. For complete older history use the native session, not this bounded recent view.

A short result is not a substitute for checking relevant code and failure evidence. On supported hosts, FirstMate retains task history and compact briefs; these JSON files are diagnostic artifacts, not another task database.
