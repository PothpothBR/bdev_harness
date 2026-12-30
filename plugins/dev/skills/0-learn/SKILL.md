---
name: 0-learn
description: Teaches the AI development flow of this harness, its support skills and when to use each, and what to do before, during and after an activity. With "onde estou", says which step the current activity is in. Use when the user runs /dev:0-learn.
disable-model-invocation: true
argument-hint: "[onde estou | <topic>]"
metadata:
  source: own (bdev_harness)
---

# 0-learn

Source of truth: [fluxo.md](../../fluxo.md). Read it on every run and teach only what it says, in Brazilian Portuguese.

## "Onde estou?" mode

When the argument asks where the user is:

1. Read the activity folder's `INDEX.md` and `spec.md` (the opening instructions say how to find the folder), the current branch and `git status`.
2. Pick the step: no `spec.md` → step 1 (`/dev:1-spec`); spec without an approved plan → step 2 (`/dev:2-plan`); approved plan and acceptance criteria without passing tests → step 3 (`/dev:3-build`); every criterion tested and the gates green → step 4 (`/dev:4-review`).
3. Tell the user the step, why, and the next command.

## Teaching mode

Teach in parts, waiting for the user after each one:

1. before an activity: the activity folder and the project profile;
2. the 4 steps: what goes in, what comes out, who approves;
3. the support skills: when to use each one, what goes in, what comes out, and where it fits in the 4 steps;
4. the stop rules;
5. after an activity.

After each part, ask one question the user answers in their own words. When the answer is off, show the part of `fluxo.md` that answers it and ask again.

With a topic as argument, teach only that topic, then check.
