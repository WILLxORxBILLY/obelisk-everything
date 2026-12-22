# When does a distinction have exactly one mate?

**Positive-third incidence permits every positive finite multiplicity.** In the full binary population, a stronger theorem survives. If one representative per nonzero visible charge generates the entire carrier under an associative operation respecting positive thirds and visible addition, each row has either one point or two. All rows make the same choice. The proof derives the neutral element, commutativity and self-inverses from the equations. It needs no finiteness or counting of hidden points for the upper bound.

[Interactive 3D model](Multiplicity.html) · [Lean source](Multiplicity.lean) · [Axiom check](MuData/axioms.log) · [Kernel replay](MuData/replay.log) · [Obelisk receipts](MuNative/native.tsv)

![Four lifts over a visible triangle](MuData/viz.png)

Choose 1, 2, 4 or 8 points per row. Project to compare visible triangles, or cycle the three possible mates in the four-point case. The projection keeps the 336 base triangles. The number of exact triangles changes. [Vector figure](MuData/viz.svg)

## Assumptions and meaning of “alone”

Use the full nonzero population of a nondegenerate alternating binary space V, with a silent independent pair when invoking the dichotomy. Write B for its comparison. Positive means B(x,y)=1, and the visible third is x+y. A comparison row records which points meet a given point positively. A mate is a distinct point with identical row. In binary additive examples their difference lies in the radical. For general relational models only the row definition is used.

There are two questions. Does the law specifying symmetric unique positive thirds force a particular multiplicity in every realization? Can we infer multiplicity from the projected rows or the source triangles on the original generators? Both answers are negative. If the entire carrier is given with its points distinguishable, the presence of exactly one other point can instead be tested directly. The countermodels have different full carriers. They agree on the projected record and the named source triangles.

Point equality is used in the mathematical language to specify distinctness and uniqueness. No law of persistence across time is assumed. The operation identity is a separate concept and is derived below. Without any notion of distinctness even the requested statement “exactly one other” lacks its usual meaning.

## 1. What the record forced

### The upper bound under associative generation

Let W initially be only a semigroup. Write its operation as + without assuming commutativity. Take one image f(x) for each nonzero x. Assume every element of W is built by finite products of those images. Require f(x)+f(y)=f(x+y) for every ordered positive pair. These are extra composition assumptions. Until row identification there is no projection assumption.

1. On a positive triangle, a+(a+b)=b and a+b=b+a. The three squares coincide. Any two nonzero charges have a common positive neighbour, so every generator has the same square e. This common square acts as the identity on generators and hence on their products.
2. For silent x,y choose z positive to both. The equation f(y)=f(z)+f(y+z) expresses f(y) through two generators commuting with f(x). Consequently all generators commute, so all products commute and have square e. This proves an elementary abelian group law from generation and associativity. See MuBound.edgeUnit through MuBound.square.
3. For independent silent x,y define r(x,y)=f(x)+f(y)+f(x+y). If y,z are silent to x but positive to each other, the two positive pairs (y,z) and (x+y,x+z) share their third. Cancellation gives r(x,y)=r(x,z). The bridge lemma constructs a common such neighbour for arbitrary silent partners of x. Symmetry then ties the values at different centres together. MuBound.uniform proves that there is a **single** r for every independent silent pair.
4. Suppose now that π maps W to V, takes each generator to its charge and takes sums to visible sums. Every product has the form f(v) or f(v)+r, using the derived identity for the zero representative. The choice of f(0) in the Lean input is irrelevant. MuBound.fibres proves the exact equivalence

       π(a) = π(b)    iff    a = b  or  a = b+r.

If r=e, each row is a singleton. If r differs from e, every a has the unique mate a+r. The equality test is identical for every independent silent pair. There is no choice of one hidden bit per triangle. See MuBound.uniqueMate.

![The two outcomes for an independent silent pair](MuData/silent.png)

The gold step adds the representative of the visible sum. The projected charge returns to zero in both cases. The result upstairs is e or r. [Vector figure](MuData/silent.svg)

### Both branches are realized

The ordinary realization uses W=V and f(x)=x. The doubled realization uses W=V×F₂ and f(x)=(x,1+q(x)), with q any quadratic refinement of B. A positive pair has the required sum because q(x+y)=q(x)+q(y)+1. An independent silent pair instead produces (0,1) as its defect. This generates the extra coordinate. MuCases.bothModels constructs both possibilities for every finite-dimensional base with a silent independent pair, using the earlier existence theorem for q. This construction witnesses consistency. It supplies no preferred refinement.

The binary rank-two base has no such independent silent pair. Its three nonzero elements form one positive triangle. The displayed rank-two computation has presentation dimension two. The higher-rank dichotomy does not claim a doubled generated realization there.

## 2. What it did NOT force (exact collision witnesses + supplied choices)

**Bare incidence.** For any n ≥ 1 replace each nonzero charge x by (x,i), with i modulo n. For positive x,y the third of (x,i) and (y,j) is (x+y,−i−j). The relation is symmetric and gives exactly one third per positive pair. The zero-index source realizes precisely the initial triangles. Rows agree exactly when the base charges agree. The fibre has n members and exactly one mate iff n=2. For n=3 negation fixes the zero lift and interchanges its mates. These are MuModels.source through MuModels.noNatural.

**All pointed turns preserve incidence.** For the cyclic construction, requiring every pointed triangle turn to preserve triples forces 2t=0 for each hidden index t. This excludes the odd cyclic examples. It does not exclude several independent binary coordinates. MuModels.productTurn proves the pointed turns work on V×H for any binary vector space H. For H=F₂², (s,t) ↦ (t,s+t) fixes zero and cycles all three nonzero hidden points. MuModels.cycleLaw and cycleFixed certify the obstruction to picking a mate from the unmarked structure.

**Dropping associativity while keeping generation.** [MuSilent.py](MuSilent.py) provides an additional finite countermodel. On V×F₂² with d=6 start with XOR. Add mask 64 on every distinct pair of visible labels in {1,4,5} and mask 128 on every distinct pair in {1,16,17}. Both lines are silent. Every positive triple and every pointed triangle turn therefore stays unchanged. The operation remains commutative, has zero as neutral element, and satisfies a+(a+b)=b. Starting with the 63 zero-index generators, closure grows through 70 and 199 to all 256 points. Every row has four elements. The two parenthesizations of 1,4,16 give 85 and 21. This result is a direct exhaustive Python check plus [native composition on the closed 32-point subloop](MuData/nonassoc.json), separate from the Lean results. The turns are required to preserve incidence here, without requiring preservation of the altered silent products.

## 3. Exact minimum repair

| Task and supplied record | Exact cost |
|---|---:|
| Recover a point in the singleton realization from its visible row | 0 bits |
| Recover a point in the doubled realization from its visible row | 1 bit |
| Recover an arbitrary hidden coordinate in F₂ᵏ from its fixed row | k bits |
| Identify one of the two generated models from their identical source triangles | 1 bit |
| Specify one of three possible mates in the four-point row | 2 bits |

MuBound.repair states the decoder criterion directly through Obelisk.recovery_iff_constant_on_fibres. Every auxiliary read must separate b and b+r whenever distinct. MuBound.noRepair and oneBit prove necessity and attainment. A bit asking whether the point equals the designated representative suffices, and explicitly requires that representative. MuModels.decoder treats the cyclic products and MuCases.binaryCost proves the fixed-row information bound. Supplying a selector is a different task from finding an invariant choice.

**When is doubling mandatory?** MuCases.conservative makes the extra premise explicit. Require that if the chosen realization identifies one silent defect with its common square, every positive-law assignment into V×F₂ also identifies those two terms. The doubled witness refutes that universal equality. Under this requirement each point has exactly one mate. The free realization that keeps only equationally forced identifications satisfies the requirement. The ordinary quotient is also consistent with the positive triangles. Therefore faithfulness to unforced distinctions is an extra requirement, and the one-equation version given here is equivalent to noncollapse in this model class.

### Verification

The [rank audit](MuNative/results.json) computed the binary presentation by eliminating the triangle relations.

| Visible dimension | Unordered triangles | Relation rank | Presentation dimension |
|---:|---:|---:|---:|
| 2 | 1 | 1 | 2 |
| 4 | 20 | 10 | 5 |
| 6 | 336 | 56 | 7 |
| 8 | 5,440 | 246 | 9 |
| 10 | 87,296 | 1,012 | 11 |
| 12 | 1,397,760 | 4,082 | 13 |

Lean 4.36.0 checked 52 theorem declarations and the imported recovery bridge with warnings fatal, one thread and standard axioms. Kernel replay passed. The native audit includes nine previous controls and seventeen new requests. The nonassociative test adds one further native request. Python performed the combinatorial elimination. The two Obelisk engines checked the concrete information and composition records. [Native audit details](MuNative/README.md) · [Nonassociative control](MuData/nonassoc.log)

From the reduction directory with the previous Transport.olean and read-only dependencies, run

```sh
bash MuVerify.sh
source env.sh
python3 -B MuNative.py --saved
python3 -B MuSilent.py
node MuData/viz.cjs
shasum -a 256 -c Multiplicity.sha256
```

Omit --saved to replay both engines live. The 3D view uses a projected drawing of one visible triangle and its lifts. Node tests covered the four sizes, selected hidden coordinates, projection and the three-mate symmetry. Both rendered plates were inspected. The interactive controls were not independently tested in a live browser.

## 4. Next foundational reduction

The remaining premise is survival of one silent distinction. Ordinary addition on V satisfies the positive equations, associativity, generation and the pointed turn laws. A proposed intrinsic principle must therefore explain precisely why the ordinary quotient is inadmissible. A concrete next test is to require preservation of all continuation responses available in the original incidence language and determine whether any of those responses distinguish the silent defect from the common square without retaining an expression or a marked lift.
