# Two incomplete measurements can recover an entire population

[Board](Board.md) · [Change the experiment](index.html) · [Exact checker](check.py) · [Results](results.txt)

**Written deduction for this synthesis.** I combined the [Rulio thread](codex://threads/01a285a9-3853-78b3-a2e0-3be0459098b5) at 00:14 UTC on Dec 20, the [population recovery theorem](../derivations-01a28a52/Width.md), the [joint calibration calculation](../Grand-Weave-01a28996/Derivations/Synthesis.md) and Governor’s [noisy query work](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/FEEDBACK.md). The example and extension below are my derivation. I have not checked literature priority, formally verified them in Lean or established that a particular physical boundary supplies these operations.

## The experiment

A black box uses one of eight laws abc. Its square sign on label i is

    q(i) = x y + a x + b y + c z         i = x + 2y + 4z
    B(i,j) = x y′ + y x′

Labels use ordinary integer notation for three bits. All label additions in the mathematics below are XOR. A sign bit 1 denotes a minus sign. B tells which pairs anticommute. The hidden law changes the squares while leaving B fixed. In the specified signed family, 110 is the quaternion choice with the extra binary direction. Nothing here proves that nature must choose it.

There are **two observation rights**. Each returns one bit.

1. **Compare two squares.** With i,j in a panel S, read E(i,j) = q(i) + q(j). There is no need to name either sign. The Rulio panel is S = {1,2,3,5}. Its four square bits in order are (a,b,1+a+b,a+c).
2. **Compare changes across a move.** Prepare four occurrences (x,y,x,y), write s = x+y and perform the same visible transvection Tᵤv = v + B(v,u)u on all four. Require preservation of the closed signed product and access to the XOR of the two opposite-pair changes. Its value is D(s,u) = B(s,u)(1+q(u)). The preparation and the move must both be legal.

To see the second identity, the unsigned product XYXY is the square of XY with label s. Its central exponent is q(s). Actual occurrence signs add their parity. Conserving the whole product makes the change in that parity equal to q(Tᵤs)+q(s). Polarization gives the formula. Redistribution among the four occurrences is arbitrary. The measurement needs a comparison across the move. The identity does not supply that reference.

**Two different sampling rules.** In the first, one hidden law persists for a sequence of queries. In the second, every bit is taken on an independent draw from the same unknown distribution of laws. For the second rule ask which distribution is determined by the exact output probabilities, allowing arbitrarily many fresh trials. This is identifiability, independent of how many trials give a good estimate. No changes of law occur *within* a single bit measurement.

## One fixed law

Write h for the four square bits. A connected set of queried edges determines h up to a common flip. Since h₁+h₂+h₃=1 exactly one of those two assignments is legal. Then a=h₁, b=h₂ and c=h₁+h₅. More generally a graph with k connected components leaves k independent choices of component flips before that odd constraint, hence exactly 2^(k−1) laws. All 16 trees among the 20 three-edge choices resolve the law. The four triangles fail. Three binary replies are necessary even with feedback.

Independently, the repeated preparation (2,3,2,3) gives s=1. For u=2,3,6 its three D values determine b=1+D₂, a=1+D₂+D₃ and c=D₂+D₆. Each menu separately resolves all eight possibilities.

## A population on fresh draws

Every informative bit is a known constant plus one binary linear function of (a,b,c). Name each function by the integer encoding its coefficients. For example, 5 means a+c.

| Measurement | Functions available after accounting for known constants | Missing |
|---|---|---|
| E on {1,2,3,5} | 3, 2, 4, 1, 7, 6 in edge order 12,13,15,23,25,35 | 5 |
| D with any s,u | 1,2,3,5,6,7 | 4 |
| D with the original s=1 | 2,3,6,7 | 1,4,5 |
| E together with D at s=1 | 1,2,3,4,6,7 | 5 |
| E together with D at s=2, u=5 | all seven | none |

Here the gap becomes observable. Put equal mass on the four laws in each of these two boxes.

    A    000   010   101   111         a+c=0
    B    001   011   100   110         a+c=1

Every single square comparison is a fair coin in both boxes. Every active change comparison at s=1 is also fair. The quaternion fraction is zero in A and one quarter in B. No number of independent draws or adaptively chosen single readings from that menu distinguishes them. At every stage the conditional law of the next reply is identical.

**Change only the preparation.** Use (1,3,1,3) so s=2. Now B(2,5)=1 and D(2,5)=1+a+c. A always answers 1, B always answers 0. This one extra setting repairs every population, including nonuniform ones. Conversely the all-D menu cannot tell a population uniform on c=0 from one uniform on c=1. The static comparison E(1,5)=c repairs it. The radical that prevents motion is exactly the distinction supplied by this same-coset comparison.

If the law can persist for two comparisons, E(1,5)+E(2,3) = 1+a+c already. Thus **a new preparation and a longer shared lifetime can substitute for one another for this target**. This is a statement about observable information. Their time, hardware and storage prices may differ. If the controller receives the full panel count from all sixteen products on one draw, it can test quaternion membership directly by checking for twelve distinct outcomes. That is a stronger observation than one edge per draw and defeats the corresponding one-edge lower bound.

## General statement and proof

Let V be a finite binary vector space, q₀ a fixed quadratic refinement of an alternating B and q = q₀ + λ for an arbitrary unknown linear form λ in V*. Admit E on distinct labels from S and D on a specified set P of legal pairs (s,u). Define

    M = {i+j : i,j in S, i≠j} ∪ {u : (s,u) in P and B(s,u)=1}.

With one persistent law, all laws are identifiable iff M spans V. For independent fresh draws, all populations are identifiable iff M contains **every nonzero vector** of V. With free choice of s and u the latter condition reduces to

    every nonzero vector in rad(B) is a difference of two labels in S.

Indeed, removing the known constants yields λ(v) for precisely v in M. In the persistent case linear combinations give exactly the span. A proper span has a nonzero annihilator which can be added to λ without changing any answer. In the population case each observed bias gives one real coefficient mᵥ = E[(-1)^λ(v)]. With m₀=1, orthogonality gives

    p(λ) = (1 / |V|) Σᵥ mᵥ (-1)^λ(v).

For completeness the sum of (-1)^(λ+μ)(v) over v is |V| for λ=μ. Otherwise translating v by one vector on which λ and μ differ negates the sum, making it zero. If any nonzero v is absent, the two populations uniform on opposite values of λ(v) coincide on every measured coefficient. Finally B(s,u) can be one for some s exactly when u lies outside the radical. This proves all three claims.

**Intermediate lifetimes.** For up to L undisturbed calls per draw with the same available menu, replace M by sums of at most L elements, including zero. Multiplying sign responses attains these coefficients. Conversely the indicator of any fixed path of an adaptive tree is a product of at most L affine factors in the queried signs. Its expansion uses only those sums. Even feedback cannot restore a missing coefficient below that length. This is the [Width](../derivations-01a28a52/Width.md) argument instantiated on the two menus. State-changing calls require a proof that they leave the same λ and the needed preparations accessible.

**What to ask first.** Under the six static comparisons alone and two reads, a known request for 1+a+c is solved by disjoint edges. To identify the full law, any two different edges leave two candidates. To answer an arbitrary parity revealed after the two calls, a common two-bit record cannot suffice because the seven parities separate eight states. This is the same ordering of choices that matters in the [NIST-derived selection study](../nist-recovery/alpha/costs/joint/discover/incremental/synthesis/final-read/learn/unseen/fock/repairs/selection/REPORT.md).

## When the six edge readings are noisy

Keep one fixed uniformly random law. Estimate 1+a+c from the six E settings with fresh independent 10% flips. The optimization includes repetitions, all decision trees and an optimal final guess. I computed the following by exact integer recursion, separately maximizing over all fixed multisets. Random mixtures cannot beat a maximum for this objective.

| Calls | Best fixed success | Best adaptive success |
|---|---|---|
| 0 or 1 | 50% | 50% |
| 2 or 3 | 82% | 82% |
| 4 | 87.76% | 87.76% |
| 5 | 87.76% | 93.52% |
| 6 | 94.5568% | 94.5568% |

At five, read one edge of a disjoint pair twice. If it disagrees, read it a third time and the opposite edge once, ignoring the spare call. If it agrees, spend the other three reads on the opposite edge. Use the XOR of majority decisions. This achieves the optimum. The gap closes at six. Governor derived a first advantage at d+3 for d independent coordinates. The six available edge tests here are redundant. The exhaustive optimization establishes the figures for this menu and noise level without presuming that generalization.

For posterior integer weights w over eight laws, a branch multiplies consistent entries by 9 and others by 1. At zero calls take the larger total weight of the two target classes. At k calls maximize the sum of the two child values over available edges. Divide by 8·10^k at the root. For one adversarially wrong answer and **full law** recovery the answer changes again. Five calls cannot guarantee success, six suffice. The checker propagates the two sets of laws with zero and one discrepancies, and exhausts both replies. For the fixed six-edge schedule any distinct legal square assignments differ on a nontrivial cut of K₄, of size at least three.

[The checker](check.py) also tests polarization on every triple of law, s and u, all 2,040 nonempty panel and fixed-s combinations and inverse reconstruction on 6,561 integer weight vectors. These are independent finite controls on the derivation. They do not test a physical interface, a native runtime or empirical frequency estimates.
