# Obelisk research: working folder

Opened 2026-10-11 on Will's order: "i want to launch another session in claude that will be to explore both prior scientific work that obelisk touches on as well at potential extensions of the theory and new hypotheses".

**Rules (BRIEF.md):**
- Prior work, extensions and hypotheses stay strictly apart.
- Nothing here is Obelisk's theory unless Will says yes.
- Nothing was written to Hermes, any repository, the record, canonicle-desk or the formalization folder.

| File | Contents | State |
|---|---|---|
| BRIEF.md | The order and the rules | given (updated by the formalization session: S1–S52) |
| PRIOR-WORK.md | 29 entries mapping Obelisk elements to existing science, each with the kind of correspondence and where it differs | draft 1, citations checked |
| CITATIONS.md | Verification status, DOI or URL, and notes for every source | 2026-10-11; one source UNVERIFIED (search budget ran out) |
| EXTENSIONS.md | E1–E8, all PROPOSED | draft 1 |
| HYPOTHESES.md | HY1–HY5, all HYPOTHESIS | draft 1 |
| QUESTIONS.md | Q1 put to Will; Q2–Q7 queued | Q1 awaiting answer |
| lean-test/ | Copy-on-write clone of the approved Lean project, plus `Obelisk/Research.lean` (E4, E7a, E7c, E7d) | builds; 13 new theorems; no `sorry`; standard axioms only |

**Lean check:**

```bash
cd ~/exports/obelisk-research-20261011/lean-test && PATH="$HOME/.elan/bin:$PATH" lake env lean Obelisk/Research.lean
```
