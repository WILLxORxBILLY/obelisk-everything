# H-older-docs-030

Everything here is dated Dec 8 and 9, 2026, or has no date. It is older v4 material. Treat it with caution. Claim ids below drop the prefix `H-older-docs-030-`.

## What the pack is

- A citation audit of two "mind-meld" design documents. No date.
- A FormalGen README (an outside paper re-built) and the mind-meld report.
- Gemini chats. One on a non-git design (Dec 8). Two on a "capsule" design (Dec 9). The latest dated items are the two final replies, pasted at 19:00 and 19:15 UTC on Dec 9.
- Lean build logs from a "number-free core" handoff (names and axioms only).
- Two retired Dec 8 planning documents (a red-team verdict and a "spear tip" synthesis).

## What it says the algorithm is

There are two different pictures. Neither mentions the 32 words or a written language spec.

**Dec 8 (v4).** Each expression is a two-way box (act and update) with private state. There is no round loop (033). Nothing runs unless a mismatch touches its boundary (034). The One Rule promotes an inner change only if used-up mismatch locks in new constraint (035). Idle expressions go quiet, not deleted (036). Proposed changes: tags do not decide who meets (038, 040); add an offline pruning gate (037). Memory would track which change reads what another wrote, and could remove a bad patch with its dependents (041, 042).

**Dec 9 (capsules).** Four values: is, is not, is both, is neither (014). Each excitation is a sealed capsule. Merges happen inside it (006). Two capsules stay two; nothing is deleted (007, 008). Conflict never collapses to nothing (009). Walls strip origin (011). Siblings cannot certify each other; survival comes from ordered probes against a hidden medium (010, 017). Records are one-way: a failed probe never becomes constraint (019, 020). Within an epoch values only rise; then a latch updates and wires reset (026, 027).

## Origins of ideas that may survive in December

- **History-free merge.** Billy's words: no global clock or version history; "the marginal computation IS the merge" (004). He also says he does not want git (001).
- **Geometry.** Billy proposes two symmetric fields (005) and relational capsules (006).
- **Otherness.** Peer agreement is blind to a shared error (017, 049, 054).
- **Record test.** "Fresh probe passed at sight" earns credit (019). This looks like a forerunner. That link is my inference.
- **Charge.** Log theorems: mismatch rises only by a failed check (050); zero marginals can carry nonzero charge (051). The capsule chats use "charge" differently, as four bits from physics.
- **Cone.** The spear-tip document claims the ring cone lets boundary readings see all hidden pairing (053). The red team says this fails in floating point (052). The two are about different arithmetic.

## Dropped or corrected

- The audit: only 28 of 85 claims fully supported (043). The physics "proof" of separate identity is not in the paper (044). The claimed trace/lens identity is not there (045). The proposed canonical hash can collide (046).
- Pijul: the mind-meld rejects it as main store but keeps its ideas (042). The red team calls it dead and says use git or jj (055). That goes against Billy's no-git line (001).
- A babbling demo smuggled its answer in (021). An earlier seal rank label was wrong (024).
- "Meet if share a tag" connects nearly everything (040).

## Problems I found in the latest material

1. **The "synthesis" is also hand-written.** The composite's step is the same update the test environment makes (022). In the Rust code, the wiring list is built but never read by the step function. So nothing was discovered. The reply admits search for wiring is unsolved (023).
2. **A final Rust test would fail.** Matrix 0x00A5 is labelled and tested as swap-symmetric (029). My own recomputation says it is not. The rank claim itself holds (030). But the "3 valid matrices" count at rank 2 is wrong by my brute force: I count 24.
3. **The "no lock-in" example never locks.** By my hand trace, the latch stays off in all three steps (028). Recovery from conflict is not tested by it.

## Proof status

- The logs list theorem names, not statements. One early run rested on `sorry`; a later one is clean (048). Referee names suggest some statements are empty (047); I could not check.
- Chat claims that Lean passed "exit 0" are reports inside pasted text. I did not run any pack code.

## Contradictions

- Rank-3 seal: first called the open Markov boundary, later shown necessarily one-sided (024, 030).
- Cone tomography: working versus dead (052, 053).
- Early chat B flags saturation at BOTH (032); the last reply answers with epoch reset (027), leaving "when to close an epoch" open (031).

## Open and missing

- Where sealed probes come from on a new topic (059).
- Missing: Billy's `new project.pdf`; the picture or list in one chat where he first gives his four-state ontology; the Lean sources behind the logs; local scripts the Dec 8 documents cite.

## Reading

I read every line of the pack. I read the long Lean, Rust and reference blocks in full but did not check them line by line, apart from the three points above.
