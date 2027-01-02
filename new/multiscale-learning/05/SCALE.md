# The minimum number of local write rules

## Comparison

Fix a finite set K of distinct nonzero binary column vectors. A history is a linear functional λ on their span. A fact is a **signed contact** (u,λ(u)), stored as an asserted flag. A missing fact is blank. We only supply jointly consistent facts. This is the native setting after comparison extraction. The rank-four example in Fusion.obl uses E and the original Other and Compare to realize every row. Nonlinear control production by Turn happens upstream.

If S is known, the exact answers are the contacts in K∩span S with their induced signs. Indeed, a contact outside the span admits two extensions of the current assignment giving opposite replies. Equality of closed signed sets is the exact quotient for queries and consistent additional presentations with a common legality contract. Different sets already differ on a three-valued query. After new facts U,

    close(close(S) ∪ U) = close(S ∪ U).

These are statements about acquired constraints. A physical erasure is a different operation. Removing contacts preserves this quotient precisely if the retained contacts still span the old ones. A rule left active through a purported erasure may re-create the erased contact. Erasing a whole history requires clearing its witnesses as well.

## Theorem

This uses the unsigned chordless-circuit generator theorem of [Bérczi, Boros and Makino, §4.1, Theorem 16](https://doi.org/10.1016/j.jcta.2023.105838). Here the costs count both the orientation and each concrete assignment. The argument below includes the signed extension, then optimizes auxiliary contacts for the arm family.

A rule tests a conjunction of already asserted signed contacts and asserts one signed conclusion. Require soundness on every consistent input, completeness at saturation from every partial assignment, and no extra fact types outside K. Count each distinct signed implication once. No negative test for absence or free aggregate comparison is allowed. Call a circuit a minimal linearly dependent set C. In the simple binary system call C chordless if

    K ∩ span C = C.

Equivalently no outside contact can split its zero sum into two shorter zero sums. Then the **unique compulsory family**, up to reordering and repeated tests, is all orientations of all chordless circuits, with every possible assignment to the other contacts. In particular the minimum cost is

    N(K) = Σ over chordless C of |C| · 2^(|C|−1).

**Necessity.** Fix c in C. Give the other |C|−1 facts any signs. They are independent, and c with the predicted parity is the only new obtainable fact. No proper subset determines it by minimal dependence. The first productive step must therefore be this exact signed rule. This argument works for each orientation and sign pattern separately. Charge.forced formalizes the first-step argument for an arbitrary monotone consequence relation.

**Sufficiency.** Every forced new contact lies in a circuit with known other contacts by taking a minimal representation. For a chordless circuit use its rule. Otherwise choose a chord w in K outside the circuit. Express w as a sum of other contacts excluding the desired one. The complement in the circuit represents w too. Both parts have size at least two by simplicity. Each part with w is a smaller circuit, since the only dependency of the original circuit uses every element. First infer w using the part without the target. Then infer the target from the other part and w. Induction closes every forced fact. This proof also gives a concrete compilation into the charged latch grammar of CHARGE.md.

Deleting and adding *labels* alone does not implement a scale reduction. For V⊂K public, a hidden contact initially blank acquires only consequences. Thus projection of full saturation gives exactly public saturation, for every public prefix. The same holds after every extension by induction. Private interventions that inject independent state do not satisfy this proof. Nor does forgetting a public observation while silently keeping its old independent value at a private node.

## An optimal repair for a family of comparison panels

Take m≥2 independent arms with public contacts aᵢ, bᵢ=aᵢ+h, where h,a₁,…,aₘ are independent. At the fine level all pairs have the same XOR. At the coarse level h is missing. For example, with three arms and only checks linking arms one–two and one–three, the facts a₂,b₂,a₃ determine b₃. Neither check can fire because arm one is entirely absent. Global linear implication survives, local propagation stalls.

With only public contacts the chordless circuits are exactly two whole arms. Independence of the aᵢ forces both endpoints of any used arm, and the coefficient of h forces even arm count. A third arm is outside the span of the first two. This costs **32 binom(m,2)** signed rules. Adding h splits every four-cycle into two triangles. Only the m triangles remain chordless, costing **12m**. The hidden sign can be written from any complete arm. With it available, an endpoint can restore the other endpoint of any arm. With no complete arm and blank h, even global inference cannot add an endpoint.

**Global optimum under the same all-contacts service.** Allow any finite extension by distinct nonzero linear contacts, even in a larger ambient space. Require exact saturation from arbitrary consistent partial assignments of that extended vocabulary. The chordless-circuit hypergraph has a single component containing all public contacts. Indeed each public four-circuit remains minimally dependent, and inductively splitting any circuit at a chord gives a connected union containing it. Order the edges in this component by starting with one edge and repeatedly adding an intersecting edge. The first size-s circuit contributes rank s−1 and every later one adds at most s−2 because it shares at least one nonzero contact. Thus

    m+1 ≤ rank(component) ≤ 1 + Σ(s−2).
    s · 2^(s−1) ≥ 12(s−2)  for every s≥3.

The second inequality is equality at three, strict at four and preserved by doubling from four onward. At least 12m signed rules are needed. The single added h attains this. The lower bound is for a specified grammar and all-contacts service. With a hidden computational scratchpad that need never answer arbitrary partial queries, a factored logic circuit or a program counter, different lower bounds are required.

## Physical tradeoff

In our direct circuit expansion there are six nMOS devices per contact for its two feedback loops and clear inputs. A signed size-s check orientation uses s devices for the antecedents and clear, plus one at the latch. No common subexpression factoring is counted. Wide therefore takes 12m+160 binom(m,2) devices. Hub takes 60m+6. These are implementation counts. The optimality theorem concerns signed rules. There is no unrestricted transistor lower bound.

At m=3 use V=(1,2,4,7,8,11) as bit masks and h=3. closure.py compares every mask on every one of 16 Rust-generated rows, 1,024 public and 2,048 extended tests, against the full set of consistent histories. All 132 single-rule deletions have witnesses. Exhausting all 512 supersets inside the four-dimensional span finds the sole minimizing addition h=3. The same span equation y₁+y₂=y₃+y₄ and its intermediate witness are checked in Lean.

Wide.cir and Hub.cir start with contacts 1,2,4,8 prepared. Other contacts are blank. They use the same 3.35 V, 4,700 µF tank, output shunts, pull-ups, gate model, 110 pF local capacitors and .05 pF mutual capacitors per transistor. Each has a low clear pin per contact through 1 kΩ. No external signal is applied. For every one of 16 equal public initial words, both decks recover the entire word. The three-pair graph uses more parallel rules. The smaller graph can require two serial inference rounds. The two networks have different capacitance and numbers of prepared complementary nodes. The experiment measures tank draw during use only. It excludes preparation and resetting those capacitors.

| Metric | Wide | Hub |
|---|---:|---:|
| Stored contact positions | 6 | 7 |
| Signed rules | 96 | 36 |
| Logic nodes | 120 | 64 |
| nMOS devices | 516 | 186 |
| Maximum incident gate-drain capacitors | 34 | 20 |
| Mean tank draw over 300 µs | 6.765 µJ | 2.924 µJ |
| Mean sampled settling time | 10.79 µs | 14.56 µs |

Here settling means the first solver sample after the final invalid sample, using both rails of every included contact. All terminals are checked again throughout 125–300 µs. These numbers describe the nominal transistor simulations. The voltage envelope of CHARGE.md uses a different maximum node count for its supply bound. At larger scale the tank, feedthrough, fanout and propagation windows must all be recomputed. In particular a single physical hub cannot take unbounded load under the same component assumptions.
