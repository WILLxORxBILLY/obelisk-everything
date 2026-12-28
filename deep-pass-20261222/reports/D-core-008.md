# D-core-008

## What this pack is, and its dates

The pack is one file slice: `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, part 8 of 13, source lines 62690 to 71575. It is a list of Lean theorem names, their axioms and their statements. The speaker label on every claim is `ai`. The slice carries no date.

The task said the pack holds v6 and v7 documents. It holds only v6. Nothing here mentions v7.

## What it says the algorithm is and how it works

It does not say. There is no prose definition of Obelisk, no procedure, no loop, no start condition and no finishing test. There are only formal statements. Any reading of them as "the algorithm" would be mine, not the text's.

What the statements do touch:

- **Otherness.** A pairing on the two-bit group is true exactly when both elements are nonzero and different (001). That pairing alone recovers the neutral element (002) and addition (003). Asking for "no preferred" element forces one refinement, qCone, the signed eight-element case (004).
- **Distinctions.** The four group elements are named neither, is, is-not and both (007). For an arbitrary "distinction frame", the two lifts anticommute (005) and a harmonic relation holds for "neither" (006). A signed operation that fixes X and moves Z is classified (008). Fixing X only up to sign is shown to be too weak (009).
- **Cone.** A remainder matrix over the frame gives the interior, boundary and exterior tests (010). The field at a cone point is two opposite idempotents weighted 1-h+r and 1-h-r (011). Its norm is (1-h) squared minus r squared (012). On the lateral face only one channel is left and the norm is zero (013). The field vanishes at the apex (014). Swap is multiplication by the meridian direction (015). Cone, half-ball and cylinder have volumes in ratio 1:2:3 (016).
- **Why dimension three.** Under a formally real quadratic law whose determinant-one symmetries are non-trivial and commute, the dimension is 3 (017). A separate example shows formal reality is not forced by the other conditions (018).

## What it adds, changes or corrects

The wall records no change, correction or withdrawal. I saw no version history in it, so I cannot say which statement is latest.

Some theorems are negative results. They limit a naive reading, but the slice does not say they correct an earlier claim:

- Sign-blind fixing is not enough (009).
- A mirror alone is not a symmetry of the planar code (032).
- The "l1 planewise square" comes from no bilinear product (019).

Other listed results include a two-by-two Bethe maximum (027), no three anticommuting involutions in two-by-two (028), 14 boundary classes (029), forced toric labelling up to the e-m swap (030), even-Y path reach (031), Farey rigidity (033), a 24-element Ising braid group (034), a small Majorana witness (035) and a same-predictions test for diagram sums (036).

## What is proved, and on what conditions

The slice presents these as machine-checked statements. The axioms shown are the usual Lean ones (propext, Classical.choice, Quot.sound) or none. I saw no `sorry` or `native_decide`. I did not build or run anything, so "proved" is the document's claim.

Five theorems say they take a cited hypothesis:

- the count of fourteen boundaries (020, 021), and a second theorem that joins it with the defect witness;
- mirror-defect fusion (022);
- Bethe block-angle stability (023);
- the "only if" half of the Bethe equality (024).

One condition is not flagged that way. The "nothing stays hidden over time" result for general n assumes the two sheets' spectra are disjoint (025). This slice proves that for n = 2 (026).

## What runs

Nothing in the slice is a program or a run record. Many statements are finite checks over small tables. Some define protocols and state what they predict (035, 036). That is not the same as running software.

## Contradictions

I found none. The fourteen appears twice in different roles: as a count of class representatives (029) and as a count of boundaries under a cited hypothesis (020). These are consistent.

## What I did not read, or could not settle

- I read all 8887 lines of the pack.
- The first block starts mid-theorem and the last line opens a code block that the next part closes.
- I did not open the Lean source files or other parts of WALL.md. Many terms (qCone, DistinctionFrame, chiB, NoPreferred) are defined elsewhere, so my plain-English glosses of them are limited to what the statements show.
- Claim 006 rests on the theorem's name for the word "harmonic".
- Lines 62690 to 63200 and the long technical middle (gluing, counting, linear-algebra helper lemmas) got reading, but few claims.
