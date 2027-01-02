# Forcing a shared subspace with rank slack

[Orbit atlas](Map.html) · [Lean intersection theorem](Probe.lean) · [Independent enumeration](verify.log) · [Selected arithmetic](Arithmetic.lean) · [Replay](replay.sh)

**111,072 additional raw five-spaces excluded.** Of those, 1,152 pass every rank test with a full unit of slack. All 38 normalized rank-five prefixes are covered on each excluded space with all choices of ordered basis. The argument inherits the [conditional first and second moment expansion](../../joint83/five/RESULT.md), the [normalized ledger](../../joint48/ledger48.json) and the [common coefficient reduction and gate test](../allblocks/REPORT.md). These premises permit sharing and cancellation. All 48 IDs remain open globally, including the ten rank-six IDs outside this test.

| Family | Forced closure | Shared first two gates at equality | Gap five | Cumulative excluded | Open |
|---|---:|---:|---:|---:|---:|
| Five coordinates | 1,920 | 0 | 192 | 37,696 | 163,680 |
| Four coordinates plus an XOR of two others | 95,904 | 12,096 | 960 | 6,539,520 | 7,053,360 |

Indices in the atlas start at zero within each family. In the study arrays a negative index i encodes coordinate orbit −1−i. The others are sparse orbit indices. Totals are counts of spaces, with the first three columns disjoint from the previous report.

## 1. The intersection that cannot be avoided

For each 32-bit direction y use the previous map A_y from D, the cubic masks killing the first moments, into the dual of K, the affine inputs with constant conditional first column. It sends f to the functional x ↦ E[f x y]. Call (F,U) feasible when every A_y sends F into U and dim F − dim U ≥ 4. The bank annihilator of a circuit would supply such a pair.

Find (E,V) sent into one another in this same sense with maximum gap h. In the saved cases optimality is certified by one t by t block matrix of rank t(dim D − h) and explicit E,V on all 32 basis directions. Each projection uses one common lift.

**Every feasible pair restricts to a feasible pair inside the optimizer.**

    dim(F ∩ E) − dim(U ∩ V) ≥ 4.

Indeed the gap of the intersection plus the gap of the sum equals the two starting gaps by the dimension formula. The sum is another compatible pair, so its gap cannot exceed h. This does not require uniqueness, equality in the circuit bound, or that the whole optimizer belongs to the circuit. [Lean](Probe.lean) checks this statement.

At gap four, a second proof gives forced words directly. Start with U₀ zero. Take every component of the preimage of U₀^t under a tight block and span them. Apply every A_y to these words, span the images, and repeat. Since the preimage of the circuit's true image space to the t-th power equals F^t, each step stays inside the actual bank pair. [Closure check](check.py) repeats this computation and verifies the terminal domain used on every newly rejected equality orbit. The circuit need not use any of the block directions as physical gates.

## 2. Eliminate an entire unit of slack

In sparse orbit 26629 the generators are 0, 3, 16, 27 and 10 XOR 22. The domain and target have dimensions 11 and 18. The optimal pair has dimensions 10 and 5. Its three-copy witness has rank 18, below the circuit ceiling of 21. The preceding rank inequality alone accepts this space at every size.

Enumerate only subspaces B of V. For each take the simultaneous preimage P inside E of B under all 32 directions. Write b = dim B. By optimality dim P ≤ b+5. The intersection lemma requires that for some B the actual annihilator contains a (b+4)-space inside P. If P is large enough, this leaves just P itself or its hyperplanes. For any larger actual intersection taking a subspace is safe because all forced word conditions are necessary on subsets.

This replaces the ambient search by **374 small image subspaces** and 1,029 candidates for this orbit. The other three have four-dimensional V and 67 image subspaces apiece. The method applies to arbitrary projections once their moment maps are given. It does not enumerate the Grassmannian of raw projections.

## 3. Why even the last candidates fail

For a proposed forced subspace Z, a weight-four word forces a,b,p constant on its four cells. Otherwise the selected cells would be a pair of distinct operand labels with XOR zero. Connected unions C inherit constancy. The restricted bank becomes just the span of one and the six operands. It contains the six raw affine columns and all conditional first readings restricted to C. If their joint rank exceeds seven there is a contradiction. At seven the operand span is fixed even when the words give fewer independent equations. A second way to fix it is saturation against the forced relations supported on C.

As in the previous report, if the quotient by constants has dimension v, all independent legal pairs whose product remains in the fixed space must together span at least 2v−6 directions. The stronger prefix test additionally requires both products to be perpendicular to all of Z, including relations crossing components. For any four independent raw forms x,y,z,w the only normalized possibilities across the ledger are

    u = xy,      v₂ = zw  or  (z + u)w.

Both products must also lie in every fixed restricted span. This uses the raw triangular inverse and the two missing product directions in the bank. An earlier identity on the 38 ledger entries is rechecked in the [prior independent check](../allblocks/extra_check.py). The final three candidates of orbit 26629 each allow 21 unordered first pairs. All 28,224 independent continuations per candidate fail, counting both second-gate choices. No assumption of disjoint operands or absent reuse is used.

| Orbit | Weight | Candidates | Dimension | Prefix | Pair span |
|---|---:|---:|---:|---:|---:|
| Coordinate 545 | 192 | 516 | 483 | 28 | 5 |
| Sparse 24061 | 384 | 517 | 484 | 28 | 5 |
| Sparse 25853 | 192 | 516 | 483 | 28 | 5 |
| Sparse 26629 | 384 | 1,029 | 1,009 | 16 | 4 |

The [second enumeration](verify.py) constructs output subspaces as sets, independently evaluates parity moments and ranks and uses the order shown in the table. Its label needsPair means the pair-span check completed the rejection. The original search uses a different order so the subtotals can differ. The larger equality census is executable. Only the four slack cases have this second full intersection enumeration.

## 4. Collision and minimum repair

On 26629 the 32 combinations of the five independent output directions in V are continuations of zero first records, allowing XOR combinations of responses over all input directions and domain words in E. The span is V, checked in audit.py. The zero record loses five bits of information. Five coordinate bits in this basis attain recovery and fewer cannot distinguish 32 labels. [Local replay](local.json) uses these basis indices as the supplied labels. This comparison price is not a gate lower bound. The gate contradiction comes from intersecting and imposing simultaneous products. A first-record-only comparison misses it.

## Remaining scope and verification

The initial probes on higher slack keep explicit subspaces in [escapes.json](escapes.json) that pass the earlier cluster test. These are provisional witnesses to a relaxation. Some fail the stronger test. In particular [two.json](two.json) contains failed trial subspaces with h greater than four, which alone never exclude their orbit. Only the exhaustively rejected slack rows in [batch.json](batch.json) and [hard.json](hard.json) count. At gap h bigger than five the excess preimage dimension is at most h−4. The next problem is to constrain the simultaneous choice of the two missing multipliers across those surviving alternatives, then vary the raw projection. A passing subspace does not exhibit a circuit.

Run bash replay.sh here. The full mode also regenerates the search and reruns Lean sequentially. Long stages ran individually. The seven compressed native JSON pairs replay selected matrix products or parity readings with expected hashes. Arithmetic.lean checks selected packed products including the 18-row rank witness and 4,644 distinct failing product masks per last candidate for orbit 26629. Index coverage, packing, the link from actual gates, and full orbit enumeration are written or executable arguments. There is no end-to-end Lean proof of the circuit lower bound. All writes were confined to this study. No Lake build was run.
