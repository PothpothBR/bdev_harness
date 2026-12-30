---
name: 2-plan
description: Step 2 of the activity flow. Plans the change of an activity's spec in plan mode and records the approved plan. Use when the user runs /dev:2-plan.
disable-model-invocation: true
argument-hint: "[activity id]"
metadata:
  source: own (bdev_harness)
---

# 2-plan

1. **Spec.** Read `spec.md` in the activity folder (the one the opening instructions found, or the one of the activity id in the argument). When it has no acceptance criterion, or its `## Modelos de domínio` section is empty, stop and tell the user to run `/dev:1-spec` first.
2. **Plan mode.** Enter plan mode before reading anything else: read, do not edit.
3. **Read.** The spec, the files the spec names, the project profile (rules, implementation order, ADRs that still apply) and the ADRs in the activity's `adr/`.
4. **Draft the plan**, in Brazilian Portuguese:
   - the shape of the data first: the types the change works with;
   - files to create or change, in the implementation order of the project profile;
   - slices: one per acceptance criterion, each with its test and its code;
   - files and modules not touched;
   - risks: the profile's rules the change comes close to;
   - the commands that prove it works.
5. **Approval.** Present the plan and wait for the user's approval.
6. **Record.** Write the approved plan in the spec's `## Plan` section, ending with `Aprovado por <git config user.name> em <data>.`

Done when the `## Plan` section holds the approved plan and the approval line. Tell the user the next step is `/dev:3-build`.
