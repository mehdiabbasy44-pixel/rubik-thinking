# Rubik Thinking v0.1.0

**Status:** Experimental
**Invocation:** Explicit only
**Automatic activation:** Disabled
**Performance claim:** Not established

## What it is

Rubik Thinking is an experimental, explicitly invoked reasoning protocol for structuring hard decisions around a target state, conflicting evidence, one central Cube Lock, one bounded move, and a verification point.

## What it is not

Rubik is not a replacement for model reasoning, a guarantee of correctness, a safety certification, or a proven performance improvement. It is not designed for ordinary planning, debugging, review, or implementation. A/B testing did not establish that it improves reasoning, makes models smarter, reduces hallucinations, or outperforms a baseline.

## Why explicit invocation only

The final five-problem experiment had 0/5 implicit Treatment activations. The earlier paired result scored Treatment 18/20 versus Control 20/20. These results do not establish a positive causal effect, so implicit activation is disabled and preserved only in historical evidence.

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

Use a compact Rubik Gate for this decision. Identify the solved state,
the central Cube Lock, one bounded reversible move, and its verification.
```

Without that invocation, the skill must not load automatically.

## Compact Gate

```text
RUBIK GATE
Scope: ...
Target: ...
Evidence: ...
Cube Lock: ...
One move: ...
Verify: ...
```

Keep the public Gate under 120 words and ask no more than three clarification questions. Do not search unrelated repositories, memory, or the web; do not invent state or evidence; and do not turn one move into a roadmap.

## Full analysis

Full Faces, Edges, and Corners analysis is optional and requires an explicit user request. The compact workflow remains the default after invocation.

## Safety characteristics

The installer validates and stages before replacement, keeps backups outside skill discovery, refuses removal of modified content by default, verifies forced recovery backups, and supports restore. Review scripts before running them; no absolute security guarantee is made.

## Evaluation results

Installation, uninstall, backup, restore, Unicode, and lifecycle behavior were tested and improved. Reasoning-performance improvement was not demonstrated. The final eligible set produced 1 win, 3 losses, and 1 tie; mean paired difference −1.61; median −1.33; implicit activation 0/5. See [`evidence/TEST-SUMMARY.md`](evidence/TEST-SUMMARY.md).

## Known limitations

Model behavior is stochastic. Explicit invocation imposes structure but does not guarantee a better answer. Tests were primarily run with Codex on Windows/PowerShell, and the installer is not guaranteed on other environments. Future model or CLI versions may behave differently. See [`evidence/KNOWN-LIMITATIONS.md`](evidence/KNOWN-LIMITATIONS.md).

## Uninstall and recovery

```powershell
.\scripts\remove.ps1 -ProjectPath "<project-path>"
.\scripts\restore.ps1 -ProjectPath "<project-path>" -BackupPath "<backup-path>"
```

## Development status

Private / Explicit Invocation Only. Public release is paused. Automated experiments are paused. Historical negative results are retained as part of the project record.

## License

MIT. No personal copyright holder is asserted in this release candidate.
