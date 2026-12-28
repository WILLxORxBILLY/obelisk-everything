# Pack A-obl-002: .obl final report, implementation edition, reconciliation and settlement studies

Claim ids below drop the prefix "A-obl-002-".

## What this is and its dates

Design reports dated 20 December 2026. It holds the final report, a seam program, the README and two search outputs of obl-forced-29580, the implementation edition, the reconciliation ("third pass") and the settlement ("second pass"). All are design recommendations. They say no ratification or deployment happened.

The pack's copy of the final report has many removed lines, and it has no answer newer than 20 December. I also read parts of files outside the pack: the final report and its decision record, and the thread `conversation/main.md`. That thread holds the latest answers, dated 21 December UTC.

## What it says the algorithm is

- The core is small. A query is an input, `other` (XOR) or `change` (AND). Recovery asks whether a record fixes a query (026).
- An expression, in the live design, is one continuing AI session (027).
- The unifying rule covers three things. A record is enough if no required future can tell apart what it merges. A release is allowed if it shows nothing extra. A participant also needs an accepted obligation to act (001).
- Memory keeps histories apart only when some future observation differs. It does not pick the action (028). For guarded crossing there is a written all-length result for the exact record (029).

## A1, the law of interaction

- Settled, under stated premises: keeping every pairwise comparison, and using no reference beyond the actor, allows only identity or the actor's turn (002, 004). The text says this is checked in Lean. I did not rerun it.
- The working law is guarded: read B(x,y); on 0 do nothing; on 1 replace (x,y) by (x+y,x) (006).
- Left open: A1 says what can happen, not that it happens (005). The settlement said no universal law was admitted (020). The A1 and A2 labels came from "Optimus", not the user (018).

## A2, what selects the next interaction

- Old rule: smallest worst case, then price; return ties (012).
- Final report, correcting it: find the plans that meet an accepted obligation, then rank by cost (008, 010, 013). A counterexample shows why (011). One viable first act is forced; several leave a set (008). Symmetry can block any single choice (009).
- The progress rule is a new design decision, not a theorem (007, 016).
- Left open: whether a formulation binds its owner without separate acceptance; spending limits, arbitration and the right to stop (014); whether any self-starting trigger ever occurs (015). Settlement: trigger, objective and stop policy open (021).

## Is it fully deterministic? Latest answer

No, not as an unqualified claim.

- Final report (20 Dec): replay is deterministic only with every input bound, including model answers and samples (034, 036). The historical implementation cannot be certified universally deterministic (035).
- 00:11 UTC, 21 Dec, answering a demand to prove 100% determinism (039): the calculus is deterministic, but the comparison record alone does not fix its successor (041). With one selection law in one three-state domain every step is forced (042). A reverse rule also exists and the primitives do not choose (043).
- 00:40 UTC, the newest I found: a bare positive comparison cannot pick a participant (044). The whole ordered transformation can keep the order (045). Preserving its effect alone does not fix who passes through; a stated `braid` does (046). If one expression forces strictly more questions than the other, the direction of new information is fixed (047). A forced autonomous direction for every prior pair is refuted for the existing implementation (050). Whether every closed expression lacks a selector, or the axioms alone compel execution, is not established (051).
- The open question is now: when several distinctions can be supplied, is one forced next, or is the whole set the result? (049)

## Changes and corrections

- The final report replaces "split the most first, abstain on ties" (010, 012).
- The 00:40 answer withdraws the view that a direction bit must generally be supplied (048).
- F23 and F24 stay withdrawn (019).

## Contradictions and cautions

- Settlement calls A2 "trigger on accepted events, unique best productive offer". The final report drops the productive-split requirement (012, 013).
- "Direction is already there" (045, 047) sits beside "refuted" for every prior pair (050). The difference is what extra structure is assumed: named pair and candidate products, or strict containment.
- Rank 64 shift-by-64 and backend differences remain release gates (033). No proof of the whole compiler (032).

## What I did not read or could not settle

- Pack lines 691 to 1204 (the rest of the theorem-name index in `canon-choice.txt`, and `canon-memory_iff.txt`) were not read in full. I filtered for non-index lines and saw only some module names. I read the rest of the pack.
- `SeamProjection.txt` is a generated program; I drew nothing from it.
- Outside the pack I read only parts of `conversation/main.md` (not most of it), and nothing of substance in `obl-complete-edition`, `obl-unified` or `obl-direction-29580`. I did not establish whether anything in them, or after 00:40 UTC on 21 December, changes these answers.
- I ran no code or proofs.
