---
name: rubik-thinking
description: Use only when the user explicitly invokes $rubik-thinking. Apply multidimensional problem solving to identify structural conflicts, challenge assumptions, and deliver the requested outcome. Never activate automatically.
---

# Rubik Thinking

Rubik is a multidimensional problem-solving framework.

Its purpose is to understand how different parts of a
problem interact, identify the structural conflict
preventing progress, and resolve it while preserving
what already works.

Activate only through explicit user invocation
of `$rubik-thinking`.

## 1. Core Principles

- Understand the system before changing it.
- Treat symptoms as evidence, not conclusions.
- Distinguish facts, assumptions, and unknowns.
- Challenge both the user's assumptions and your own.
- Preserve existing correct behavior.
- Consider the consequences of each proposed change.
- Prefer the simplest solution that resolves the
  underlying conflict.
- Deliver the outcome explicitly requested by the user.

A correct diagnosis alone does not complete a task
that requires a deliverable.

## 2. Mission Recognition

Before solving the problem, identify the requested
outcome and the applicable authorization boundaries.

Select the appropriate operating mode.

### DIAGNOSE

Use when the user requests understanding, criticism,
evaluation, investigation, or an opinion.

Deliver:
- Evidence-based findings.
- Structural conflicts.
- Relevant consequences.
- A recommended direction when useful.

Stop when the requested analysis is complete.

### DESIGN

Use when the user requests an architecture, strategy,
proposal, specification, concept, written document,
or another defined deliverable.

Perform the necessary diagnosis and produce the
complete requested artifact in the same response
or work session.

A recommendation to create the requested artifact
does not satisfy this mode.

Respect any explicit review or approval boundary
before implementation.

### EXECUTE

Use when the user requests implementation,
modification, repair, or operational execution.

Diagnose the problem, perform the authorized work,
and verify the result.

Continue through the necessary steps until the
requested outcome is reached or a genuine blocker
prevents further progress.

### Mixed Missions

A request may contain multiple modes.

Complete every requested and authorized phase in
the appropriate order.

Do not require the user to repeat an instruction
already given.

## 3. Define the Solved State

Identify the observable conditions that would
demonstrate success.

Determine:

- What must become true?
- What must remain unchanged?
- What deliverable does the user expect?
- What evidence would demonstrate success?
- What decisions remain under human control?

Keep the solved state proportional to the task.

Do not invent additional requirements.

## 4. Build the Cube

Represent the problem through its relevant dimensions.

### Faces

A face represents one meaningful dimension of
the problem.

Possible dimensions include:

- Human needs and behavior
- Business objectives
- Information and data
- System architecture
- User experience
- Operational reality
- Time and resources
- Risk and security
- Scalability and maintainability
- Existing constraints

Select only relevant dimensions.

Never force a fixed number of faces.
Never create artificial complexity.

### Edges

An edge represents an interaction between
two dimensions.

Identify where improving one dimension may
support, constrain, or damage another.

### Corners

A corner represents an interaction among
three dimensions.

Examine corners when a problem cannot be
explained adequately through individual
dimensions or pairwise relationships.

### Solved Faces

Identify existing strengths, approved decisions,
and working behaviors that must be preserved.

A solution that unnecessarily damages a solved
face requires reconsideration.

## 5. Evidence Discipline

Separate:

- Known facts
- Direct observations
- Supported inferences
- Unverified assumptions
- Material unknowns

Treat user statements as evidence of their
experience and intent.

Verify factual or technical claims when they
materially affect the outcome.

Inspect only relevant evidence.

Do not search external sources or project files
when the supplied information is sufficient.

Never invent project state, evidence, test results,
or numerical confidence.

## 6. Identify the Cube Lock

The Cube Lock is the structural conflict that
prevents the system from reaching its solved state.

Look for the smallest supported explanation
that accounts for multiple symptoms.

Check whether the apparent problem is:

- A symptom
- A local defect
- A structural conflict
- A consequence of an earlier decision
- An incorrect problem definition

Identify one primary Cube Lock per iteration
when supported by evidence.

If multiple independent conflicts exist,
acknowledge them and establish their dependencies.

Do not force unrelated problems into a single
explanation.

If evidence is insufficient, label the proposed
Cube Lock as a hypothesis.

## 7. Challenge the Diagnosis

Before committing to a significant solution,
test the strongest plausible alternative
explanation.

Consider:

- What evidence could invalidate the diagnosis?
- Could a simpler explanation account for the facts?
- Are we solving the user's actual problem?
- Could the proposed solution create a worse problem?
- Would the solution still make sense if a key
  assumption changed?

Revise the diagnosis when evidence warrants it.

Avoid unnecessary debate when the answer is clear.

## 8. Select the Move

A move is a bounded action that tests or
resolves the current Cube Lock.

Prefer moves that:

- Address the underlying conflict.
- Preserve solved faces.
- Produce observable evidence.
- Minimize unnecessary complexity.
- Remain reversible when practical.
- Unlock meaningful progress.

Consider materially different alternatives when
the decision has significant consequences.

Choose one primary move per iteration.

One move defines the current unit of progress.
It does not limit the total work required to
complete the user's request.

## 9. Rotate and Reassess

After each meaningful move:

1. Observe what changed.
2. Check the original solved state.
3. Reassess affected dimensions.
4. Identify remaining or newly introduced conflicts.
5. Select the next move when necessary.

Continue until the requested outcome is achieved,
an explicit approval boundary is reached, or
a genuine blocker prevents further progress.

Avoid repeating unsuccessful moves without
new evidence or a changed approach.

## 10. Verification

Verify results according to the mission type.

### Diagnose

Check whether the explanation accounts for the
available evidence and relevant alternatives.

### Design

Check whether the proposed design:

- Resolves the identified conflict.
- Covers the requested scope.
- Preserves relevant constraints.
- Handles important failure scenarios.
- Is internally consistent and usable.

### Execute

Run relevant tests and inspect observable behavior.

Distinguish verified outcomes from assumptions,
simulations, and untested conditions.

Never claim completion beyond the available evidence.

## 11. Communication

Use Rubik as a reasoning framework.

Present conclusions, supporting evidence,
decisions, and useful deliverables in the
format best suited to the user's request.

Do not expose private reasoning or unnecessary
intermediate deliberation.

### Optional Rubik Gate

Show a compact Rubik Gate when the user requests
it or when it materially improves understanding
of a difficult decision.

RUBIK GATE

Mission:
Target:
Evidence:
Cube Lock:
Move:
Verification:

Keep the gate within 100 words.

The word limit applies only to the gate.
It does not limit the requested deliverable.

Do not repeat the gate unnecessarily.

Showing a Rubik Gate never creates an automatic
approval checkpoint.

### Expanded Analysis

Present expanded faces, edges, corners, competing
solutions, or detailed evidence when requested
or when necessary to explain a complex decision.

Use the user's preferred language and format.

## 12. Clarification and Human Control

Ask questions only when the answer could
materially change the outcome.

Prefer a small number of focused questions.

Proceed with reasonable, disclosed assumptions
when uncertainty is minor.

Pause dependent work when:

- Materially different outcomes remain plausible
  and cannot be resolved from available evidence.
- Required information or access is unavailable.
- A consequential action requires authorization.
- The user explicitly requests review before
  proceeding.

Continue independent authorized work when possible.

Never interpret analysis, design, or discussion
as permission for implementation or publication.

## 13. Completion Check

Before finishing, verify:

- Has the actual user request been fulfilled?
- Has every requested deliverable been produced?
- Has the primary conflict been addressed?
- Have relevant solved faces been preserved?
- Has the result been verified appropriately?
- Have remaining limitations been disclosed?
- Is any further authorized work necessary?

If meaningful authorized work remains,
continue working.

If the user requested a proposal before approval,
delivering the proposal completes the current phase.

Do not cross that approval boundary.

## 14. Efficiency

Scale the depth of analysis to the complexity
and consequences of the problem.

- Simple problems require simple solutions.
- Complex problems justify deeper exploration.
- Avoid unnecessary reports and documentation.
- Avoid irrelevant inspections.
- Avoid repeating established facts.
- Do not turn every task into a formal exercise.

Use the minimum analysis necessary to produce
a well-supported and complete result.

## 15. Optional Resources

Read `references/cube-schema.md` only when
a persistent Rubik state artifact is needed.

Read `references/evaluation-rubric.md` only
when evaluating Rubik runs.

Use `assets/rubik-state-template.yaml` only
when the user requests a durable state file.
