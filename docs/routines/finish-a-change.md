# Routine: finish a change

1. `node tools/check/check.js` passes (it can't prove the game works, only that names, frames and registrations line up).
2. `KANBAN.md` updated in the same commit: IN TESTING row, cards, any decision or open question.
3. The matching `docs/context/*.md` updated if a system's rules or functions changed.
4. A bug that cost a playtest round gets a line in `docs/context/traps.md`.
5. Commit by file name (never `git add -A`), in a themed batch, with a short "how to test" list and what couldn't be checked.
6. Merge and push only when Jared approves.
