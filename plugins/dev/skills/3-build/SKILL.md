---
name: 3-build
description: Step 3 of the activity flow. Builds the approved plan of an activity's spec, the screens with mock data first when the project has screens, then test-first slices. Use when the user runs /dev:3-build.
disable-model-invocation: true
metadata:
  license: MIT, see ../../THIRD_PARTY_NOTICES.md
  adapted:
    - project steps added before the original text (entry check, order, stop rules, done)
    - seams come from the spec fields "Onde mexer" and "Critérios de aceite"
    - glossary and gate commands from the project profile
    - refactoring after each green test, inside the loop
---

# 3-build

## Before you start

1. Read `spec.md` in the activity folder (the one the opening instructions found).
2. Check that its `## Plan` section is filled and carries the approval line written by `/dev:2-plan`, or says the plan is not needed for a small task. Otherwise stop and tell the user to run `/dev:2-plan` first.
3. Read the project profile: implementation order, whether the project has screens, gate commands.

## Order

1. **Screens**, only when the project profile says the project has screens: build the screens of the plan with mock data inside the component. Ask the user to open them and confirm they look and behave as expected before going on.
2. **The rest**, in the implementation order of the project profile: one slice per acceptance criterion, with the loop below.

## Stop rules

- Two failures in a row at the same gate: write down the assumption both attempts share, then tell the user to run `/dev:diagnosing-bugs`.
- Three failures: stop and tell the user.

## Done

Every acceptance criterion has a passing test, and the gate commands of the project profile pass. Tell the user the next step is `/dev:4-review`.

# Test-Driven Development (the loop)

TDD is the red → green loop. This skill is the reference that makes that loop produce tests worth keeping: what a good test is, where tests go, the anti-patterns, and the rules of the loop. Every section applies on every cycle: consult them before and during the loop, not after.

When exploring the codebase, read the glossary of the project profile so test names and interface vocabulary match the project's domain language, and respect the ADRs the profile lists and the ones in the activity's `adr/`.

## What a good test is

Tests verify behavior through public interfaces, not implementation details. Code can change entirely; tests shouldn't. A good test reads like a specification: "user can checkout with valid cart" tells you exactly what capability exists, and it survives refactors because it doesn't care about internal structure.

See [tests.md](tests.md) for examples and [mocking.md](mocking.md) for mocking guidelines.

## Seams: where tests go

A **seam** is the public boundary you test at: the interface where you observe behavior without reaching inside. Tests live at seams, never against internals.

**Test only at pre-agreed seams.** The seams under test are the ones the spec names in "Onde mexer" and "Critérios de aceite"; read them there instead of asking. No test is written at a seam the spec does not name. You can't test everything, so agreeing the seams up front is how testing effort lands on the critical paths and complex logic instead of every edge case.

When the shape of that interface is itself in question (how deep the module is, where the seam belongs, what the interface should expose), call the Skill tool with `dev:codebase-design` for the vocabulary. It is the shared source of the module, interface, depth, seam, adapter, leverage and locality terms, and it is a reference to consult, not a session to run.

## Anti-patterns

- **Implementation-coupled**: mocks internal collaborators, tests private methods, or verifies through a side channel (querying the database instead of using the interface). The tell: the test breaks when you refactor but behavior hasn't changed.
- **Tautological**: the assertion recomputes the expected value the way the code does (`expect(add(a, b)).toBe(a + b)`, a snapshot derived by hand the same way, a constant asserted equal to itself), so it passes by construction and can never disagree with the code. Expected values must come from an independent source of truth: a known-good literal, a worked example, the spec.
- **Horizontal slicing**: writing all tests first, then all implementation. Bulk tests verify _imagined_ behavior: you test the _shape_ of things rather than user-facing behavior, the tests go insensitive to real changes, and you commit to test structure before understanding the implementation. Work in **vertical slices** instead: one test → one implementation → repeat, each test a **tracer bullet** that responds to what the last cycle taught you.

## Rules of the loop

- **Red before green.** Write the failing test first, then only enough code to pass it. Don't anticipate future tests or add speculative features.
- **One slice at a time.** One seam, one test, one minimal implementation per cycle.
- **Refactor on green.** After each test passes, clean up the code you just wrote (names, duplication) with every test still passing. Never refactor while a test is red.
