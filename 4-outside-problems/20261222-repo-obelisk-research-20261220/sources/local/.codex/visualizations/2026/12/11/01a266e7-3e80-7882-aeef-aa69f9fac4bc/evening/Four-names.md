# The four names before the minus sign

**Obelisk · Causal Boundary Rigidity · Research note · 11 December 2026**

**Yes.** The exchanges **is ↔ isn’t** and **neither ↔ both** are already present in the two arguments of the simplest possible rule. One can recover both exchanges, the operation interchanging them, and their noncommuting lift with no scalars. The distinction that matters is between the rules a law makes available and the rules a physical device must execute.

## 1  Two occurrences suffice

Use the inhabited law in OneLaw.Law. There is a value, and

    s(x) = y  ⇔  x ≠ y.

Put y=s(x), then apply the law in reverse order. We get s(x)≠x and s(s(x))=x. For any x the exhaustive list of values is x,s(x). This is stronger than requiring a partner involution on a set of arbitrary size. The argument applies separately on each orbit of that weaker law.

Take two arguments x,y. The expressions one can literally write using only the arguments and s reduce to four. The last column is the ordinary equality test from the law itself.

| Expression f | Does f(x,y)=x when x=y? | When x≠y? | Obelisk name |
|---|---|---|---|
| y | yes | no | is |
| s(y) | no | yes | isn’t |
| s(x) | no | no | neither |
| x | yes | yes | both |

“Both” accepts each of the two cases. It asserts no contradiction about a particular pair. The names use the first argument as the reference. No value of the underlying set was named. This table matches the checked distinction coding in Otherness.Rules.

**Exhaustion theorem.** Even allowing arbitrary functions f of two arguments, these are exactly the rules that respect renaming, f(sx,sy)=s f(x,y).

*Proof.* Fix any a just for the proof. The values of f at (a,a) and (a,sa) specify its values at (sa,sa) and (sa,a) by the equation. Each specification has two choices. The four displayed terms give all four different specifications. Each commutes with simultaneous exchange. ∎

This is an exceptional coincidence at two arguments. With n≥1 arguments the simultaneous exchange has 2^(n−1) orbits, so there are 2^(2ⁿ⁻¹) equivariant operations. The term grammar still gives only 2n. They first disagree at three arguments, where the majority operation supplies a counterexample. At two, no completeness postulate about the language is needed.

### Exactly how weak can the starting law be?

**Necessary and sufficient.** The four terms are distinct as operations and each argument change swaps its own two terms back and forth exactly when s is an involution changing at least one point. For necessity apply the first change twice to the first projection and use distinctness from its reverse. For sufficiency choose one moved point a. Evaluating at (a,a) and (a,sa) already distinguishes all four terms, and s²=I proves the swap equations. This agrees with the independently recorded [term construction](corpus/notes/charge-recovery/README.md).

For the *meaning* of isn’t as inequality on every input, the requirement is exactly s(y)=x iff x≠y. This is the full one-other law again. On two disjoint partner pairs a nonpartner can differ without being the partner. And if an involution has a fixed point, universal disagreement of opposite terms also fails there. This separates the exchange pattern, the perfect-pair cancellation test and the full two-case interpretation.

## 2  The two exchanges and the third action

Let X exchange the two arguments, Z change the first, W change the second, and C change the output.

    Xf(x,y) = f(y,x)          Zf(x,y) = f(sx,y)
    Wf(x,y) = f(x,sy)         Cf(x,y) = s(f(x,y))

By substitution W exchanges is with isn’t and fixes both constants in the test table. Z exchanges neither with both and fixes the two varying tests. They commute and ZW=C. X pairs is with both and isn’t with neither. Thus the operation exchanging the two pairs is available by exchanging the roles of the arguments. No arbitrary permutation of four labels is needed here.

**The charged relation holds before arithmetic.**

    XZ = C ZX,     (XZ)² = C,     C² = I,     C ≠ I.

Indeed XZf(x,y)=f(sy,x)=s(f(y,sx))=CZXf(x,y). The same calculation twice gives the square. C fixes no rule, because it changes its output at every input. C commutes with input substitutions. Since X and Z are involutions the generated group consists of the four powers of XZ and their translates by X. There are eight distinct elements. XZ acts as a four-cycle, and X cannot be its power since it conjugates that cycle to its distinct inverse.

This is more specific than a square of truth values. The actual unary operation that first meant “the other” reappears as the discrepancy between two orders of doing the same pair of substitutions. The two original named exchanges W and Z themselves commute.

## 3  Where the minus sign comes from

Make a finite list of rules. Ask whether its entries can be perfectly paired so that each paired couple disagrees on **every** input. On a two-value carrier this forces each partner of f to be Cf, pointwise. No weights are required.

Let a,b,c,d count is, isn’t, both, neither. The list closes exactly when a=b and c=d. Two lists are interchangeable under appending any further list and asking for closure exactly when

    (a−b, c−d) = (a′−b′, c′−d′).

*Proof.* Equal differences have the same closure responses. For the converse append the first list with every entry replaced by its other. This closes the first list. It closes the second exactly if the two displayed coordinates agree. Every integer pair occurs, and concatenation adds the pairs. ∎

Consequently the quotient under this experiment is precisely ℤ². It is the coarsest sufficient record. A model can encode it in other ways, but identifying any two different values loses a possible perfect pairing. Even less observation suffices to force the quotient than a comparison of positive versus negative totals.

The actions now descend to

    X(u,v)=(v,u),   Z(u,v)=(u,−v),   W(u,v)=(−u,v),   C(u,v)=(−u,−v).

Thus XZ=−ZX, with the minus sign obtained by pairing off opposites. This is a genuine integral representation. An exact decoder for this experiment must distinguish the values, regardless of its data format. If at most m entries are allowed in total before the query, there are 1+2m(m+1) different records, by counting the 4j points at each positive taxicab radius j. The distinguishing appendices also have length at most m.

**Where the construction changes.** A single such list has two signed coordinates. Four signed coordinates require four separately addressable channels of opposition. One construction uses a term as an address and a pair of occurrences as a payload. Hold the address fixed and pair equality payloads against difference payloads. The same proof yields ℤ⁴. Identifying this system with one unaddressed list would give an incorrect dimension count. Under a per-address bound m the exact count is (2m+1)⁴.

## 4  A finite test that forces reversibility

Here is a separate derivation on those four channels. It starts with a count already present in the pairing notes and drops the earlier assumption of reversible redistribution.

Take the six two-element subsets e of the four addresses. On e,f measure |e minus f|. The unique rational biadditive extension to their indicator vectors is

    B(v,w) = (Σv)(Σw)/2 − v·w.

Substitution proves the value on pairs. The indicators span since 2eᵢ=χᵢⱼ+χᵢₖ−χⱼₖ. Equivalently count with double weight to keep everything integral. Write

    t=a+b+c+d,  x=a+b−c−d,  y=a−b+c−d,  z=a−b−c+d.
    Q=t²−x²−y²−z²=4B(v,v).

The six original pairs are the six zero directions (1,±eᵢ) in these coordinates, up to scale. A zero direction here means a nonzero vector of Q-value zero. The expression is the extension of a specific missing-member count. Counting shared members instead would give the positive dot product.

**Two-round rigidity theorem.** Let a collection of additive integer updates contain a mixer M that carries some original pair to a zero direction with at least two nonzero spatial coordinates. Allow arbitrary address renamings between rounds. Suppose every original pair still has zero self-count after one update or any two updates with an intervening renaming. For each update T, exactly one of the following occurs.

1. The image is contained in a single null line, including possibly the zero image.
2. There is a positive rational c with Q(Tv)=c Q(v) for every v. In particular T is invertible over the rationals, and an integer reverse exists up to common positive replication.

Conversely both kinds preserve zero self-count for every finite continuation of such updates and renamings. Thus a device that can emit even two linearly independent outputs is in the second case. This result allows arbitrary mixing of coordinates in T.

*Proof.* Extend the additive maps rationally, using the invertible contrast matrix to change coordinates. The quadratic polynomial Q∘T vanishes on each (1,±eᵢ). Subtraction kills its three time-space coefficients. Addition makes its three spatial diagonal coefficients the negative of the time coefficient. Hence

    Q(Tv) = c Q(v) + hxy + ixz + jyz.

Apply this to the mixed output of M, permuting axes so x and y are nonzero. Address permutations realize every spatial permutation and every simultaneous reversal of two coordinate signs. The second-round equations hold for all these images. Add the equation at (x,y,z) to that at (−x,−y,z). Only 2hxy survives, so h=0. Permute the two nonzero entries into the other two positions to obtain i=j=0.

If c=0, polarization makes the image totally isotropic. Two nonzero orthogonal null vectors must be proportional, by equality in the ordinary three-coordinate Cauchy inequality after division by their time coordinates. If c≠0 the polarized identity gives a nonsingular map. A negative c would supply a three-dimensional positive space for Q, impossible since every two-plane meets t=0 nontrivially. Clear denominators in T⁻¹. The converse follows by multiplication of the scale factors. ∎

The rank exception is real. Sending every record to its total times one fixed pair preserves all the required zeros and forgets everything else. Without a mixer one may fold two spatial axes together, sending each of the three basis axes to a possibly repeated basis axis and fixing time. Every tested ray remains a tested ray through any word. These two counterexamples locate the assumptions.

An integral reverse is a mathematical operation. The theorem does not place that operation on a particular device's menu. The next example supplies the reverse using the very same count rule.

## 5  One round can lie

Group the addresses as (a,b) and (c,d). Use coordinates p=a+b, q=c+d, r=a−b, s=c−d. The doubled self-count is 2pq−r²−s². Suppose an update multiplies these four quantities individually by A,B,C,D, respectively. Here C denotes a number. No equality of the two difference gains is stipulated.

A pair crossing the partition has p=q=1 and r,s=±1. The one- and two-round equations are

    2AB=C²+D²,      2A²B²=C⁴+D⁴.

Their difference after completing squares gives (C²−AB)²+(D²−AB)²=0. Thus both squares equal AB. For positive gains the split weights agree, and interchanging the two total gains undoes the operation up to replication AB. The integer assignment (5,1,1,3) passes all six original pairs in one round. Its second-round doubled self-count on a crossing pair is 50−82=−32. Even the first-round coefficients are integral on raw counts because the parities match.

**A concrete mixer from counting.** A slot held to a specified value has one filling. An open slot has two. Arrange the totals on the diagonal and the two differences off the diagonal. Replicate by the numbers of independent row and column fillings. The factors are 1,4,2,2 in p,q,r,s order. Recombine by sum and difference without dividing. This gives

    U(a,b,c,d) = (3a−b, 3b−a, 6c+2d, 2c+6d).
    (t,x,y,z) ↦ (5t−3x, 5x−3t, 4y, 4z).

The mixed pair (1,0,1,0) becomes (3,−1,6,2) with contrasts (10,−6,8,0). Interchanging held and open in the next round returns 16 copies. For general counts m,n a symmetric count f with f(m,m)=m² and f(mp,nq)=f(m,n)f(p,q) must be mn. Pair (m,n) with (n,m) to obtain f(m,n)²=(mn)². These properties express independent Cartesian composition. Correlated choices need not obey them.

## 6  Finite continuation from a local question

Ask only whether a record belongs to **some** class P such that every member passes the present total test t≥0 and every allowed single move takes members to members. Every member then passes every finite word, by induction. Conversely the records passing all finite words form such a class, by prepending one letter. This proves equivalence without choosing a time horizon or assuming a maximal physical state space.

For U and address permutations the answer is exactly

    t ≥ 0  and  x²+y²+z² ≤ t².

Indeed U multiplies Q by 16 and preserves the future half of the cone. Outside it with t≥0 put Δ=x²+y²+z²−t²>0. For analysis normalize U by four so Δ stays fixed. Use an address permutation to make x the largest absolute spatial component and positive. Then x≥√((t²+Δ)/3). While t>0 the new total is less than ρt with ρ=(5−√3)/4<1. Once 5t<√(3Δ) the next total is negative. These are finite integer witnesses after clearing the powers of four.

**How far can a failure hide?** Count updates, assigning zero cost to renaming. On raw integer records of maximum absolute entry ≤m, the worst shortest rejection length outside the cone is Θ(log(m+1)). The preceding geometric descent proves the upper bound since Δ≥1 and t≤4m. For the lower bound use (m,m−1,0,0) with contrasts (t,t,1,1), t=2m−1 and Δ=2. A normalized word with k updates has time row (α,b) with α²−‖b‖²=1, α≥1 and α≤2ᵏ. The last bound follows since each normalized move has Euclidean operator norm 2. Rejection would require αt<‖b‖√(t²+2), hence t²<2(α²−1). This requires k>log₂(t/√2). No fixed depth implements the local admission question for unbounded inputs.

## 7  What is inevitable

The four terms and their substitutions are available in every inhabited model of the exchange law. The negative sign is the unique cancellation action on the exact perfect-completion quotient. The local admission test forces all finite continuations for whichever moves it includes. Two-round preservation of pair zeros forces the stated reversibility dichotomy. Each implication identifies its input.

A law on one unary operation cannot require a physical apparatus to build lists, distinguish four addresses, preserve missing-member counts, accept a sign as future, or offer any particular transition. Keep the two-element model and provide only the identity operation on records. Then (3,1,1,−1) always passes the total test. Add the counted update and renamings. Its totals can go 4,8,−8. These expansions agree on every statement in the original language. The extra availability is therefore independent. Even assuming the moves, the singleton zero class is stable. The admission question asks what *can* be admitted.

The same reasoning distinguishes the existence of a model from an algorithm for recognizing realizations. Since Boolean negation explicitly realizes the axiom, for any closed assertion H independent of the new symbols, “every model of the law implies H” entails H by substitution, and conversely. An equivalence for a particular recognition algorithm and P=NP cannot decide that equality by this substitution.

## Proof status and sources

- [Minimal.lean](new/Minimal.lean) checks the weakest involution criterion and the exact condition for the inequality interpretation.
- [FourNames.lean](new/FourNames.lean) checks the exhaustive classification, meaning table, separate exchanges, composition, charged relation, noncommutation and square using Std.
- [CountsCore.lean](new/CountsCore.lean) checks the unary term obstruction, padded nonnegative comparison variant, reconstruction by four tests, and the local-to-finite equivalence. [Completion.lean](new/Completion.lean) checks the exact balance quotient, all integer values, the induced actions and necessity for arbitrary memory formats. The bounded count in §3 is a written argument.
- [TwoRounds.lean](new/TwoRounds.lean) checks the two independent split gains, one-round counterexample and reverse identity. [Orbit.lean](new/Orbit.lean) checks the polynomial reduction and isolation of all cross terms in the general theorem. The linear extension, rank dichotomy and generation by permutations are written arguments.
- [Redistribution.lean](new/Redistribution.lean) includes the earlier PairGeometry proof, the product law, 16-fold recovery and exact admission equivalence for the raw operations. The logarithmic horizon theorem is a written result.
- [Earlier four-label analysis](corpus/notes/01a266e7/pair-geometry/Four-label-geometry.md), [missing-member pairing construction](corpus/notes/01a2673d/pairings/Reconciliation.md), [earlier distinction coding](corpus/local/otherness/Rules.lean) and [exchange correction](corpus/local/otherness/Exchanges.lean) supply the underlying comparisons. [The evening proof index](Ledger.html) links the wider conclusions and their extra hypotheses.

These are derivations and source checks. No claim of publication priority is made.
