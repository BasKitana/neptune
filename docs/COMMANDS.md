# Daily commands

| Command | Action |
|---|---|
| neptune | Open/attach NEPTUNE for the current project; use Projects when launched from home |
| neptune --version | Show the updated build name |
| neptune doctor | On Windows, show where WezTerm launches from, identify running WezTerm console hosts, and check their files against the mouse-tested runtime |
| proj | Go to Projects |
| pwd / ls / cd folder / cd .. | Navigate |
| codex | Start Codex with native behavior; use codex resume for existing sessions |
| codex resume --all | Pick an older chat across directories |
| stack | List saved Codex chats for the current folder in Windows PowerShell |
| stack 1 | Resume chat number 1 from the displayed list |
| stack -Archive 1 | Dismiss chat number 1 using Codex archive. The command prints how to restore it |
| claude | Start Claude in the current pane; use --continue or --resume to resume |

Windows Neptune shows up to six recent saved Codex chats when the shell opens or enters a folder. The list uses Codex history for that folder, with the most recently updated chat first.

Herdr prefix: Ctrl+B, release, then key. Verify destination bindings in prefix+?.

| Key after prefix | Action |
|---|---|
| v / - | Split side-by-side / top-bottom |
| h j k l | Focus left/down/up/right |
| Tab / z | Next pane / zoom toggle |
| c / n / p | New / next / previous tab |
| 1..9 | Select tab |
| Shift+T / Shift+W | Rename tab / Space |
| w | Space picker |
| [ | Keyboard copy mode: Space selects, movement extends, y copies, Esc exits |
| Shift+R | Reload config |
| q | Detach, keeping session running |
| x / Shift+X | Close pane / tab; may terminate its processes |

Clipboard: Shift-drag selects/copies in WezTerm; Ctrl+Shift+C copies a host selection; Ctrl+V or Ctrl+Shift+V pastes. Herdr mouse selection can copy independently. Test both paths on the laptop.

For visible workers, use the NEPTUNE skill and ~/.local/share/neptune/herdr_agents.py, inside genuine Herdr context. Keep real pane/tab references and inspect actual chat output.

NEPTUNE v2: delegation is optional. Use local_tools.py check for bounded check results; details retrieves full output in pages. Use herdr_agents.py inspect NAME for status; add --transcript only when needed. FirstMate owns tracked tasks on supported hosts. NEPTUNE_FULL_ACCESS=0 selects native/default permissions for a launch. Native permission flags remain available.
