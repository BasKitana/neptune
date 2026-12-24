# Worker model policy

This policy applies to specialists launched by the [worker helper](../scripts/herdr_agents.py). The portable launcher does not select a model. The user chooses the main AI model and effort; never change its configuration or active selection.

## Selection

Judge the actual scope, risk, complexity and uncertainty across all work: coding, debugging, testing, review, research, planning, documents and file operations. Task titles alone do not determine capability requirements. Choose the least expensive adequate attempt, considering retries as well as initial token usage. Do not add an LLM routing call, daemon or provider.

| Characteristics | Initial Codex choice |
|---|---|
| Simple, mechanical, bounded output | GPT-6 Luna, low |
| Normal bounded coding/review/research | GPT-6 Luna, medium |
| Complex scope or uncertainty | GPT-6 Luna, high |
| Security, concurrency, migration/data-loss risk | GPT-6 Sol, high |

Only models listed by that host's Codex catalogue are selectable. Supported effort levels come from the selected model's metadata. This is cached capability evidence, not proof of current account access; actual UI/CLI verification is still required. If the catalogue is missing or unsupported, stop and refresh `/model`, rather than guessing.

Known economical fallback for missing GPT-6 Luna is GPT-5.6 Luna. Stronger non-restricted choices prefer GPT-6 Sol, then GPT-5.6 Terra, then GPT-5.6 Sol. Do not interpret version numbers as prices. These preference tiers are a documented policy snapshot, not guaranteed token savings or API price estimates.

The main AI may explicitly choose any other visible catalogue model and any supported effort when justified by task evidence. Supply `--reason`. Automatic defaults avoid max/ultra; explicit use needs a concrete reason. Later user requests for a specific worker model are honored within the approval rules.

**GPT-6.1 Sol and GPT-6 Astra always require task-specific human approval**, at every effort level, including versioned IDs in those model families. High effort on other models does not itself require approval: the restriction applies to the listed model families.

After one failed bounded attempt, a focused retry can use Luna high. Complex work that failed once can use GPT-6 Sol medium. After two failed attempts, stop automatic retries and request a scoped escalation decision. Do not silently create duplicate workers or switch settings in an existing busy conversation. Inspect existing progress before reusing or replacing a worker.

## Visible-worker interface

Inside a real Herdr pane:

```bash
python3 ~/.local/share/neptune/herdr_agents.py spawn "Frontend Engineer" \
  --harness codex --cwd "$PWD" \
  --complexity bounded \
  --task "Implement the agreed small UI change; run its focused acceptance checks."
```

The default complexity is `bounded`; choose `simple`, `complex`, or `sensitive` from actual task evidence. `--failed-attempts 0|1|2` carries observed failures, not speculative estimates. `--model`, `--effort`, and `--reason` allow a justified explicit choice. The helper validates before creating a tab, then launches Codex with explicit model, `model_reasoning_effort`, and the CLI setting `service_tier="default"`. It never changes the parent's configuration.

Records live at `~/.local/state/neptune/workers/<actual-worker-name>.json`. Compact output includes model/effort, submitted state, worker/pane IDs, and a details path. Scope and launch diagnostics stay in local records. The record describes launch settings, not proof that the running model never changed. Completion reports identify the worker and link to full local output; verify actual changes and checks before acceptance.

Initial dispatch remains non-blocking. Say submitted until activity is observed, and verified complete only after checking results and acceptance criteria. Keep context narrow, tool outputs bounded and evidence targeted; do not shorten away necessary validation.

## Restricted-model approval

An attempted restricted launch stops before creating a pane and emits `approval_request` containing `scope_digest`, `model`, and `effort`. Show the task, reason and proposed settings to the human. Only after an explicit approval for that task, save those exact fields plus `user_reference` identifying the actual human approval, then retry with `--approval-file <record.json>`.

The scope digest includes role, full assigned task, directory, model and effort. A change invalidates the record. Do not create a blanket approval, invent a human reference or treat approval of the environment as approval for a restricted worker. These local records enforce workflow consistency; with unrestricted filesystem access they are not a tamper-proof security boundary. Global agent instructions remain necessary for manual CLI launches and in-chat model changes.

## FirstMate and legacy records

Use FirstMate’s installed instructions for tracked tasks on supported hosts. Preserve task IDs, briefs, worktrees and recovery references. The routing and review commands in `neptune.py` belong to the legacy workflow. Preserve its database for historical access and avoid creating a second task ledger.

## Review worker results

Check the actual changes, acceptance criteria, tests and unresolved risks before reporting completion. Return specific defects to the same available worker when appropriate. Keep the original work and recovery references intact.

## Verification limits

Tests cover capability selection, all supported effort choices, restricted approvals, invalid/missing/hidden catalogue entries, retries, explicit launch arguments, records, and preservation of main AI config. Live launch/UI and completion delivery require a real Herdr session. The desktop setup chat must not fake Herdr environment variables to perform that check.
