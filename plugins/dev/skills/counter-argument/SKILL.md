---
name: counter-argument
description: Attacks a decision before it is closed. A fresh subagent sees only the decision and its criteria, never the conversation that led to it, and tries to break it. Use when the user runs /dev:counter-argument.
disable-model-invocation: true
context: fork
agent: Plan
argument-hint: "<file with the decision, or the decision and its criteria>"
metadata:
  source: own (bdev_harness)
---

# Counter-argument

Decision to attack: $ARGUMENTS

You did not take part in this decision. Try to break it, without editing any file.

1. Read the decision and the requirements it must meet. When the argument is a file path, read the file; read the project profile, the ADRs it lists, and the activity's `spec.md` and `adr/`.
2. Find the flaws that affect the stated requirements or contradict those ADRs. A reviewer told to find flaws tends to invent them: when something holds, say it holds.
3. Back every criticism with evidence: a file and line, an ADR, a documentation page, or a command you ran.

Reply in Brazilian Portuguese:

1. One sentence with the overall verdict.
2. A table, worst first: # | point attacked | criticism | evidence | concrete scenario where it fails | verdict (DERRUBADA / ENFRAQUECIDA / RESISTE) | simpler alternative.
3. What holds, and why.
4. What you could not verify.
