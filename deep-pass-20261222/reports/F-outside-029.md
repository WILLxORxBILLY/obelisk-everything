# Report: pack F-outside-029

## What this pack is
- One file: `4-outside-problems/.../obelisk-v7/WALL.md`, part 4 of 4. Source lines about L137440 to L144626 (pack lines 1 to 7190).
- No date. The archive-date is "n/a".
- It is a ledger of Lean theorem statements. Each entry has a name, an axioms list (almost always propext, Classical.choice, Quot.sound; a few say "none"), and the Lean text. Module headers add a "Definitions locked" list.
- It has no prose. No Billy-typed text. All speaker labels are `ai`.
- It starts in the middle of a theorem (claim 001), so parts 1 to 3 are not here.

## The task asked for outside problems and papers
I cannot give that. The pack names no outside problem, no paper, no author, no "proved" label, no later correction, and no account of how any algorithm was used. I will not invent them. The modules are named Width, SinkRankTwo, HC4Nine, C76GaugingSeparation, Signs, SymplecticPopulation, SpReduction (PauliReduction), SpMemory, SpIncidence, SpTransport and SpMultiplicity. I cannot say from this text which of them target an outside open problem. The headers only say these are "locked" definitions.

## What it says the algorithm is
It does not define the Obelisk algorithm, the cone, force logic, the 32 words or any procedure. There are no steps, loops or finish conditions.

What the Lean text does show is a repeated pattern. The reader may treat it as the pack's only "memory" content:
- A collision: two cases give the same read (claims 003, 004, 006, 007, 034).
- A repair: a decoder exists exactly when one extra record separates the cases (claims 005, 024, 038, 044).
- A cost: the minimum number of extra bits, usually dimension or dimension plus one (claims 038, 039, 043, 044).
- A delay or horizon: a count of steps after which the clock reading becomes visible (claims 002, 006, 007, 011, 012).
- A "no natural read" result (claim 042) and a "no section" result (claim 037).

The word Otherness occurs only as a Lean namespace for the scalar field, `Otherness.Return.F` (claim 026). It is not explained here.

## What it adds, changes or corrects
- Nothing is marked as a correction or retraction in this text.
- Every entry is a statement that carries an axioms list. Whether Lean accepted it is not shown. A statement here is not a proof.
- Some results are negative or exact: noEight (claim 020), noAssignment (035), noSection (037), exactlyTwo (033), exactlyOne (046). Others are exact counts: quadratic_width (016), edgeCollapse (029), fullBits (039).
- The latest-statement question cannot be settled. The file has no dates.

## Contradictions
None found. The Fork, Lower and Small models are three sizes of the same collision pattern. Fork shows a repair. Lower has delay 7 (claim 006). Small has delay 5 (claim 007). These are different models, not a conflict.

## Not read or not settled
- I read all 7190 lines in order. I did not check the Lean statements for truth.
- Quote line numbers are the nearest preceding `[L..]` marker. Many lines have none, so line numbers are approximate. Claim 001 uses an estimated line.
- I did not check any link between these modules and outside open problems. Parts 1 to 3 of WALL.md may hold the prose that explains them.
