---
name: 1-spec
description: Step 1 of the activity flow. Interviews the developer about an activity and writes its spec in the activity folder. Use when the user runs /dev:1-spec.
disable-model-invocation: true
argument-hint: "<activity id> <task in one sentence>"
metadata:
  source: own (bdev_harness)
  license: MIT for the borrowed parts, see ../../THIRD_PARTY_NOTICES.md
---

# 1-spec

Show at most 3 questions per message, so the reader is not overloaded. This limit wins over `grilling`'s "ask the whole frontier": when the frontier has more than 3 questions, ask 3 and leave the rest for the next round.

The activity folder and the project profile are the ones the opening instructions found. When the session has no activity folder yet, run the opening steps first with the activity id from the arguments.

1. **Task.** Take the activity id and the task from the arguments; ask for what is missing.
2. **Size.** When the change fits in one sentence, the spec is short (Objetivo, Modelos de domínio, Critérios de aceite, Estimativa) and its `## Plan` reads `Dispensado: tarefa pequena.` Ask only the decisions still open. The user still writes the acceptance criteria in their own words; a bare "yes" to your suggestions is not an answer, so ask them to state each decision. Then go to step 7.
3. **Context.** Read the activity's `INDEX.md` and every note already in the activity folder (the idea may have started before this step), the project profile (glossary, rules, ADRs that still apply) and the ADRs in the activity's `adr/`.
4. **Interview.** Call the Skill tool with `dev:grilling` and work until no decision is left assumed. Cover: behaviour and edge cases with input and output examples; what is out of scope; where to change and an existing file to imitate; restrictions; where the tests go (the seams); and an estimate in hours. The user writes the acceptance criteria; you may suggest the command that checks each one.
5. **Someone else knows.** When an answer depends on another person, tell the user to run `/dev:to-questionnaire` and continue with the rest.
6. **ADR.** Offer an ADR in the activity's `adr/` only when a decision is hard to reverse, surprising without context and the result of a real trade-off.
7. **Goal check.** Restate in your own words what the user's goal is and what problem they are solving. Wait for their confirmation.
8. **Write.** Create `spec.md` in the activity folder from [spec.md](../../modelos/spec.md), in Brazilian Portuguese, with every section filled except `## Plan`.
9. **Domain models.** When the task creates, changes or removes a business rule, create or change the models it touches in the activity's `diagramas/`: a Mermaid `classDiagram`, each piece marked `<<Aggregate>>`, `<<Entity>>` or `<<ValueObject>>`, notes only when short and direct. Each model covers the scope that makes sense; there is no fixed size. List the files in the spec's `## Modelos de domínio`. When no business rule changes, write `Nenhuma regra de negócio muda.` there.

Done when `spec.md` exists, every section is filled and the user confirmed the goal. Tell the user the next step is `/dev:2-plan`.
