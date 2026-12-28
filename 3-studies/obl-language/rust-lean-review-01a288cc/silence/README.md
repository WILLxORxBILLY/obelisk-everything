# One more bit for composing exchange programs

The [grouping study](../../forcing/grouping/README.md) asks whether matching individual replies to a probe suffices to transfer joint silence. The [subsequent study](../../forcing/transfer/README.md) answers this for the program commutator. This note adds an exact cost for keeping enough information to compose the programs. The block is a reversible transformation and its surroundings are allowed to multiply it from either side. The experiment sees only whether the resulting commutator is the identity. This is a different question from reading the sign of one live word in the [signed language](../native/ob).

## Historical result

Choose distinct ports i,o,e. Let F exchange around i,o and G around i,e. These share an anchor. They are not the complementary pair of swaps in the screenshot. Write T = GF and compose from right to left. For a probe P, the reply K(X,P) = XPX⁻¹P⁻¹ is silent exactly when X and P commute.

| Blocks | Individual replies against F | Reply of the product against F |
|---|---|---|
| G, identity, G | T², identity, T² | identity |
| G, F, G | T², identity, T² | T⁴ |

The second whole is audible by [Anchors.triple](../../forcing/transfer/Anchors.lean#L66). The middle actions give equal replies but act differently on their surroundings. This directly rules out automatic transfer for every intrinsic observation. The question of why a particular observation should be selected remains.

[Commutator.central_iff](../../forcing/transfer/Commutator.lean#L159) gives a precise positive condition when a single reference can realize all commutator replies. Every reply must commute with every program. The [two-register construction](../../forcing/transfer/Conjugate.lean) satisfies that condition while still yielding nonidentity replies. The general three-block threshold and the stronger inverse-pair test under the commutator hypotheses concern different assumptions.

## Result for the exchange axiom

Use the same F and G. The [historical normal form](../../forcing/transfer/Dihedral.lean#L49) is Tⁿ or TⁿF for an integer n. At F either form replies T²ⁿ. These replies determine n because the powers are distinct. At G the two forms reply T²ⁿ and T²⁽ⁿ⁻¹⁾ respectively. The additional bit is therefore the observable test

    b(X) = [K(X,F) differs from K(X,G)]

[Readings](Repair.lean#L16) verifies those identities. [Exact record](Repair.lean#L34) proves that the first reply together with the bit determines the transformation. [Necessity](Repair.lean#L51) supplies a distinguishing context for every n. Surround the block on the left by G T⁻ⁿ and on the right by G. The two candidate blocks reduce to the identity and GFG. The two outcomes have opposite silence status against F.

Thus exactly one extra bit is necessary and sufficient given the full reply. The full reply ranges over infinitely many values. The bit records whether a block reverses the direction of the displacement that follows it in the written product. The multiplication laws in [Dihedral](../../forcing/transfer/Dihedral.lean#L26) give

    (n,b) · (m,c) = (n + (−1)^b m, b XOR c).

This repair retains orientation. It does not turn the original raw commutator into an additive observation or imply a physical probability rule.

## General rule for a compiler

For a group of permitted programs, fix probe p. The centralizer C(p) consists of programs commuting with p. [Immediate equality](Context.lean#L32) of replies for x and y means x⁻¹y belongs to C(p). [Two-sided equivalence](Context.lean#L14) for a final silence test means that every conjugate of yx⁻¹ belongs to C(p). This is membership in its normal core N, the intersection of all its conjugate subgroups. Necessity uses the right block x⁻¹l⁻¹ after choosing left block l. Sufficiency uses closure of the centralizer under multiplication and inversion. The two-sided context equivalence can therefore be composed safely.

For a finite group M the current answer has [M:C(p)] possibilities, while safe replacement needs [M:N] classes. Each immediate reply splits into [C(p):N] classes. The exact supplementary cost in fixed-length binary storage given the reply is the ceiling of log₂ of this last index. This assumes arbitrary group contexts, including inverses, and silence as the final test. A restricted menu or a different detector can have another cost.

## New one-cell experiment

[Source program](witness.ob) · [exhaustive checks](experiment.py) · [results](experiment.log) · [sample generated table](table.json).

Here the comparable generators are F = left multiplication by X and G = dual. They realize a finite analogue with T of order eight. They are not a nondegenerate model of the full port axiom. The two whole commutators are identity and multiplication by −I. The sign at input I exposes that difference. The checks also compare full permutations on all 16 signed words.

| One-cell transformation group | Size | Probes covering every reply | Replies at such a probe | Classes needed for all surrounding programs |
|---|---:|---:|---:|---:|
| Fixed left and right products | 64 | 60 | 2 | 2 |
| Generated by F and G | 16 | 8 | 4 | 8 |
| All fixed products and dual | 128 | 48 | 8 | 16 |

F covers the first two groups. In the full group F does not cover, so the last row uses the actual 48 covering probes. The script tested all 48 × 128² products. In table.json each program is encoded as twice its reply index plus a bit selecting one of two classes. Matrix entry [x][y] represents applying y then x. The bit numbering there is local to a reply. The simple comparison with G is proved for the historical two-generator group and checked for its finite analogue. No assertion that this same bit formula works for every probe in the full group is needed.

Run `bash check.sh` for the new proofs with the local v6 libraries and the compiled dependencies from [the earlier comparison](../compare-dec12/check.sh). Run `python3 -B experiment.py` for the fresh one-cell study. The five [printed dependencies](proof.log) contain no sorryAx. The finite tests are separate from the Lean results.
