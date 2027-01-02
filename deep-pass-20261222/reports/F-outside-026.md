# F-outside-026

## What this pack is

One file, part 1 of 4: `obelisk-v7/WALL.md`, from the research snapshot foldered 20261220. The pack itself is undated. It was written by a script. It is a list of Lean theorem statements with their axioms. All speakers are `ai`.

The file says each statement is Lean's own output, and theorems resting on outside assumptions are tagged (001, 002). Its totals are 16068 theorems, with 77 using a cited hypothesis, 4 an external conjecture and 5 an external numerical certificate (003). No tag appears on any entry in this pack. The header is the only place those words occur. One area does use definitions from a `Cited` namespace (038). Nothing was built or rechecked here. So every "status" below means "listed as proved by the file".

## What it says about the algorithm

Nothing. There is no procedure, loop, question list, start condition or stopping rule. No entry says how the algorithm was used to find a result. No entry names an open problem as solved. No paper is cited by name in this part.

What it does say about structure:
- v7 keeps primitives apart from "Readings". Each Reading adds one law, measure or chart and says so (005).
- v1 and v3 Lean is a separate archive, outside the totals (004, 048).
- There is an "emergent cone" part with joins to the sandwich side (049). Planned work is in `OPEN.md`, not here (047).

## Items

Problem names below are my plain descriptions. The file gives only module names. For every item: status is "listed", there is no later correction in this pack, and algorithm use is not stated.

**Reversible circuits with borrowed bits.** Step words of length 345, 414 and 1610 perform the target exchanges and restore the borrowed registers (006, 008, 009). One target is proved impossible with the nine three-register moves, by parity (007).

**Smallest memory.** For a "closure" question on words, eight classes are necessary and sufficient. Adaptive questioning needs depth 4 (010–012). A record that cannot recover a target never can after processing (015).

**Frames and colouring.** A frame graph built from a 1084-row seed has no 3-colouring (013). My inference: this looks like a quantum contextuality or graph-colouring result. The file does not say so.

**Rigidity.** A commutative, associative operation with a unit that respects all the "turns" of a binary pairing must be addition (014). A persistent register that allows a relabelling of writes forces equal double writes (016).

**The One law and otherness.** The One Axiom is equivalent to the One Law, and the pair exchange is symmetric and self-undoing (017–019). Under the OneOther law, x has exactly one other and it is never x (020, 021). Two seeds alone generate nothing new. A third point yields three further distinct points (033, 034). A consistent choice between two is order-independent (026).

**Hardness reductions.** Three-literal satisfiability is encoded as other-tests (022), as an "inevitable switch" (023), and as whether a cone point is forced inside (024). Placing endpoint records is equivalent to a 3-colouring condition (025). These are encodings. None claims to solve satisfiability.

**The cone.** A choice order maps onto a cone meridian (027). A step on setpoint pairs settles within two applications (028, 029).

**Combinatorics.** A lemma on odd cyclic words (030). A dichotomy for graphs with a witness law, with the 17-point Paley graph showing that three witnesses can block return (031, 032).

**Codes.** 45 odd and 22 even codes, nine orbits, with two orbits named gtvw and enriques and titled "supersymmetric" (035–037). My inference: this relates to conformal field theory work on K3. No paper is named.

**Quaternion bridges.** An eleven-row test panel where every row is needed (039). Of two candidate product laws, only the quaternion one keeps the three-cycle symmetry (040, 041). Minimum joint state is 16 or 32 depending on the twist (042, 043). Five test words are not enough (044). Two bits suffice for one record (045). Tests readable by a visible-only rule must all pass, forcing a regular structure (046).

## Changes, corrections, contradictions

This part contains no retraction or correction. I saw no contradiction. The 16-or-32 bound (043) and the two-bit record (045) measure different things, so they do not conflict.

## Limits

- I read all 8560 lines of the pack. It stops in the middle of a theorem in `TwoBoundaryReadings`. That module continues outside this pack.
- Line numbers jump between modules (repeats removed, or other parts). I did not open the skipped parts of the source.
- I did not open `OPEN.md`, the archive list, or any Lean source. So I cannot say what the definitions behind names like `Test`, `Machine` or `Law` contain. Plain-English readings of those theorems are limited to the statement text.
