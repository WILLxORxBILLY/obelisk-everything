# The Elliptic Persistence Theorem

**The minimum is 58, attained by exactly six symplectic orbits. Restrict the minimum Walsh coefficient to −14 and the exact minimum rises to 59.** The second statement comes from a separate inequality and a realized example.

[Interactive 3D atlas](Bands.html) · [Final Lean statements](Consequences.lean) · [−18](NineComplete.lean) · [−14](TenComplete.lean) · [59 witness](Sharp59.lean) · [Axiom report](Audit.log) · [Independent arithmetic](verify_data.log) · [Obelisk](observe.log) · [Hashes](SHA256SUMS)

![Six representatives on the six-bit grid](Six.png)

## Scope and equality

Take a symmetric zero-diagonal binary comparison table of rank six with 36 distinct nonzero profiles. Work in its symplectic profile space. In a symplectic basis encode a vector as the integer x = u + 8v, with u and v three-bit vectors. Let Q₀(x) = u·v modulo two. Write B for its polarization, χᵢ(x) = (−1)^B(i,x), and Wf(i) = ∑ₓ f(x)χᵢ(x). Each sign g(x) = (−1)^Q₀(x) χₑ(x) has total +8 or −8. Its nonzero positive set is hyperbolic of size 35 or elliptic of size 27, respectively.

Let S be the 36 profiles. Assume its symmetric difference from every hyperbolic locus exceeds 27. Require Δ ≥ 1, where Δ is the minimum number of points missing from an elliptic locus. Count an unordered triple {x,y,x+y} in S once when B(x,y) = 1. Set h to +1 on S ∪ {0} and −1 elsewhere. The origin here is bookkeeping. Put X = Wh. These definitions give the exact predicates in [PersistenceRows.lean](../PersistenceRows.lean).

The main table theorem is `QB.Table.ellipticPersistence`. Equality gives a unique index i for which an additive pairing-preserving equivalence carries h to the indicated representative. The equivalence itself may vary. `QB.Space.Persistence.minimum58` proves the minimum over actual finite tables. `sixOrbits` gives a realization for every index. To reconstruct S from the mask, take all set bit positions from 1 to 63. All six have closest hyperbolic distance 29.

| Index | Orbit | Mask including 0 | Δ | Minimum X | Two-step walks | Labelled sets |
|---:|:---:|---:|---:|---:|---:|---:|
| 0 | A | 18379189241478420755 | 1 | −30 | 3,680 | 30,240 |
| 1 | B | 18379189241478424083 | 4 | −30 | 3,552 | 181,440 |
| 2 | C | 18379189241478424851 | 2 | −30 | 3,616 | 181,440 |
| 3 | D | 18374961580614063747 | 2 | −22 | 3,592 | 725,760 |
| 4 | E | 18360324868937065999 | 1 | −18 | 3,640 | 362,880 |
| 5 | F | 18373835461677524239 | 1 | −18 | 3,608 | 362,880 |

The two-step counts distinguish the six representatives in Lean. The 1,844,640 labelled subsets in the last column come from the earlier [orbit computation](../orbits.log). That total concerns one fixed coordinate space. The kernel theorem classifies up to symplectic equivalence and makes no enumeration claim about labelled copies.

## The two-band reduction theorem

[Complete58.lean](../Complete58.lean) proves the arbitrary-space classification equivalent to the conjunction of `SearchBand (-18)` and `SearchBand (-14)`. The preceding window argument forces every damaged candidate scoring at most 58 to have minimum X among −30, −22, −18, −14. The first two bands already had proofs. This study supplies the remaining two arguments and applies the existing equivalence directly. The new arguments use neither an assumed exhaustive list of terminal cases nor the previous computational classification as a premise.

## The parallel pairs theorem

The −18 argument works whenever the coefficient occurs, even without assuming it is minimal. Pin a frequency p with X(p) = −18. Split the space into inner and outer halves by B(p,x) = 0 and 1. Each half has sixteen pairs {x,x+p}. In four-bit quotient coordinates let n count omitted outer points per pair and m be the signed difference of inner selection indicators. The origin counts as selected. Then ∑ n = 9.

In [Middle9.lean](Middle9.lean), the odd-coefficient inequality yields

    |W₄ n(y) − 4m(y)| ≤ 1 + 2h(p)     for y ≠ 0.

Hence h(p) = 1 and m(0) = 0. Switching by χₚ complements the outer half. The exact score identity of [Change9.lean](Change9.lean) gives the budget

    2 T(h χₚ) + ∑ᵧ m(y) W₄n(y) ≤ 18.

Every summand on the left after the score term is nonnegative. The nonnegative overlap gaps for the other sixteen loci give further triangle inequalities in [Triangle9.lean](Triangle9.lean).

[Max9](Max9.lean) proves that a counterexample has a lexicographically maximal representative under the allowed transformations fixing p. [Cover9](Cover9.lean) covers the outer count records. [Pairs9](Pairs9.lean) covers the inner signs over them. The ten branch files certify the remaining binary choices, and [All9](All9.lean) joins them by proving the quantified coverage statement over the complete pair list. Each pruning step has a local proof. Each successful leaf gives a transvection word carrying the assignment to a representative.

| Step | Count |
|---|---:|
| Outer records | 120 |
| Joint records | 384 |
| Terminal decisions | 49,142 |
| Inner overlap violations | 22,081 |
| Full overlap violations | 7,168 |
| Too few or too many inner points | 11,632 + 684 |
| Triple budget violations | 7,457 |
| Complete assignments | 120 |

All 120 complete assignments lie over joint record zero. Twelve have score 56 and contain an entire elliptic locus. Removing them by the damage hypothesis leaves 36 assignments of E and 72 of F. These are branch counts. Symplectic orbit sizes require a separate calculation.

For every qualifying p, inner pairs are constant and outer pairs are never empty. The proof transports the pair identities from the two possible damaged representatives to every input. The masses then force the inner half to have seven full and nine empty pairs, and the outer half seven full pairs and nine singletons.

![Paired profiles in two three-dimensional charts](Parallel.png)

## The quadratic parity theorem

The −14 proof eliminates **all** damaged sets scoring at most 58 with X ≥ −14. It needs no canonical pin. Choose a nearest elliptic sign g. Let R indicate its missing points, P the additions, b = ∑ R, and a = b+9 = ∑ P. Write x = WP, y = WR, Y = W(hg), and t = g(i). At each frequency i,

    X = −8t + 2(x−y),                Y = 64·[i=0] − 2(x+y).

For i ≠ 0 the nearest-locus condition gives Y ≤ 46−4b when t = 1. Outside radius 27 gives Y ≤ 6 when t = −1. The nearest-locus average and damage give 1 ≤ b ≤ 11.

The key extra information is the next binary digit of each transform. Define

    A(i) = (−1)^⌊(X(i)−2)/8⌋,        D(i) = (−1)^⌊(6−Y(i))/8⌋.

[Sign.lean](Sign.lean) proves that for each u the derivative A(i+u)A(i) is a signed character. The proof counts the missing points in the half where χᵤ = −1 and accounts for the carry in division by eight. The identity for X+Y makes D equal to A times a signed character. Floors apply to negative arguments as well.

[Phase.lean](Phase.lean) proves that any two nonzero Walsh coefficients of a sign with these derivatives have equal absolute value. Their difference in frequency translates the whole spectrum up to signs. Energy 4,096 on 64 frequencies leaves magnitudes 8, 16, 32 or 64. Consequently the two signs share one nonzero magnitude, and their zeros obey a translation constraint. This is information lost by treating coefficient rows as unrelated observations.

More precisely let K = [X ≡ 2 mod 8] and J = [y ≡ b mod 4]. Both 2K−1 and 2J−1 are characters. Let α, δ, u, v be the sums of A, D, (2K−1)A and (2K−1)D respectively. If δ ≠ 0, each of α,u,v belongs to {0,δ,−δ}. If in addition v ≠ 0 and α = 0 then u = 0. [Pattern.lean](Pattern.lean) proves these implications for the actual transforms before any arithmetic case split.

## The sixteen-point support theorem

Take L = {i | g(i) = D(i)}. Its signed indicator 2·1_L−1 is another quadratic sign. Thus |L| is one of 0, 16, 24, 28, 32, 36, 40, 48, 64. At size 16 its signed indicator has sum −32. The transform of 1_L is supported at exactly four frequencies with nonzero values ±16, including +16 at zero. The equality case forces every active character to be constant on L. In particular L is closed under ternary sums and is an affine four-flat. See [Flat.lean](Flat.lean) and [Affine.lean](Affine.lean).

Write w = ∑ᵢ∈L x(i) and r = ∑ᵢ∈L y(i). By self-adjointness each is a multiple of 16 in [−48,48]. Their sum is at most 48 since P and R are disjoint and omit zero. When 4 divides b, the origin is outside L, so the four nonzero amplitudes sum to zero. At most one positive amplitude remains away from zero, yielding w+r ≤ 16. This is the discrete obstruction that the continuous price calculation missed.

![Exact support and its transform at the 59 witness](Support.png)

## The integer exclusion theorem

The [price checker](Fee.lean) operates on the local row (z,t,p,r,x,y), with z indicating the origin and p,r the current entries of P,R. The identity inherited from the rank-six calculation is

    384 T = 192 a(12−b) + ∑ᵢ (192 p y + x³ + 3 x y²).

Each price is an integer linear combination of established moment identities, nonnegative convolution counts, character restrictions and the seven new sums α,δ,u,v,|L|,w,r. For each admissible row its charge is bounded above by 100,000 times the corresponding summand. [Debits.lean](Debits.lean) adds the inequalities and proves that any price with positive margin contradicts T ≤ 58. The witnesses were found with floating-point linear programming. Only exact integer inequalities enter Lean.

The files [B1](B1.lean) through [B11](B11.lean) check the price rows and prove the price list covers every possible aggregate pattern. The checker can discard unused coordinates when their coefficients are zero. The independent [integer verifier](verify_data.py) additionally checks the stored price vectors against the literals in Lean. Grouped cases can contain many configurations or none.

| b | Prices | Integer row tests | Grouped patterns | Smallest strict margin |
|---:|---:|---:|---:|---:|
| 1 | 6 | 366 | 5,192 | 798,151 |
| 2 | 17 | 1,649 | 5,192 | 796,601 |
| 3 | 2 | 274 | 5,192 | 798,260 |
| 4 | 10 | 1,810 | 4,598 | 157,956 |
| 5 | 1 | 227 | 5,192 | 795,580 |
| 6 | 11 | 3,003 | 5,192 | 793,136 |
| 7 | 1 | 317 | 5,192 | 791,535 |
| 8 | 9 | 3,249 | 4,598 | 793,743 |
| 9 | 1 | 403 | 5,192 | 798,378 |
| 10 | 6 | 2,670 | 5,192 | 794,640 |
| 11 | 1 | 485 | 5,192 | 796,466 |

The 65 prices cover 55,924 grouped patterns and 14,453 local row tests. Divide the last column by 38,400,000 to interpret the margin above 58 in units of triples. Integrality finishes the exclusion. A smaller collection of prices might also work. No minimum claim is made for the number of prices.

## The sharp −14 theorem

[TenComplete.lean](TenComplete.lean) proves `QB.Space.fourteenGap` and `QB.Space.TenBand.band10`. The proof of the latter is by contradiction because no admissible input can reach its score ceiling. [Sharp59.lean](Sharp59.lean) supplies the reverse inequality for the narrower class with minimum exactly −14.

| Quantity | Witness |
|---|---|
| Mask including zero | 13748638850510464269 |
| Nonzero profiles | 36 |
| Minimum X | −14 at 1, 2, 16, 23, 45, 51 |
| Nearest elliptic centre | 36 |
| Missing points at that centre | 1 and 62 |
| Δ | 2 |
| T | 59 |
| L | 0, 1, 2, 3, 16, 17, 18, 19, 36, 37, 38, 39, 52, 53, 54, 55 |
| Nonzero W(1_L) | +16 at 0, 1, 36, 37 |
| w, r | 32, 16 |

The C++ search supplied a candidate. The proof checks the sign table and constructs the finite comparison table directly. It does not require exhaustiveness of the score-59 search.

## Verification

Run `sh verify` from this folder with the unchanged parent cache. The standalone checker uses Lean 4.36.0, one module at a time, one thread, warnings as errors, and only local object outputs. The final [axiom listing](Audit.log) covers 1,632 study theorems and the Obelisk recovery theorem. Of these, 11 require no axioms and 1,622 use only a subset of propext, Classical.choice and Quot.sound. Both coverage theorems, the global minimum, the table classification and the sharp 59 minimum use only those three standard axioms. The [summary](axioms.log) is checked by [audit.py](audit.py). The [independent regeneration log](generation.log) records byte comparisons against the generated files. Use `python3 -B replay_generators.py` for a read-only comparison of the generators against the stored outputs. Python, SciPy, C++ and the native Obelisk binaries are outside the logical trust base. The [module order](modules), [integer checks](verify_data.log), [native comparison and recovery receipts](observe.log), [UI checks](ui.log), [parent checks](frozen.log) and [SHA-256 manifest](SHA256SUMS) remain in this folder.

The atlas packs the two three-bit halves of each vector into three displayed coordinates uⱼ + 2vⱼ. All incidence tests use binary arithmetic. The paired view separates the two partner values vertically and uses the other four bits for the horizontal grid. The two search views use numerical axes given on the plots. All views rotate locally and export vector graphics.

## What the record forced

Under the stated rank, cardinality, radius and damage conditions, 58 is attained and equality is equivalent to membership in exactly one of A through F. In the −18 band the only damaged equality orbits are E and F. With all coefficients at least −14 the score is at least 59, and the explicit table above attains it.

## What it did NOT force

The exact collision is E versus F. Both have score 58, Δ = 1, minimum X = −18, the same inner and outer pair counts and the same closest hyperbolic distance. Their two-step walk totals are 3,640 and 3,608. Thus these two inputs have different orbit targets. The choice of a basis, a centre in a tie, and the drawing coordinates is supplied. The theorem does not assert a canonical basis or a unique closest elliptic locus. The score-59 witness establishes sharpness without a classification of every score-59 orbit.

## Exact minimum repair

[Consequences.lean](Consequences.lean) applies `Obelisk.recovery_iff_constant_on_fibres` directly. A constant record on E and F needs at least two auxiliary symbols to separate the two distinct targets. Asking whether a second minimizing frequency exists attains this bound. The input pair counts are identical for both targets, so adding them to the coarse record leaves the same collision. [observe.py](observe.py) checks the paired records with both native implementations, giving one bit before the additional observation and zero afterwards. For all six representatives the older [repair theorem](../Repair58.lean) covers the joint defect and minimum record.

## Next foundational reduction

Determine the equality cases at 59 in the −14 band. A direct starting point is to retain only patterns for which every integer price margin is at most 38,400,000, the cost of one additional triple. This is a necessary test. Actual realization still requires one simultaneous sign table and all its incidence constraints.
