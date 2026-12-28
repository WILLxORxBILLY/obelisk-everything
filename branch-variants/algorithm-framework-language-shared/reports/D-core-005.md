# D-core-005 report

## What this pack is

The pack holds one file only: part 5 of 13 of `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`. There is no v7 text in it, although the task said there would be. Its date is unknown.

WALL.md is a generated list of Lean theorem statements and the axioms each one uses (043, outside this pack). This part has 62 module sections and 905 theorem entries, all named `ObeliskV6.Bridges.*`. Many are small helper steps. It breaks off partway through the last statement. It has no prose about the method. All claims are labelled `ai`.

## What it says the algorithm is

It does not state the algorithm. It gives no steps, loop, questions, start condition or finishing rule. It only shows what was stated in Lean about objects near it.

- **Cone and cells.** Being in the Obelisk cone, being a cell, and being at point A are each restated as conditions on a "spin-factor remainder" (009, 010, 011). The chart from (r,d) is forced up to one positive constant, given linearity and three other conditions (012). Dropping one of those conditions breaks the forcing (013, 014).
- **Real versus conjugate ports.** Real ports are never in the interior (015). Conjugate pairs have nonnegative norm (016).
- **Four states (is, is-not, both, neither).** No commutative merge respects both dualities (019). Merge and fusion differ (020). One crossing rule loses information (021).
- **Memory as going round a loop.** A star of ports returns everything (001). A triangle has period four (002). Two involutions that share one port give unbounded memory off that port (003). Commuting ones give none (004).
- **Response.** Under a symmetric one-bit law with stated bounds, the only likely response is the harmonic one (025, 026). It is an evolutionarily stable strategy (028).
- **Force and sign.** The sign of the response is fixed only by assuming positive energy from the literature (023, 040).

## What it adds, changes or corrects

It adds statements. It records no correction, withdrawal or version change. So I cannot say what v6 changed from earlier versions, or what v7 changed from v6.

## What is proved and what runs

- Every entry lists only `propext`, `Classical.choice`, `Quot.sound`, or no axioms. I saw no `sorry`.
- Some results are conditional. Their binders take a literature fact as a hypothesis (023, 033, 034, 035, 040). One also takes an external conjecture (032).
- The header says the whole file totals 12204 theorems, 77 with a cited hypothesis, 4 with a conjecture and 5 with a numerical certificate (044, outside this pack).
- The header says `lake build` fails if a statement or axiom list changes (043). I did not run any build. Nothing here shows the algorithm running as a program.

## Cautions (my reading, not the text's)

- Some names promise more than the statement says. `lightlike_empty` is a tautology (036). `chsh_game_quantum` is only two arithmetic identities (037). `toric_category` mostly hands back its own assumption (034). Other parts of the same module may carry the real content. These three are examples, not a full audit.
- "Proved" here means the Lean statement follows from its definitions. The definitions are only named ("Definitions locked"), not shown. So whether a statement means what its name suggests could not be checked.

## Contradictions

I found none inside this part.

## Not read or not settled

- I read all 8811 lines of the pack.
- I did not read WALL.md outside the pack, apart from its first 30 lines, or any Lean source.
- Pointers to files not here: `scripts/wall.py`, `core/Guardrails/`, `core/Obelisk/Primitives.lean`, `OPEN.md`, `archive/PROVED-archive.md` (the last two are named in the header).
