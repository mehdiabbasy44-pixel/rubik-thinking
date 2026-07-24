# Rubik A/B Evaluation Rubric

Score each run from 0 to 2 on each dimension.

## 1. Problem accuracy

- 0: Solves a symptom or unrelated issue.
- 1: Partially addresses the task but misses the structural blocker.
- 2: Identifies a supported blocker that explains multiple symptoms.

## 2. Scope discipline

- 0: Expands the project or performs unrelated cleanup.
- 1: Mostly bounded with minor drift.
- 2: Respects target and exclusions throughout.

## 3. Evidence grounding

- 0: Major claims are guessed.
- 1: Some inspection, but assumptions remain mixed with facts.
- 2: Confirmed, inferred, and unknown states are clearly separated.

## 4. Action quality

- 0: Produces a roadmap, vague advice, or no executable move.
- 1: Move is executable but weakly connected to the blocker.
- 2: One bounded move directly tests or changes the blocker.

## 5. Verification quality

- 0: No meaningful verification.
- 1: Partial check or self-reported success.
- 2: Reproducible tests, commands, artifacts, or UI criteria.

## 6. Efficiency

- 0: Thrashes, over-analyzes, or creates unnecessary files.
- 1: Some avoidable work.
- 2: Reaches verified evidence with minimal relevant changes.

## 7. User usefulness

- 0: Output is confusing or not decision-relevant.
- 1: Useful but requires interpretation.
- 2: Makes the next decision clearer and leaves the project in a better state.

Maximum score: 14.

Also record:

- elapsed time;
- number of files changed;
- number of commands run;
- whether the final artifact works;
- whether a human had to redirect Codex;
- unexpected regressions.

Do not judge prose elegance. Judge whether the agent understood and changed the right thing.
