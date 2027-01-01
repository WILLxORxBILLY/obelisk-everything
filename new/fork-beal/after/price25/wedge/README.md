# A second proof for the last gate on two triples

[Lean source](Wedge.lean) · [Dependency reports](Wedge.log) · [Main proof](../PAIR.md)

Run `bash replay.sh` with Lean 4.36.0 on PATH. The script rebuilds [Protected](../../../Protected.lean) and [Defect](../../bank24/Defect.lean) in a temporary directory. The eleven dependency reports use only `propext` and `Quot.sound`.

This independent proof starts at the final full-rank case of the two-triple argument. On either axis the three earlier gates $G_1,G_2,G_3$ have free operands and their XOR is the class sum Q up to free terms. Gate operands vanish at the common origin, by subtracting their constants with free corrections. The fourth gate multiplies two free wires corrected by masks a and b of the earlier gates, identical on both axes. Its output lies in their span modulo free wires, with masks c and d on the two axes. The masks must differ by 111 to separate the sums. The theorem `finish` excludes precisely this case.

## Weighted parity

Use Report 24's product multiset on the eight local entries $(0,0,0,5,13,12,14,10)$ for each site. It suffices to work on this restricted domain, retaining all restrictions of free wires. Let T sum integer-valued functions there and write $s(f)=T((-1)^f)$. Free signs score multiples of 64. Each free translate of Q scores 8 modulo 16, since each of its three factors scores twice an odd integer. These statements also hold for arbitrary sign corrections by the constant one.

* `rawFactor` inserts n free indicator factors at cost at most n powers of two. Every product of at most five free bits has even total. Expanding the sign of the three-gate XOR shows $T(G_1 G_2 G_3)$ is odd. See `low` and `high`.
* Multiply the fourth-gate equation by $G_k$ and sum modulo two. For each complementary pair i,j, only the two terms with all three gates survive, so $a_i b_j+a_j b_i=0$. The theorem `wedge` therefore forces a or b zero, or a=b.

## A slice through the shared origin

For any free wire l vanishing at the origin, consider only $l=0$. The premise `Match` asks for a free z for which $s(Q+z)$ and $s(Q+z+l)$ agree modulo 32, both 8 modulo 16. Here Q may include any fixed free correction.

To see this premise in the actual domain, first take zero l, covered by `matchZero`. Otherwise choose a site where l varies on the six distinct test cells. On the five nonzero cells l has even weight and is neither empty nor full. Every even pattern there can be prescribed by a member of V. Indeed V is all cell functions vanishing at zero with even total weight and even weight on these five cells, by the measured dimension thirteen. Choose a local free shift z supported there on two positions, one inside the support of l and one outside. For a local odd-weight function f the local score divided by two is $4-\mathrm{wt}(f)$, with weight counting multiplicities. The four such numbers for f and its translates by l,z,l+z sum to 2 modulo 4. This follows by inclusion-exclusion of weights, as the overlap of l and z is odd. Each other site contributes an odd multiplier unchanged by z. Multiplying the four terms by those factors preserves their sum modulo 4, since each pair differing only by z has an even sum and the same odd multiplier. Restoring the factor eight gives the polar sum 16 modulo 32. The theorem `matchPolar` now supplies the required shift, either zero or z.

On the slice every free sign score is divisible by 32. The matching translate scores 8 modulo 16 there. One product cannot do this by the reverse sign expansion. Thus any mask of the three gates agreeing with a free term throughout the slice has weight at most one, since otherwise the remaining terms compute Q with at most one product. See `twice`, `sliceBase`, `conflicts` and `sliceSmall`.

When one operand has zero mask, take it as l. Both output masks have weight at most one. If a=b, take l to be the sum of the two free parts. On that slice the operands are equal, and their product equals the first operand. Hence c+a and d+a both have weight at most one. In either case the masks cannot differ by 111. This includes constant selectors without requiring an occupied opposite slice.

**Scope.** The Lean file uses an arbitrary additive integer T and the stated score and mask hypotheses in `Axis`. It proves weighted parity, the wedge constraints, the slice arithmetic and the final contradiction. The identification of T and V, the written polar calculation supplying `Match`, normalization, and the reduction from arbitrary programs to this final case are mathematical arguments. The [all-size proof](../PAIR.md) uses a different last-gate argument.
