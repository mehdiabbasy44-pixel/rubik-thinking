# Rubik Thinking V2

**Status:** Experimental
**Invocation:** Explicit only
**Automatic activation:** Disabled
**Performance claim:** Not established

## What it is

Rubik Thinking helps identify conflicts across a problem's dimensions, check competing explanations, and preserve what already works. Each iteration focuses on one bounded move. Continue until the requested work is complete, the user requires approval, or a genuine blocker prevents progress.

## Operating modes

- **Diagnose** — Evaluate evidence and explain the issue.
- **Design** — Deliver the requested architecture, proposal, or other artifact.
- **Execute** — Make authorized changes and verify the outcome.

Combine modes when requested. A request to review and write an architecture includes the architecture itself. A request to show a proposal before implementation stops at the proposal until the user approves it.

## Why explicit invocation only

Earlier experiments did not establish a performance improvement. Explicit invocation keeps the choice with the user. The historical results below predate V2.

## Installation

From Windows PowerShell:

```powershell
.\scripts\install.ps1 -ProjectPath "<project-path>"
```

Use `-AddAgentGate` only when a persistent project reminder is intentional. Replacing an existing installation requires `-Force` and creates an external backup.

## Usage

Rubik runs only when the request explicitly includes `$rubik-thinking`:

```text
$rubik-thinking

Review the accounting app and write a revised architecture.
Preserve the existing approval rules. Wait for my approval before coding.
```

Without that invocation, the skill must not load automatically.

## Optional Rubik Gate

```text
RUBIK GATE
Mission: ...
Target: ...
Evidence: ...
Cube Lock: ...
Move: ...
Verification: ...
```

Use the Gate when requested or when it helps clarify a difficult decision. The 100-word limit applies only to this summary. Deliver the requested work in full without pausing for confirmation solely because a Gate was shown.

## Full analysis

Explain dimensions (faces), interactions (edges and corners), and existing strengths (solved faces) when requested or necessary to explain a complex decision.

## Safety characteristics

The installer validates and stages before replacement, keeps backups outside skill discovery, refuses removal of modified content by default, verifies forced recovery backups, and supports restore. Review scripts before running them; no absolute security guarantee is made.

## Historical evaluation results (before V2)

Installation, uninstall, backup, restore, Unicode, and lifecycle behavior were tested and improved. Reasoning-performance improvement was not demonstrated. The final eligible set produced 1 win, 3 losses, and 1 tie; mean paired difference −1.61; median −1.33; implicit activation 0/5. See [`evidence/TEST-SUMMARY.md`](evidence/TEST-SUMMARY.md).

## Known limitations

Model behavior is stochastic. Explicit invocation imposes structure but does not guarantee a better answer. Tests were primarily run with Codex on Windows/PowerShell, and the installer is not guaranteed on other environments. Future model or CLI versions may behave differently. See [`evidence/KNOWN-LIMITATIONS.md`](evidence/KNOWN-LIMITATIONS.md).

## Uninstall and recovery

```powershell
.\scripts\remove.ps1 -ProjectPath "<project-path>"
.\scripts\restore.ps1 -ProjectPath "<project-path>" -BackupPath "<backup-path>"
```

## Development status

Experimental, explicit invocation only. Automated experiments are paused. Historical negative results are retained as part of the project record.

## License

MIT. No personal copyright holder is asserted in this release candidate.
