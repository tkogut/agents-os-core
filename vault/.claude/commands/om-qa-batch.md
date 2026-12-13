---
description: Batch QA of the base branch, both sides. --cut opens a batch (refuses while one is open, ranges from the last green tag, commits the record, opens the batch PR with a deterministic QA package). The tester side builds the smoke-plus-checklist, marks testing started, and records blockers, bugs and the verdict. Use for \"cut a QA batch\", \"test today's batch\", \"batch verdict\".
---

Przeczytaj instrukcje ze skilla `om-qa-batch` z pliku `.claude/skills/om-qa-batch/SKILL.md` (lub `.agents/skills/om-qa-batch/SKILL.md`) i wykonaj zadanie zgodnie z jego procedurą.
Trigger context: @om-qa-batch

Dodatkowe argumenty/kontekst od użytkownika:
$ARGUMENTS
