---
name: handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
metadata:
  license: MIT, see ../../THIRD_PARTY_NOTICES.md
  adapted:
    - saves to the activity folder
---

Write a handoff document summarising the current conversation so a fresh agent can continue the work. Save it as `handoff.md` in the activity folder (the one the opening instructions found).

Include a "suggested skills" section in the document, naming which skills the next agent should call the Skill tool for.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.
