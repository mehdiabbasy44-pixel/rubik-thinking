# Rubik Cube State Schema

Use this schema when the project benefits from a durable record. Do not create it automatically for tiny tasks.

```yaml
rubik:
  task_id: string
  scope:
    target: string
    exclusions: [string]
  solved_state:
    - id: S1
      condition: string
      verification: string
  current_state:
    confirmed:
      - claim: string
        evidence: string
    inferred:
      - claim: string
        basis: string
        confidence: low|medium|high
    unknown:
      - string
    contradictions:
      - string
  dimensions:
    - name: string
      state: aligned|partial|misaligned|unknown
      evidence: string
  relationships:
    - type: edge|corner
      dimensions: [string]
      misalignment: string
      evidence: string
  cube_lock: string
  one_move:
    action: string
    affects: [string]
    verification: string
    exclusions: [string]
  result:
    status: not_started|executed|verified|failed
    evidence: [string]
    remaining_misalignment: string
```

## Evidence priority

Prefer evidence in this order:

1. Passing/failing tests and reproducible commands.
2. Runtime behavior and logs.
3. Source code and configuration.
4. Current project documentation.
5. User statements about current state.
6. Agent inference.

A lower-priority source can override a higher-priority source only when the contradiction is explicitly explained.
