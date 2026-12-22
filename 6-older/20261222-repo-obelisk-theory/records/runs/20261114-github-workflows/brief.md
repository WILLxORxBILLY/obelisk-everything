# Brief: GitHub's workflows fail on every push (tracker #236)

Agent-written 2026-11-14 by the head session `b7231f99`.

**Question.** Why does every push to `main` fail on GitHub while the local checks pass, and what stops it from happening again?

**On whose word.** Will, typed to the head session on 2026-11-14, with a screenshot of a side session's diagnosis: "FIX IT SYSTEMATICALLY. I DON'T GIVE A FUCK YOU NEED TO JUST LEARN FROM YOUR MISTAKES AND MAKE THEM NOT REPEATABLE".

**Scope.** The three workflows under `.github/workflows/`, the local checks, the push procedure. No theory file.

**Deliverable.** The three failures fixed; a local check that looks at what GitHub looks at; a push procedure that waits for GitHub's result; the procedure written where the next session reads it.
