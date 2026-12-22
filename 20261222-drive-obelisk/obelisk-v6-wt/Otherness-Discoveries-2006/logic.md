# From a table of answers to the law that combines them

The earlier edition derived a separating binary space **under XOR closure** (Obeliskal-Theory/notes/proofs.md, line 147). The new results let us test closure on the names actually present, identify which losses make two names indistinguishable, and test whether signed replies can be aggregated. The tests are additional hypotheses.

## The edge parity theorem

Let D be a finite symmetric bit table with zero diagonal. Assume any two distinct rows disagree on exactly half the probes. Put $h_a(t)=(-1)^{D(a,t)}$ and $T_{abc}=\sum_t h_a(t)h_b(t)h_c(t)$. Then the following are equivalent.

* For every edge D(a,b) = 1 and every c, including a or b, $T_{abc}\ge 0$.
* For every a,b exactly one original row is their pointwise XOR.

This supplies a unique silent row on any nonempty passing table. Each edge then belongs to the smallest closed internally separating subsystem containing it, the four distinct profiles 0, a, b, a+b. The added test is a measurable equivalent of closure within this class. The earlier completion could adjoin missing profiles.

**Why edges suffice.** Half-distance gives orthogonal sign rows and columns. For row sums $s_a$, repeated triples give $s_a \ge 0$. At an edge, $\sum_c s_c T_{abc} = 0$, so $s_a s_b = 0$. Since $\sum_c s_c h_c(t)=n$ at every t, choosing t with $s_t>0$ makes this sum attain $\sum_c s_c$. Thus every positive-weight row is silent. Evaluating the expansion $h_a h_b=\sum_c(T_{abc}/n)h_c$ at silence shows the weights sum to one. On an edge this is a convex combination equal to a sign everywhere. Every positively weighted row must be the product. Any remaining negative triple must consist of three distinct active rows with no edges. It has $(n-T_{abc})/8$ common positive witnesses. Compose a and b separately with one such witness. This preserves the product and creates an edge to c, a contradiction. Conversely closure makes each triple bias either n or zero.

**Limits.** K₄ passes every distinct triple test but has no silent row. With silence, the first failure of pair balance to imply closure occurs at 36 by a written classification. A switched Latin square on cells modulo six has distance 18 everywhere and zero of 595 distinct active pairs compose. A 64-row example passes all 5,376 triangle tests. Just 513 of 1,953 distinct active pairs compose, including 288 of 1,008 edges. Rows 4,39,1 have one edge and bias −32. These examples are finite enumerations. The Lean result includes an eight-divisibility obstruction, separate from the written minimality proof.

**Stronger control from a separate enumeration.** On the same 64 rows all 4,095 triples of distinct active names with zero edges also pass. Every failure is in a mixed triple. For each of the one-edge and two-edge classes the bias histogram is 240 at −32, 14,640 at zero and 240 at +32. Even testing every monochromatic triple misses every defect. For a compact reproduction run the following inside `minimum-recovery/balance/` with Python 3.9 or later.

```python
from audit import twisted, weight
from collections import Counter
from itertools import product, combinations
points = list(product(range(8), repeat=2))
rows = [sum(twisted(x,y) << j for j,y in enumerate(points)) for x in points]
def edge(i,j):
    return (rows[i] >> j) & 1
print(Counter((edge(i,j)+edge(j,k)+edge(k,i),
               64 - 2*weight(rows[i]^rows[j]^rows[k]))
              for i,j,k in combinations(range(1,64),3)))
```

Sources under `minimum-recovery/balance/` are `Fourier.lean` lines 17–29, 120–196, `Criterion.lean` 34–73, `CellFromParity.lean` 20–81, `README.md` 21–64, 87–113 and `audit.log` 15–22.

## A witness, a comparison and an indispensable probe

* Under D(b,b) = 0, b itself distinguishes a,b iff D(a,b) = 1. This reads an existing entry. The rule Φ(D)(a,b) = “some probe distinguishes a,b” is idempotent, with fixed tables exactly the inequalities between classes of any partition. Requiring an outside witness allows at most one singleton class. In a nontrivial completed algebra, direct positivity coincides with distinguishability **among active profiles** exactly for a single four-profile cell.
* On the full finite separated XOR algebra, count each outside column once. For distinct a,b, agreements minus disagreements equals **4D(a,b)−2**. Translation by a distinguishing probe exchanges agreements with disagreements on the full table. Omission removes exactly two of one kind. The path ABCD and that path with AC added disprove unrestricted recovery. In a different experiment, keeping every outside-probe XOR contrast for every pair determines any symmetric zero-diagonal table of size ≥2 up to joint off-diagonal complementation. A silent object resolves this ambiguity, even at infinite size.
* For active d in the algebra, let F be all probes hitting d. Each x in F has partner x+d in F. Every nonwitness t is x+(x+t), a sum of two witnesses. Yet the sets F are exactly the inclusion-minimal sets whose deletion as probes destroys separation of the old profiles. Restoring any one witness to the complement regenerates everything. Every internally separating closed subsystem containing d must contain some witness. Any particular witness is compulsory exactly when the entire algebra has four profiles. In larger cases the intersection of all such subsystems is {0,d}, itself internally blind.

Sources under `minimum-recovery/` are `witness/Bare.lean` 15,63, `Worlds.lean` 100, `Family.lean` 20–86, `Cells.lean` 129–146, `Loss.lean` 17–90, `relation/Fixed.lean` 51–178, `OneCell.lean` 42–50, `Count.lean` 53, `Third.lean` 93–130 and `Decode.lean` 18–56.

## When comparisons can be added

Let blocks form a group. Let K take arbitrary labels with a distinguished silence z. Assume comparisons with the identity on either side and self-comparisons are silent. A reference r must realize every label as K(x,r). At any probe in either slot match three component replies by three first-slot replies at r. Require the silence of the original product to imply silence of every matched product.

This one-way test is necessary and sufficient for a common combining law in both slots after recoding while recognizing silence exactly. The coarsest sufficient code records the continuations that cancel a reply at r. Its unique law is an abelian group. Two-block tests fail even with stability within every probe, as shown by 16 inputs and eight labels. Raw labels can retain redundant information.

For signed multiplicities in ℤ⁴ with basis a,b,s,t, also require detection of every nonzero input and silence at (a,b), (s,t), (s−t,a), (s,a−b), (t,a+b). The triple test is equivalent to a unique integer decoder e with e⁻¹(0) = {z} and

    e(K(x,y)) = x · H(y),    H(y) = (−y₂−y₃, y₃−y₂, y₀+y₁, y₀−y₁).

The orientation gives +1 at (s,a). Agreement on all atom pairs and even every sign and zero still allows an altered rule doubling selected answers and failing aggregation. The advance is a test for obtaining the old form. The port sentence alone leaves collection readouts free.

Sources under `forcing/grouping/` are `Threshold.lean` 14–20,94–113, `Profiles.lean` 11–23,80–116, `Colors.lean` 85–125, `RecoverH.lean` 15–28,46–47,91–113, `Orbit.lean` 157–171 and `Counter.lean` 13–22.

## The four-cell theorem

For the commutator K(x,p) = x p x⁻¹ p⁻¹ and a reference covering all actual replies, even transfer of inverse pairs suffices. It is equivalent to central commutators and to every probe commuting with all its conjugates. With three distinct ports and the exchange sentence, put F = Sᵢₒ, G = Sᵢₑ, T = GF. At F the two lists (G,G) and (GF,G) both return (T²,T²) piecewise yet their wholes return 1 and T⁴. Two registers with the specified shear programs (x,y) ↦ (x+b,y+ax+c) give central commutator shift ab′−a′b instead. Two such loops realize the H comparison. Even independent encoders cannot realize a nonzero multiple with one loop. The specified word comparison remembers exactly four signed multiplicities, though execution can detect order.

Let Jz = (−z₁,z₀,−z₃,z₂) and C(z,v) = 2(Jz·v)² + (H(Jz)·v)². For the eight signed letters on each side emit one of five symbols per ordered pair, flatten rectangles in row order and use a single decoder blind to shape. Passing every test for C = 0 on rectangles of ≤4 cells forces all 64 entries up to one symbol permutation. On a,b,s,t the rows are 0312, 4022, 2103, 1140. Changing one sign interchanges 1 with 2 and 3 with 4. Five symbols are minimal in this emission model. A canonical decoder then recovers C at all lengths. The tests leave long-input behavior of an arbitrary decoder and the positive numerical weights undetermined. At the fixed reference a the continuation classes are exactly the integer pairs (v₁,v₂−v₃). Thus the five-symbol emission needs unboundedly many states to summarize arbitrary continuations.

### Further deduction on the number of mixed tests

**Follow-up.** The [new Lean supplement](input/Sharp/README.md) proves the normalized classification, the reduction to twelve sets of surviving tables, the three-query obstruction and the four-query upper bound. The calibration to this normalization and the identification of the five symbols with the original compiler remain written steps.

**Exactly 16 inequivalent tables survive every one-row and one-column test of arbitrary length. Just four specific 2×2 tests suffice to select the intended one.** This is a written extension of the four-cell proof with a separate finite enumeration of minimality.

Write A=(1,0) and B=(0,1). Normalize row a using its five different signed-letter responses. No two of the five can share a symbol since adjoining a letter cancelling just one of them would give contradictory decisions on identical lists. Every list of symbols occurs in this row, so on the tested lengths the decoder must check whether the corresponding vectors sum to zero.

On each row and each column the same cancellation argument forces all five responses to stay distinct, identifies repeated responses and forces opposites to stay opposite. Each line therefore differs from its intended form only by a signed permutation of coordinates. Opposite input signs reverse the output. With rows and columns ordered a,b,s,t, all possibilities are

    0      A      B     −B
    yA     0     −B     −B
    −qB    qB     0      zA
    qB     qB     wA     0

where y,q,z,w are independent signs. Indeed columns s and t fix row b’s last two entries from row a. Thus ba lies on the A axis. Column a leaves one free B orientation q, which fixes the rest of the lower left block by row cancellation. The final two entries st and ts can independently orient A. Conversely every displayed choice acts by signed coordinate changes on each line and so passes all line tests. Using just the line tests through length four already forces these options and calibrates all lists of four.

The zero results for ab × ab, as × as, st × st force y=−1, q=1, w=−z. The nonzero result for as × bt then forces z=1. With z=−1 the latter emits the same flat list (+A,−B,+B,−A) as a × btsB (final capital B denotes −b) with respective counts 8 and 0. The saved finite check for this alternative found 128 false zeros on 2×2.

**Minimality for a fixed test set.** I independently enumerated the 16 possibilities on all 4,096 signed 2×2 inputs. They give twelve distinct sets of tables agreeing with the target test. No intersection of one, two or three such sets is a singleton. This lower bound concerns 2×2 additions to the line tests and a common decoder, with no extra observations. The following reproduces the enumeration.

```python
from itertools import combinations, product
signs = list(product((-1,1), repeat=4))
target = (-1,1,1,-1)
def dark(sign, test):
    y,q,z,w = sign
    table = [[0,1,2,-2],[y,0,-2,-2],[-2*q,2*q,0,z],[2*q,2*q,w,0]]
    cells = [table[i%4][j%4] * (-1 if (i<4)!=(j<4) else 1)
             for i in test[:2] for j in test[2:]]
    return all(cells.count(x) == cells.count(-x) for x in (1,2))
tests = {frozenset(f for f in signs if dark(f,t)==dark(target,t))
         for t in product(range(8),repeat=4)}
assert len(tests) == 12
assert min(n for n in range(1,5) if any(len(frozenset.intersection(*a))==1
           for a in combinations(tests,n))) == 4
```

A fixed product/inverse circuit on constant shears and powers of fixed shears has central coordinate of degree ≤2 in copy number n. C(nz,nv) = n⁴ C(z,v), with third difference 60 C(z,v) on n = 1,2,3,4. Nonzero counts therefore require a different input model or variable work.

Sources under `forcing/transfer/` are `Commutator.lean` 13–17,159–180, `Conjugate.lean` 10–24, `Dihedral.lean` 135–142, `Shears.lean` 20–32,103, `Matching.lean` 27–39, `Words.lean` 128–139, `FiveReplies.lean` 12–77, `Rigidity.lean` 11–16,138–145,190–235, `rigidity.py` 13–43,72–92 and `Feedback.lean` 14–26,92–154.

## The cost of going back

The four-register simultaneous update already in the edition exchanges each of two pairs using the other old pair as anchors. It has infinite fibres, repaired by retaining one old port. Under one exchange per target with two distinct other register indices as anchors and no constants, three registers always return on the second round. On the restricted rational projective family (x,Jx,x⁻¹,J(x⁻¹)), with J the port partner here, n rounds send x to x^((−3)ⁿ), injectively. Lookup needs zero backup bits. If a label selects a fixed straight-line program of at most 2^q exchanges with constants, the **worst-case** minimum over sets of 2^p rational starts is max(0,p−q) bits for q ≥ 2 and each fixed n ≥ 1. One moving wire attains that cost for every such set for q ≥ 3. Only the first port must be recovered. The bank, precision and encoding are uncharged. For 2⁶⁴ starts and ten exchanges the full worst case remains 60 or 61 bits. With one moving wire the answer is 61 bits for every such set.

The written construction matches any m ≥ 2 distinct rational input ports with m distinct prescribed outputs using at most m exchanges. For L ≥ 4 gates the generic capacity bound is 2L−1 successes per program. For one moving wire the uniform bound is L+4. Lean checks the counting implications under those hypotheses. In the indexed ten-direction example the step is multiplication by 7 mod 10. Lean shows zero gates require four bits on odd rounds and none on even rounds. One allowed gate removes the need entirely. This disproves monotonicity for separately optimized terminal recovery in this model.

Sources are `forcing/reversibility/README.md` 25–82, `exchange-memory/README.md` 5–41,54–77, `Generic.md` 3–15, `Chain.md` 3–12, `Formal/Backup.lean` 496,537–579,619–624,669–712 and `Formal/README.md` 15–39.

## Edition boundary and provenance

From the workspace root, SHA-256 comparison of Lean archive members against all Lean sources in Obeliskal-Theory gave **52 new direct files** across Obelisk-witness (5), relation (5), Edge-Parity (6), Grouping (17), Transfer (18), exchange-memory (1). Reused imports count once. All 11 reciprocity and 152 Reversibility archive members in Lean were already present. The later completion of reversibility clarifies the earlier interim report. The four changed source files were captured by the edition replay.

Main session anchors after 19:04:17.319 Chicago on December 12, 2026 are [witness, relation and parity](codex://threads/01a267ee-2449-7160-a1e8-b336bef780db) lines 8261,8574,8934,9486, [reversibility, grouping and transfer](codex://threads/01a267b6-5db1-7e20-b07c-ece0ee34678b) lines 12940,13707,14955 and [exchange memory](codex://threads/01a26729-6475-7ff0-818c-8d816bf2cc13) line 2570. These are local edition differences, with no claim of literature priority.
