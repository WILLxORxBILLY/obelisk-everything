# How far does otherness go?

The signed exchanges can be **constructed** from otherness on four rules. They act on cycles of the rules. The three coordinates, two signs per coordinate and quarter turns emerge together. Physical access to these questions remains a choice.

For probability, there is a sharp result. Once those questions are calibrated, **one requirement about a tie** is equivalent to the sharp qubit Born law for the available preparation–test pairs. A second, independent derivation replaces that requirement with a symmetry of the preparation space and explains why the entire unit ball appears. These are alternatives.

[Cycle proof](Cycles.lean) · [Tie theorem](Balance.lean) · [Sharp tests on a ball](Born.lean) · [Exact checks](exact.log)

## 1. Obtain the signed exchanges

Let D be a binary distinction that can return both answers. Take every yes/no rule depending only on that answer. The complete list of truth tables is 00, 01, 10, 11. Use v6's [names](../../../obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L33) neither, isn't, is, both respectively. If D means inequality, [exactly_four](../../otherness/Rules.lean#L74) proves that these are all Boolean pair questions invariant under renaming. For a general symmetric irreflexive D there may be additional invariant questions. Restricting to functions of its answer is then substantive.

Now apply otherness to the rules themselves. Consider all reversible relabellings with a single orbit, so a rule reaches every other rule before it returns. There are 3! = 6. We have selected a class of mathematical objects by a criterion, without claiming that nature must enact them. This treats the rules as a set. An arbitrary relabelling need not preserve their logical operations.

Each cycle a has a distinct inverse. Its square is a matching of the four rules in two pairs. Exactly two cycles give each matching, and they are inverses. Thus the three matchings give the charges and the two possible senses give their signs. No choice of a universal positive sense is needed.

A relabelling a carries the arrows of b to the arrows of **a b a⁻¹**. This is ordinary change of names. To calculate, label the rules 0,1,2,3 in the order above and choose

    X = (0 2 1 3)       Z = (0 1 2 3)       Y = (0 2 3 1).

Here −b means the inverse cycle. The action is

| Relabel by | X | Y | Z |
|---|---|---|---|
| X | X | −Z | Y |
| Z | −Y | X | Z |

In particular Z goes to Y, then to −Z under X. Twice around a different axis reverses the answer. The inverse cycles give the other two orientations. [Cycles.exchanges](Cycles.lean#L69) checks equality to the exact actions in [Lift.lean](../../forcing/Lift.lean) and [RecoveryForcing.lean](../../forcing/RecoveryForcing.lean) under the six-cycle dictionary. The two neutral signs act trivially in this representation and cannot be separated by it. The two named swaps on individual rules still commute.

### Why the quaternion row appears

For cycles from different inverse pairs, set a ⋆ b = a b a⁻¹. This choice interprets relabelling as a partial product. It agrees with the signed v6 product on that domain, as checked in [distinct_product](Cycles.lean#L74). Ordinary composition of the permutations gives a different group.

If one wants a group extending that partial product with six distinct elements, associativity and cancellation leave no freedom in the subgroup they generate. Write ā for the reverse cycle. For different axes, the table gives a ⋆ (a ⋆ b) = b̄. Hence a²b = b̄ in any extension. Any two cycles admit a third axis b different from both. Cancelling b shows that all squares are a common m. Thus mb = b̄ for every cycle, m² = 1, and m ≠ 1. It commutes with each generator since it is its square. Now b b̄ = m b² = 1. No cycle is the identity, and none is m since its square is m. The eight products close and give Q₈. [Exact enumeration](exact.py) checks existence and all 512 associativity triples. This uniqueness argument is a paper proof.

This route needs neither an assumed quaternion multiplication nor an extra axiom selecting a row. It does use the specified interpretation of a product on different axes. The [new v6 bridge](../../../obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean) takes a separate route via linear dualities and NoPreferred.

## 2. The smallest comparison condition for the probability law

We need the meaning of a rate. Assume ordinary probabilities for binary answers, independent draws within each comparison conditional on the preparations and test, and classical random selection of which experiment to run. Let sᵢ = 2 Pr(+|s,i) − 1 be an observed bias. Initially each triple just lies in the cube. We supply three calibrated references with biases eₓ, eᵧ, e_z and a reversed Z reference. The direct tests accept their own references certainly and reject their opposite. For a new sharp test use a preparation n it accepts certainly. Denote by p(s,n) its unknown direct yes rate.

Compare the two preparations independently with the same randomly chosen charge i, then forget i. Let q be the probability of different answers. Let d = 1 − 2q. Elementary counting gives

    qᵢ = [(1+sᵢ)(1−nᵢ) + (1−sᵢ)(1+nᵢ)] / 4
    d  = a sₓnₓ + b sᵧnᵧ + c s_z n_z

for any fixed sampling weights a,b,c ≥ 0 summing to one. The product is derived from comparing two independent responses. No metric on preparations has been assumed.

**The tie requirement.** Mix one comparison with any relative amount t ≥ 0 of a standard Z comparison, either certainly matched or certainly opposed in the direct test. Use the same mixture in the two protocols. Whenever pooled agreement and disagreement tie, direct yes and no must tie too.

This is only a one-way prediction about one number, 1/2. The randomization across entire pairs is essential. In particular the assertion is stronger than an implication about one unrandomized pair.

For standard sign ε = ±1 the rule says

    d + t ε c = 0   implies   (2p − 1) + t ε = 0.

Both sides are centered rates with the same denominator 1+t suppressed. First c cannot vanish, since a certain matched Z test would itself be tied. Choose ε opposite to d and t = |d|/c, with t = 0 if d = 0. Therefore d = c(2p − 1). Conversely this identity implies every required tie. Apply it to matched X and Y references to get a = c and b = c. All three weights are 1/3. Consequently

**p(s,n) = 2 − 3q(s,n) = (1 + s·n)/2.**

[Lean proves both directions](Balance.lean), starting with unrestricted triples. It also proves that a certainly accepted reference has n·n = 1. If every preparation is a mixture of such sharp references, its vector lies in the ball. The same bound follows from the availability of every unit test direction. Neither the full set of directions nor its physical availability follows from the tie condition.

Only now use the complex representation ρ(s) = (I + sₓX + sᵧY + s_zZ)/2 with the v6 Hermitian matrices. For unit n, ρ(n) is a rank-one projector. Its expectation tr(ρ(s)ρ(n)) equals the expression above, which [Balance.matrix](Balance.lean#L92) checks on the physical ball. In pure-state notation this is |⟨ψ|φ⟩|². The tie principle is equivalent to the probability rule in these protocols, so it is an empirical assumption, not a logical consequence of difference.

### A rival with the very same signed exchanges

Allow all triples in the cube and random mixtures. Every signed turn acts there. Use the same three charge tests and reference preparations. At n = (1,1,1) take the legitimate affine test p(s,n) = (1 + (sₓ+sᵧ+s_z)/3)/2. It accepts n and rejects −n. At (n,n) the pooled mismatch is zero and direct acceptance is one. The proposed rule would require two. With one such comparison and three opposed Z controls the pooled answers tie, yet the direct yes rate is 1/4. This is a concrete separation. The six cyclic orders and three charge calibrations cannot by themselves fix probability.

## 3. An independent route that also derives the ball

The following geometric theorem has a paper proof. [Born.lean](Born.lean) checks the final implication from the ball to probabilities. It does not formalize the rotation-group proof.

Let K be the closed convex set of attainable triples of binary biases in [−1,1]³. Suppose one charge can attain bias 1 and the signed turns about two different axes preserve K. They generate the 24 proper signed permutations O, as [checked here](exact.py). Assume direct test probabilities depend only on the triple and respect random mixing. If the triple is just a partial record, the conclusion applies to tests that factor through it.

**K is the full unit ball if and only if K has even one affine automorphism outside the signed permutations.** Such a map mixes some coordinates genuinely. An extra mirror or a change of answer names is insufficient. The reverse direction is immediate from a rotation by π/4 about one axis. The forward derivation follows.

1. **Orthogonality follows from boundedness.** Take a point v of maximal Euclidean length R in K. This auxiliary norm is used to prove the shape. The O-orbit has mean zero and mean outer product (R²/3)I by sign flips in pairs and cyclic permutations. For an affine automorphism x ↦ Ax+b, averaging the squared lengths of its images gives (R²/3)‖A‖²_F + ‖b‖² ≤ R². The inverse gives ‖A⁻¹‖²_F ≤ 3. Since 3 = tr(AA⁻¹) ≤ ‖A‖_F ‖A⁻¹‖_F, equality holds throughout. Thus b = 0 and A is orthogonal by equality in Cauchy–Schwarz. The orbit spans three dimensions since R > 0.
2. **An extra mixing symmetry gives infinitely many rotations.** O and AOA⁻¹ both preserve K, even when det A = −1. If they generated a finite rotation group, the [classification of finite rotation groups](https://math.mit.edu/~etingof/groups.pdf#page=22) forces it to be O. The cyclic and dihedral cases have at most one fourfold axis. Orders 12 and 60 cannot contain a subgroup of order 24. The only remaining order is 24. Then A must permute the three fourfold axes of O, making A a signed permutation, contrary to hypothesis.
3. **Every direction follows.** Compactness gives nonidentity rotations tending to the identity by taking quotients of close group elements. Pass to a subsequence of converging axes. Powers approximate every angle about the limiting axis. Conjugating by O provides a second nonparallel axis since O preserves no line. Rotating that axis a quarter turn about the first gives a third linearly independent axis. Products of the three one-parameter rotations have invertible derivative at zero in the three rotation coordinates. The inverse function theorem gives a neighborhood of the identity in the closure, hence all of SO(3) by connectedness. Closedness transfers those symmetries to K.
4. **Shape and scale.** Every vector of length R now belongs to K. Convexity fills the ball. The bias bounds give R ≤ 1, and the certain charge gives R ≥ 1.
5. **Probabilities.** A mixture-respecting binary test is affine, p(s) = c + u·s. On this ball its extrema are c ± ‖u‖. If both 0 and 1 are attained, c = ‖u‖ = 1/2 and its accepting direction is n = 2u. This gives the Born formula. For a general binary effect, 0 ≤ c ± ‖u‖ ≤ 1 makes E = cI + u·σ a positive contraction and p(s) = tr(ρ(s)E). Outcomes summing to one give effects summing to I, by spanning. This represents available measurements. Physical implementation of every mathematically possible effect is an additional question.

This argument draws on the same general reconstruction problem as [Masanes and Müller](https://arxiv.org/abs/1004.1483). It uses the particular three-response symmetry already obtained here. The minimum count of extra mixing symmetries in this fixed framework is one. The cube proves zero insufficient. Existence as an affine symmetry is distinct from experimental availability of the gate.

## 4. What must remain explicit

| Wanted conclusion | What still has to be supplied |
|---|---|
| Six signed cycles and their action | A comparison with both possible answers, all yes/no rules on it, and the construction using single-orbit relabellings |
| Physical signed turns | Realizing these cycles as oriented charge tests and their relabellings as operations |
| Probabilities on available sharp comparisons | Binary rates, calibrated references, independent pairs and randomization, plus the tie requirement |
| The complete ball and affine Born law by the alternative route | A closed convex three-bias description with deterministic scale, the two signed symmetries, and one extra mixing symmetry |
| Composite quantum theory | Composition, available joint transformations and measurements remain open here |

There is no invariant number of assumptions across arbitrary reformulations. The exact statements are the equivalence of ties and the probability formula, and the zero-versus-one mixing result under the specified background. A binary relation by itself cannot specify which constructed objects are physical or attach frequencies to them.

## Verification

[Base rules](base.log) · [Cycles](cycles.log) · [Sharp effects](born.log) · [Ties](balance.log) · [Finite checks](exact.py)

The cycle, ball-effect and balance files were checked using Lean 4.36.0 with warnings as errors at v6 b52ee00427ee9f7ac1e694f1b616ac3aac4450c8. The imported studies were checked at ceac0e4. The intervening commit added ConstitutiveDistinctions and registry entries and changed no imported proof file. The script below expects the same sibling directory layout as the workspace, with v6 built.

```sh
bash ../otherness/check.sh
bash check.sh
python3 exact.py
```
