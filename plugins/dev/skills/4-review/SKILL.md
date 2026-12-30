---
name: 4-review
description: Step 4 of the activity flow. Reviews the change against the activity's spec and the project profile's rules, has the developer explain the diff and writes the PR/MR body. Also reviews someone else's branch. Use when the user runs /dev:4-review.
disable-model-invocation: true
argument-hint: "[branch to review, for reviewer mode]"
metadata:
  source: own (bdev_harness)
  license: MIT for the borrowed part, see ../../THIRD_PARTY_NOTICES.md
---

# 4-review

Write every message to the user in Brazilian Portuguese. Save files you produce in the activity folder (the one the opening instructions found). Read the project profile first: gate commands, base branch, whether the project has screens.

## Review

1. **Gates.** Run the gate commands of the project profile. When one fails, stop: the activity goes back to `/dev:3-build`.
2. **Diff.** Save `git diff <base branch>...HEAD` plus the uncommitted changes to `artifacts/4-review-diff.txt` in the activity folder.
3. **Spec axis.** In a subagent, compare the diff with the activity's `spec.md` and report, quoting the spec line for each finding: (a) requirements missing or partial; (b) behaviour the spec did not ask for; (c) requirements that look implemented but wrong.
4. **Rules axis.** Run the `dev:revisor` agent with the diff file, the spec path and the project profile path.
5. **Verdict.** Show both reports, worst finding first. A missing acceptance criterion, unrequested behaviour, or a rules or security finding blocks the delivery: the activity goes back to `/dev:3-build`.

## Delivery

6. **Bring it to the developer's branch.** Before asking for the explanation, make the change readable in the developer's own checkout. When the work is in another worktree or branch, propose committing it and bringing it to their working branch (the feature branch they use). Commit, merge and push only after their explicit go-ahead.
7. **Explain the diff.** Ask the developer to explain, in their own words, what the change does and why each file changed. Compare the explanation with the diff. Point to each part they got wrong or left out and ask again; suggest `/dev:how` or `/dev:wait-what` when they are stuck. The explanation is theirs: never write it for them.
8. **Use it.** Only when the change has a screen: ask the developer to open the screen and use it as a user. Ask for a screenshot and save it in the activity's `prints/`.
9. **Index.** Update the activity's `INDEX.md`: state and next step.
10. **PR/MR body.** Fill [pr.md](../../modelos/pr.md) with the developer's explanation, the scope, the evidence, the risks and the checks, and save it as `artifacts/pr-body.md` in the activity folder. The delivery is released: the developer opens the PR or MR.

## Reviewer mode

When the argument names another person's branch, run steps 1 to 5 on that branch (compare it with the base branch of the project profile) and stop. Report the findings for the PR or MR review.
