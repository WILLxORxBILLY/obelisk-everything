# D-core-014

## What this pack is

One file, part 1 of 6 of `2-core-and-proofs/20261222-repo-obelisk-v6/archive/PROVED-archive.md`. No date. It is a generated list of Lean theorem statements (001, 004). All claims are labelled `ai`.

The task said the pack holds v6 and v7 documents. It holds only this v6 file, and no v7 text. What the file lists is older work: the Lean of obelisk v1, carried inside v6.

## What it says the algorithm is

It does not say. There are no steps, loop, questions, start conditions or finish rule. It gives theorem statements and the names of locked definitions, not the bodies of those definitions. So what a word like "cell", "load", "switch" or "persuadability" means cannot be fully settled from here.

The v6 header warns that nothing in the archive is stated on the invariants of the v6 core, that v1 and v3 each have their own geometry, and that live results are in `WALL.md` (002, 003). Do not read these as facts about the current algorithm.

## What the v1 statements contain (my plain-English reading)

- Geometry. A cone, with equal down and across arms only at slope 1 (006, 007). A formula for one place's interior share (008). Two places with the same single shares can have different joint shares, so no rule on single shares gives the joint one (009, 010).
- Residuals. One move can raise one residual while another falls (011). Simple event bookkeeping fails (012). Turning alone can raise the interior residual (013).
- Loops and switching. A self-sustaining state exists exactly above a gain threshold (014). There is at most one nonzero such state on a connected loop (015).
- Memory. It can depend on the kind of input (018). Without loss only the total input matters; with loss the order matters (019, 020).
- A candidate law with persuadability, activation, refractory count and fatigue. It stays in bounds and has one trajectory per start (025, 026). Mirror-symmetric set-ups give no net flow; an uneven threshold breaks the symmetry (029, 030).
- Cone dynamics. Moves shrink a gap, keep angles, create no new links, and never change azimuth (031 to 033, 037). Quiet steps leave cells in place while persuadability relaxes (034, 035).

## What is proved, what runs

The header claims 6751 theorems and 1635 locked definitions on three standard axioms (005): 5812 theorems from v1 and 939 from v3. It names a gate command and weekly CI (004). I ran nothing and did not check the Lean. Many entries are small helper lemmas. The only thing described as running is the proof check.

## Corrections and limits inside the statements

The file has no retractions in words. Some statements are counterexamples or limits:

- A lossy medium breaks the lossless bound (016).
- A stated gate condition was too weak to force zero (027).
- Configuration alone does not determine the next configuration (036).
- Local gain at a lit state can equal 1 (039).
- A step size of 1 can oscillate forever (041).

The file does not say which earlier claims these answered.

## Contradictions

None found. Results with different hypotheses (lossless or lossy, loss or no loss) are not in conflict.

## Latest statement

None can be dated. The only placement is the header: this is an archive outside the v6 live build (002).

## Not read, or not settled

I read all 9049 lines of the pack. Parts 2 to 6 of this file are not in the pack, including, as far as this part shows, all v3 results. Also missing here: `WALL.md`, `core/Obelisk/Primitives.lean`, `scripts/wall.py`, `archive/ArchiveGuardrails/` and the Lean sources. Claim quotes from long theorems are the last 60 words, so the theorem name may sit above the quoted line.
