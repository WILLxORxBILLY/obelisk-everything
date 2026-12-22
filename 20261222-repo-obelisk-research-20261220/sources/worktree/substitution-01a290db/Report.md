# Can composition through a shared port force local substitution?

[Interactive experiment](Study.html) · [Kernel proofs](proof/Probe.lean) · [Audit](audit/final.log) · [Previous reduction](../typing-01a290db/Report.md)

**Existential composition alone fails.** Even with every ordered pair available at every pair of positions, some choices of outside ends force a coincidence in every reusable triple. In the three-record model, substitution follows exactly when three particular outside pairs each admit some middle distinct from both ends. The original joining witness need never be chosen.

There is a second, operational criterion. Two triples generated from any mixed seed suffice. If a shared port can act by its comparison-preserving turn on both incident profiles in those two cases, all local replacements can be compiled. The shared port stays fixed during each of those actions. Only one of the incident comparisons is positive. Insisting on two positives leaves **every** obstruction intact.

## 1 · Which composition?

The [invariants](../../obelisk-v7/core/Obelisk/Primitives.lean) give the two fields, Γ, Γ₀ and the two-setpoint condition. [ExteriorField](../../obelisk-v7/core/Obelisk/ExteriorField.lean) and [SharedPorts](../../obelisk-v7/core/Obelisk/SharedPorts.lean) supply a reading in terms of forms. Given edges (a,b) and (b,c), their cross at w is

    2 [a,c] [b,w]².

With distinct outside directions, over the real numbers this has a unique projective zero b. In contrast, the linked distinguished pairs give −2 times the interior unit, with no port. The interior field has supplied no address at which to store or edit the result. [Kernel check of the zero test over integers](proof/Probe.lean#L68)

The [PortRecovery reading](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) defines join(P,Q)(a,c) by existence of b with P(a,b) and Q(b,c). This join is associative. In this study P and Q are the respective projections of a family H of reusable triples. We use the definition of join on arbitrary relations, without imposing the separate square equations on those projections. The question is whether H must contain (a,y,c) whenever it contains (a,b,c) and (x,y,z). The two outside profiles are held fixed. The two excitations involving b will generally change. Keeping those forms literally unchanged would already fix b when their other ends are known.

The stronger reading here includes the [four-state chart](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean), the [earlier placement](../typing-01a290db/Report.md), [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) fusion, [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) pairing and [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) turns. We allow reuse of whole current profiles and adjacent Bq crossings. A fixed one-way map, arbitrary external actors, execution of a local F19 crossing, automatic insertion of a joined result and componentwise fusion with independently chosen operands are **not** assumed. These would change the closure question. No scheduling, metric or global time is used.

## 2 · All the possible obstructions

Use labels E = is (0), Z = neither (1), M = is not (2), F = both (3). Z is zero under fusion and is a genuine direction in the port chart. In (p,s) coordinates the four labels are (1,0), (0,0), (1,1), (0,1), respectively. Addition is binary vector addition. The digit for x+y is x XOR y XOR 1. The rail coordinates are (p+s,s). Write d(p,s)=(p,s+p), which swaps E and M. The alternating pairing is B(x,y)=p(x)s(y)+s(x)p(y). On triples take its sum over positions.

For t=(a,b,c) define

    σ(t) = a + d b + c.

This is the earlier χ in these coordinates. The earlier uniform projection repeats dσ. On a pair the crossing β(x,y)=(2x−y mod 4,x) in digit labels has difference (x,y)+β(x,y)=(d u,u) for u=x+y. It preserves σ on either edge. Fusion adds σ values. A whole-profile turn returns its target or the fusion of actor and target. It cannot enlarge their span.

**Classification.** Let H contain any triple with unequal marks somewhere and be closed under whole fusion and both adjacent crossings. Then for a unique binary subspace S,

    H = {t | σ(t) ∈ S}.

To see this, write Dᵢ=I+βᵢ and put U(u)=(du,u,Z), V(u)=(Z,du,u). D₁ gives U(a+b), D₂ gives V(b+c). Also D₂ U(u)=V(u) and D₁ V(u)=U(du). Mixed marks therefore give U(u) with p(u)=1. Then D₁ U(u)=U(F). The two independent arguments u,F generate all U and hence all V. Their span is precisely ker σ, since

    (a,b,c) + U(da) + V(c) = (Z,dσ(t),Z).

This proves the assertion and shows that for generated H, S is the span of the seed answers. Each of the five subspaces occurs. [Lean classification](proof/Probe.lean#L257)

All two-position projections are full, since each missing position can be solved for at σ=Z. The exact middle fiber with outside ends a,c is d(a+c+S). The available changes at a single fixed position are S, dS, S, respectively. These conditions apply at arbitrary expression depth.

### A collision with all inputs available

The earlier path 110 / 002 / 330 generates S={Z,E}. Its 32 triples include 020 and 323. They supply the genuine incident edges 02 and 23, sharing 2. The join therefore returns 03. But the only reusable triples with those ends are **003 and 033**. Each loses an excitation to coincidence. In particular, 023 is missing even though the formal cross of the input edges identifies 2. The full family gives exactly the same three pair tables and all the same existential joins. It also contains 023. This isolates precisely what is lost when a result is projected to its ends.

## 3 · The exact test with no prescribed middle

For each unordered pair of distinct outside directions ask whether some triple in H has these ends and a middle different from both. This is a property of the ternary family. It is stronger than requiring existence of the two edges separately. In a rank-one family each input edge can even be taken from a triple whose two adjacent excitations are both noncoincident.

| S | Size | is / both | is not / both | neither / both | Missing local dimensions |
|---|---:|:---:|:---:|:---:|---:|
| {Z} | 16 | no | no | no | 2 |
| span E | 32 | no | yes | yes | 1 |
| span M | 32 | yes | no | yes | 1 |
| span F | 32 | yes | yes | no | 1 |
| Full | 64 | yes | yes | yes | 0 |

**Proof.** For a line S={Z,q}, failure means the two possible middles equal the two ends as a set. Their difference forces a+c=dq. The set of middles is then {q,q+dq}. Thus there is exactly one failed pair, and these are the three pairs in the table. The zero subspace lies in each line. The full plane permits every substitution. Conversely, a substitution rule with full pair projections generates every triple. [Lean equivalence](proof/Probe.lean#L263)

All three tests are necessary in this six-question menu. Omitting any one leaves a proper line indistinguishable from the full plane. The answer vector also identifies the whole family and hence every future membership and substitution decision under the declared operations. The native algorithm recovered the unique three-test minimum for both [substitution](native/substitution.receipt.json) and [family recovery](native/family.receipt.json). This is a probe cost for an unknown family. It differs from the number of new records required once the family is known.

In a failed cell, adding **either** noncoincident representative increases dim S by exactly one. A single new reusable record can increase it by at most one. Repeating on a still-failing cell proves the sharp cost 2−dim S. Across the 288 earlier paths there are 144 full and 48 on each line. In the displayed collision, adjoining 023 gives 101 by fusion with 033, and 121 was already available. Adjoining 013 instead gives 101 by fusion with 003. A truth value announcing existence would supply neither operand.

**Two different incidence tests complement one another.** If the requirement is triggered only by availability of a path with both F8 comparisons positive, its distinct ends range over the three nonzero pairs. It misses span F. If triggered by both [toric link readings](../../obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean) being positive, the ends must have equal mark. This detects the gap Z,F and misses the E and M lines. Together the two requirements suffice. Here the trigger uses the input path and asks only for some noncoincident middle in the output. [Two tests](native/types.receipt.json) · [F8 alone](native/type0.receipt.json) · [Toric alone](native/type1.receipt.json)

## 4 · How the shared port can generate the operation

Consider the simultaneous action A(a,b,c)=(T_b a,b,T_b c) using the same F18 turn on the incident profiles. A is a proposed way of admitting an action at incidence. It does not equal the whole-profile turn by a single axis in the six-bit space. The shared actor is held fixed.

    σ(A t) + σ(t) = (B(b,a) + B(b,c)) b.

This identity is the obstruction in operational form. Both positive or both silent gives zero. Every closed family already contains all such responses. Unequal answers give exactly b. Of the 64 triples, 40 have equal answers including 12 with two positives. [Lean parity identity](proof/Probe.lean#L290) · [Closure on balanced inputs](proof/Probe.lean#L319)

The following two inputs lie in ker σ and are available from every mixed seed.

| Input | Left, right comparisons | Reusable result | σ of result | Input fused with result, then β₂ |
|---|---|---|---|---|
| 102 | 0, 1 | 103 | E | 121 |
| 120 | 0, 1 | 123 | M | 101 |

Z is silent under F8 but distinct from both E and M as a port. Each input has two noncoincident excitations. On the positive leg even the exact target need not be specified. If the actor stays fixed and the other label changes while remaining positive to it, F is its only possible new value here. [Lean proof](proof/Probe.lean#L301) · [Obelisk language](proof/Bridge.obl) · [Kernel certificate](proof/Bridge.cert.json)

These two reusable responses are equivalent to full membership within this class. One alone cannot generate the plane starting from ker σ. For the previous blocked example only 123 is missing among the two. The operation can equally be stipulated to act uniformly on all positions by the same T_b on these inputs. No writable middle or externally supplied comparison axis is required. Admitting the action and returning its result to H remains an additional requirement. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) distinguishes a transformation identity from permission to execute it.

### A single expression, without a case selector

Write Δₐ z = z + Tₐ z for whole-profile turns. On a mixed seed t compute

    X = D₁ t                  Y = D₂ t
    v = D₂ (X + D₁ Y + Δ_X(D₂ Y))
    w = D₂ D₁ v.

Let α=p(a+b), β=p(b+c). The three arguments of U inside the parentheses have marks α, β and αβ. The last follows since D₂Y=V(βF) and its pairing with X is αβ. Their sum has mark α+β+αβ=1. Consequently v,w are 102 and 120 in some order. The formula never queries which. Let

    e = β₂ (v + A v)           m = β₂ (w + A w)
    P z = Δ_e(Δ_m z) + Δ_m(Δ_e z)
    replace(x,y) = x + P(x+y).

The two actors are 101 and 121 in some order. Each is silent away from the middle, and the two alternating comparisons are dual coordinates there. Thus P z=(Z,z₂,Z) and **replace(x,y)=(x₁,y₂,x₃)**. This also gives the earlier local self-fusion operation by taking y=x+x. The intermediate variables are expressions of current profiles. No history register or order of physical events is used. [Lean term](proof/Probe.lean#L364) · [Independent evaluation of all 196,608 cases](audit/program.log)

## 5 · What changes when other profiles are incident?

On a chain of n≥3 positions use σₙ = Σ dⁱ xᵢ, indexing from zero. The same proof works. The adjacent differences generate both independent arguments on a mixed edge and pass them along every neighboring edge. Each edge contributes two independent dimensions, by eliminating the endpoint of a path successively. The span is ker σₙ. Every proper projection is therefore full even when all one-position replacements are blocked. An unconditioned three-position test on a longer chain can report complete freedom in that case.

Fix all other positions. A window of three consecutive positions then has an affine translate of the previous charge condition, up to applying d to the target. For a line the difference of the two possible middles is constant. Exactly one of the six distinct outside pairs fails. Its location can move to the complementary pair because of the fixed spectators. Indeed the end difference must be the constant middle difference, and the middle coset then picks exactly one of the two pairs with that difference. A single-point charge condition is contained in a line condition. The six-pair criterion therefore works in every fixed context. The three named tests apply with neutral spectators. [All contexts through length seven](audit/verify.log)

### An odd cycle removes one constraint

Take any **connected** simple graph of positions and admit a direct Bq crossing on each edge, in one common chart. This changes the wiring assumption. A direct outside crossing is different from moving two positions together along a chain, crossing, and undoing the word. The latter still preserves the original σ.

Choose a spanning tree and color it by distance parity in edges from a root. This is a combinatorial coloring. Write Q for the sum of x at one color and d x at the other. As on the chain, any mixed seed generates every tree edge difference. Independence follows by deleting leaves. Their span is ker Q of dimension 2n−2. A nontree edge between opposite colors adds nothing. An edge between like colors contributes (I+d)u=p(u)F to Q, up to d which fixes F. It generates this whole one-dimensional image, since the tree differences already permit unequal marks on that edge by using an incident tree edge. Every such edge contributes the same line.

Consequently a bipartite network retains two independent linear answers and a network with an odd cycle retains exactly **total mark parity**. The remaining constraint disappears precisely if one supplied record has odd total mark. Starting from the minimum family on a triangle, one of 103 or 123 now suffices. Both have odd total mark. On the earlier paths a direct third crossing raises 144 successes to 240. All 48 remaining paths have even mark on every supplied record. [Graph proof checks](graph.py) · [Every connected labeled graph on 3 to 6 vertices](audit/graph.log)

## 6 · Retaining calibrated port vectors is stricter

For two separate bracket-preserving transports sending b to a common multiple of u while fixing the outside vectors a,c, the required multipliers are [b,a]/[u,a] and [b,c]/[u,c], with nonzero denominators. Their cross-multiplied difference is [b,u][a,c] by the bracket identity. Distinct outside directions therefore forbid any change of middle direction with these calibrations fixed. [Kernel identity over integers](proof/Probe.lean#L325) · [TransportScale](../../obelisk-v7/core/ObeliskV6/Bridges/TransportScale.lean)

If only outside directions are fixed and independent nonzero scale factors μₐ,μ꜀ are allowed, the needed relative factor is μ꜀/μₐ = [b,c][u,a] / ([b,a][u,c]) when all four brackets are nonzero. For a=is, c=is not, b=both and u=neither the ratio is −1. This is why the substitution theorem states precisely which profiles survive. It does not identify a binary profile with a calibrated vector.

## Verification and scope

The [side-study protocol](../SIDE_STUDY_PROTOCOL.md) was followed in a separate directory. The proof builds on the [previous chart data](../incidence-01a290db/native/exact.json) and uses the frozen libraries read-only. [Lean dependencies](proof/check.log) cover 33 study theorems including classification, the equivalence, balanced turns, the two responses and the compiled operation. The language certificate adds 26 checks. The graph and arbitrary-length proofs are written arguments with finite checks. No theorem here identifies the physical admissibility set with all algebraic rewrites.

The [native checks](audit/final.log) replay 19 current requests, some using identical finite tables on distinct input batches. Each was checked by expected SHA-256 and compared to local core_compile. The [prior](audit/replay.log), [additional](audit/more.log), [adjacent](audit/adjacent.log) and [order](audit/new.log) logs cover 525 earlier requests from the selected studies. This is a route-specific replay. [Viewer verification](audit/visual.log) · [Reproduction](reproduce.sh) · [Static preview](preview.png)

The precise unresolved issue is now whether a site's admissibility permits a common comparison-preserving action to return a reusable profile when **one incident excitation is geometrically distinct yet silent in the comparison algebra**. The static join and cross formulas impose no such return law. If a realization supplies it for the two displayed responses, local substitution follows by the fixed expression above.
