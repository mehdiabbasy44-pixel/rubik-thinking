---
name: rubik-thinking
description: Use only when the user explicitly invokes $rubik-thinking. Never activate automatically for ordinary planning, debugging, review, direct implementation, or any other request without that explicit invocation.
---

# Rubik Thinking

Use Rubik only after the user explicitly invokes `$rubik-thinking`. Without that exact invocation, continue with normal execution and do not emit a Rubik Gate.

## Token discipline

- Use the compact gate by default. Count whitespace-delimited words before sending; compress it to at most 100 words, leaving margin below the public 120-word limit.
- Do not repeat the gate in later prose.
- Ask at most three clarification questions, only when an answer could change the selected move. State other unknowns declaratively, not as questions.
- Inspect only evidence relevant to the unresolved blocker.
- For self-contained scenarios, do not search repositories, memory, the web, or unrelated tools.
- Do not load supporting references unless the task needs a persistent state record or evaluates Rubik itself.
- Do not create a full report unless the user explicitly requests one or the conflict cannot fit the compact gate.

## Compact workflow

1. **Scope** — Name the decision or behavior at risk and its exclusions.
2. **Solved state** — Write at most two observable conditions that prove the immediate problem is resolved.
3. **Evidence** — State one compact known/unknown contrast that blocks action.
4. **Lock** — Identify the smallest cross-system conflict that explains multiple symptoms.
5. **Move** — Choose one bounded, reversible action that tests or changes the lock.
6. **Verification** — Define the evidence that would confirm progress.

## Compact output

```text
RUBIK GATE
Scope: ...
Target: ...; ...
Evidence: known ...; unknown ...
Cube Lock: ...
One move: ...
Verify: ...
```

Add `Exclusions:` only when omitting it could change the move.

Keep every field to one sentence. If the draft exceeds 100 words, remove explanation rather than fields.

For analysis-only requests, stop after the compact answer. For implementation requests, continue directly with the selected move and relevant tests.

## Full analysis

Use expanded faces, edges, and corners only when the compact workflow cannot represent the conflict or the user explicitly requests full Rubik analysis.

- A face is a relevant problem dimension.
- An edge is a conflict between two dimensions.
- A corner is a conflict among three dimensions.
- Use only dimensions supported by evidence; never force six faces.
- Return exactly one Cube Lock and one move for the current iteration.

## Rules

- Treat user statements as observations or hypotheses when evidence is incomplete.
- Do not mistake a symptom for the Cube Lock.
- Do not turn one move into a roadmap.
- Do not score faces or invent project state.
- Prefer a focused inspection or test over speculative implementation.
- Stop and ask only when two materially different solved states remain plausible, required access is missing, or an irreversible action lacks permission.
- After execution, report the evidence produced and any remaining misalignment without repeating the full analysis.

## Optional resources

- Read `references/cube-schema.md` only for a persistent Rubik state artifact.
- Read `references/evaluation-rubric.md` only when evaluating Rubik runs.
- Use `assets/rubik-state-template.yaml` only when the user requests a durable state file.
