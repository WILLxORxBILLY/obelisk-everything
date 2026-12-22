# Where disagreement comes from

[Interactive rule explorer](atlas.html) · [Lean proof](Edge.lean) · [Finite model search](check.py) · [Results](check.log)

The [earlier lifting argument](../minimum-recovery/basis/README.md) specified how a disagreement answers a shared probe. Here the answer rule is unknown. The starting assumptions still include yes/no answers and the possibility of applying a uniform rule to the results of a common probe. Neither binary composition nor cancellation is assumed.

## The Third Profile Theorem

Let B be a symmetric Boolean comparison, zero on the diagonal, with B(a,b)=1. Permit any family of operations of arbitrary positive finite arities. Each operation G has an unknown response rule g satisfying

    B(G(x₁,…,xₙ),z) = g(B(x₁,z),…,B(xₙ,z)).

The rule may differ by operation and position. It is the same for all inputs and probes. Arguments can repeat and outputs can be substituted as inputs. No constants, aggregation order, associativity or cancellation laws are required.

Build expressions from a and b alone. Identify expressions that answer every probe in this generated collection identically. Call a profile active if it answers yes to at least one such probe.

**There is a third distinct active profile exactly when an expression using two variable names implements XOR against every probe.** If this happens, exactly four profiles occur, three active and one silent.

**Proof.** Every expression w in two names defines a two-variable response f by substitution through its syntax. Two variable names do not require any two-input primitive. A mark's two answers against a,b determine every answer against their expressions by symmetry and the probe rule. The endpoints have profiles 01 and 10. A third active profile is either 11 or 00. In the latter case a witnessing expression p has response g(0,0)=1 since it distinguishes that mark. Substitute the 00 expression for both names in p. The result has profile 11.

Take a term t attaining 11. Its induced Boolean rule f has f(0,1)=f(1,0)=1. Comparing t(a,b) with itself forces f(1,1)=0. Suppose f(0,0)=1. Then N(x)=t(x,x) complements the answer of x at every probe. In particular a and N(a) compare positively. The same term t(a,N(a)) must therefore answer yes to both. But no probe can answer identically on a and N(a). This contradiction forces f(0,0)=0. The four entries give XOR. Conversely XOR supplies 11 from a,b and supplies 00 from a,a. The latter is silent against every probe. This also proves the four-profile count.

## The Two Tests Theorem

Here is an exact test on the primitive rules alone, assuming they are realized in the setting above.

1. Some rule gives the **same** output on a bit pattern p and its complement. This means it is not self-dual.
2. Some rule answers yes on **two patterns whose positive positions are disjoint**. The patterns may coincide only when both are all zero.

The two rules may have different arities. Together these conditions are necessary and sufficient for a derived XOR.

**Sufficiency.** In the first rule substitute b at the positions of p and a elsewhere. The resulting term k has equal answers on a,b. If both are one, apply the Third Profile proof. Otherwise use k as a filler. In the second rule put b in the first winning set, a in the second and k everywhere else. Its answers against a and b are both one. The same proof applies.

**Necessity.** If every rule complements its output when every bit is reversed, all terms do so by induction. XOR fails this condition. If every rule requires any two winning patterns to share a positive position, all terms inherit that property. Indeed two positive outputs share a positive child, and descending recursively reaches a shared positive input. XOR wins on 01 and 10. Thus both tests are necessary. Neither test assumes equal inputs cancel.

The tests are independent. Three-input parity passes disjointness but is self-dual. Four-input AND breaks self-duality but requires overlap. Ordinary three-input majority fails both tests.

## The Universal Parity Theorem

Once the third active profile exists, every compatible rule is XOR of some subset of its inputs.

For arbitrary patterns u,v of the rule's arity, choose an input at each position whose two answers against a,b are the specified pair. This is possible by the four profiles. Compare their aggregate with t(a,b). Expanding on the two sides gives

    g(u XOR v) = g(u) XOR g(v).

Setting u=v gives g(0)=0. Decomposing a pattern into single-coordinate patterns now gives g(x) as the parity of those positions i with g(eᵢ)=1 among the positive positions. No linearity was assumed. The empty subset means a constant silent rule. Every essential position is included. If an operation treats positions interchangeably and is nonconstant, all positions are included.

For an anonymous even-arity operation the first test holds automatically by giving half the positions positive answers. Complementation merely permutes them. For a nonconstant such operation the second test is equivalent to accepting some count at most half the arity. Indeed a winning set of that size can be copied onto disjoint positions, and two disjoint sets cannot both exceed half. Thus accepting a single isolated positive response suffices, but it is stronger than necessary.

## The Three Families Theorem

A family of Boolean rules is realizable on **some** symmetric, diagonally silent comparison with a positive edge if and only if one of these statements holds for the entire family.

| Family | Common requirement | Small model |
|---|---|---|
| Self-dual | Every rule complements under global input reversal | Two endpoints |
| Intersecting | Every two winning patterns of each rule overlap | Two endpoints and an isolated mark |
| Linear | Every rule computes parity on a subset of positions | Four profiles |

Necessity follows from the previous two theorems. The classes can overlap. Realizability on a specified pre-existing space is a separate question.

For self-dual rules use inequality on two bits and apply each rule to their labels. The two probes give the input labels or their complements. For intersecting rules use only one positive edge a,b and an isolated mark o. Output a when the set of positions occupied by a wins, b when the positions occupied by b win, and o otherwise. Both cannot win and an empty set never wins. These are exactly the required responses to the three probes. For linear rules take pairs of bits with comparison x₁y₂ XOR x₂y₁ and add the selected inputs coordinatewise modulo two. This constructs all three models.

**What remains assumed.** A positive edge alone permits all three regimes. Even universal applicability on every starting comparison table would allow a silent AND-like construction by closing sets of rows under intersection with the corresponding two-sided comparison. Concretely use nonempty finite collections as marks and answer yes exactly when every cross-pair compares positively. Concatenating any number of collections gives AND. Diagonal silence holds because each collection shares an element with itself. This example has no cancellation. The third active profile is a genuine additional capacity. It is the exact threshold for forcing XOR in this model.

## The Depth Two Theorem

If XOR is expressible at all, the two-test construction supplies it in at most two nested primitive layers. In this case every rule is linear. One layer is sufficient **if and only if some rule selects a positive even number of positions**. Feed one selected position a and all other selected positions b. Conversely each name must occur an odd number of times among the selected positions, so their total is positive and even. A family consisting only of a silent unary rule and ternary parity needs depth two since any one-layer selection repeats an odd number of arguments or returns zero. It attains XOR as ternary parity of a,b and the silent output.

## Verification

Run `lean Edge.lean` and `python3 check.py` here. Lean proves the gate argument, the third-profile implication for terms represented by uniform response rules, the construction from two tests with arbitrary index types, the four resulting profiles and the additivity identity. The induction from primitive syntax, class realizations, necessity and sharp depth bound are handwritten.

The checker enumerates every Boolean truth table through arity four. For each it searches comparison models independently of the classification formula. It tries every subset of the four endpoint profiles containing both endpoints and both options for the remaining undetermined edge when present. For each tuple the answers against the two endpoints force its output profile, and the checker verifies this profile against every probe. It compares model existence with the three-family formula. In arities 1,2,3,4 the admitted counts are 3, 9, 55, 1627 respectively. The count of 65,812 is the sum of all tested tables, including impossible ones. No literature priority is claimed.
