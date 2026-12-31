# Report 12 · Can exclusion choose its own repair?

[Verification and sources](README.md) · [Interactive atlas](atlas.html) · [Figures and exact inputs](README.md#visual-atlas) · [Report 11 criterion](../pure/LEAKAGE.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/ff4b1b757e892e8b05d029b78821357d6f95a962)

**The general implication remains open.** Under $D_m$, repairing even one specified program on a family where the prevailing colour is printed into the construction already has the full strength of deterministic dense search. Conversely, if one implementation meets Report 11's uniform criterion on all the required sources, then **every** implementation can be repaired by an efficiently invertible change of prefix coordinates. A single affine equation suffices after the change, with no exceptions at large arities.

## 1. What the solver is allowed to do

Fix $m\ge1$. A deterministic polynomial-time $D_m$ program must exclude one wrong colour on a circuit with $m+1$ colours, at least half the tapes enabled and every enabled output identical. It can do anything else on a failed promise. Use Report 11's literal prefix restrictions on a total circuit with predominant colour $c$ and fewer than $2^{\lfloor n^\gamma\rfloor}$ wrong tapes, for fixed rational $0<\gamma<1$. Let $g(x)$ be the program's actual omitted colour on the block with prefix $x$. A leak is $g(x)=c$. Each requires a distinct mixed block. One mixed tape suffices to make a block illegal.

The [missing-dimension argument](../pure/LEAKAGE.md) needs a nonzero polynomial relation drawn from a uniformly supplied polynomial-size dictionary of bounded individual exponents, valid on the leaks after polynomially many deletions. An efficient change of coordinates with efficient inverse is allowed. The relation itself may be unknown. Report 11's adaptive procedure builds disjoint evaluation bases. Sufficiently many complete bases of one omitted colour prove it cannot be the predominant one.

## 2. Why the implementation quantifier matters

[Full theorem and construction](CAPACITY.md) · [Planted family and converse](GRID.md) · [Lean](Capacity.lean)

Given any sparse Boolean circuit $B$, make colour one occur just on its marked prefixes with suffix all zero. Elsewhere the output is zero. Have a fixed wrapper check two suffixes. On disagreement omit zero. On this family it leaks exactly where $B=1$. To extend this wrapper to all inputs, use the hypothesized $D_m$ solver when needed. Even though we know the prevailing answer, a missing dimension on these inputs would give a **verified point outside any such sparse set** by evaluating disjoint bases. The [Report 10 extractor reduction](../guard/ONE.md) turns this into deterministic search on general half-dense circuits. It also gives $\mathrm{prBPP}=\mathrm{prP}$. The obstruction is to synthesizing a representation, even where issuing a correct answer is easy.

Conversely with deterministic dense search, estimate conditional densities and reserve integer capacities down a binary prefix tree. Each level has enough slack to pay for the next rounding. Give marked leaves distinct addresses and use a complementary tree to decode guaranteed free positions. A single involution moves all marks into the first $1/q$ of the prefix cube, where $q$ is the fixed field size. The algorithm can mark **every** sufficiently rare reply class simultaneously. It never needs to know $c$ or certify purity of individual blocks. The extra hypothesis enters exactly at the deterministic estimates. The result is uniform on the printed reply circuit. It is not an assertion that an arbitrary polynomial solver has a common clock with every other solver.

## 3. What legality alone cannot force

[Grid proof](GRID.md#g2-sharp-failure-of-raw-sparse-features) · [Exact control](grid.log) · [Local alternative](native/README.md)

A single family defeats **all** polynomial-size sparse dictionaries in raw coordinates, including syntax-dependent choices with unbounded total degree and polynomial deletions under the required individual exponent bound. The key is a Hamming ball about the all-ones field vector. Vanishing on the whole radius-$t$ ball requires at least $2^{t+1}$ terms. This is exact. A translation immediately repairs that particular example. Thus the raw obstruction and the reversible theorem are compatible.

Predetermined translation lists have an exact worst-case threshold on arbitrary sets. For circuits of a given printed size budget $H$ in the regime of [G4](GRID.md#g4-actual-descriptive-cost-changes-the-threshold), the order becomes $\Theta(H/n)$. The upper bound is nonuniform. A proof of existence of the menu supplies no efficient list constructor. Neither lower bound treats an adaptive reader of all the gates.

A direct positive result needs no density estimation. Group the actual omissions $q$ at a time. Reserve $e=\lfloor(q-2)/(m+1)\rfloor$ slots for each colour. The minimum number of exceptions for this group-preserving univariate method is the sum over groups of the excess of occurrences above $e$, clipped at zero in each group. A polynomial bound for the real colour gives the desired relation. [The native cases](native/fixtures.json) both have four leaks among sixteen prefixes. One has no overflow. The other has one, and demonstrates why the quota hypothesis matters.

## 4. Original language and scope

The [December 21 record](../../PROVENANCE.md) asks about attainable simultaneous labels after a fixed polynomial-time panel. Single-colour exclusion, choice of a prefix, an actual raw seed and a complete tagged CNF witness have different guarantees. A mixed block in the native control has 63 models at one prefix and one at the other. Both extend. An odd count, a common payload and a protected shared product are different judgments. We use the actual [Build and coverage semantics](../../Algorithm.lean), [Force judgments](native/Buckets.obl) and the prior [exclusion contract](../exclusion/PROMISES.md). No rule is added.

The new [algorithm walkthrough, row 88](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06641188c8eb172591ce8343a98ba8f3cc77e10b/algorithm-20261223/ALGORITHM.md) proves a One Bit Witness theorem in the paired binary comparison space. It counts marks detecting the order of every positive pair. Its $m$ is half the comparison dimension. Its detector and preparedness hypotheses supply no polynomial-time prefix capacities or mixed-query answers here. This is a source comparison, separate from our independent compiler checks.

## 5. How much does calling the solver inside another target change?

[Two-level proof](NESTED.md) · [Arithmetic in Lean](Nested.lean) · [Exact controls](obstruction.log)

There is a sharp bound for an oracle model. Fix any rational $0<\gamma<1$. There exist a data oracle $A$, **one fixed** total solution $G_1$ of binary exclusion for $A$-circuits and **one fixed** total solution $G_2$ for circuits with $A,G_1$ gates, together with a unary language $L$, such that

* A single uniform $n$-bit query to the data table (with a tag) gives fewer than $2^{\lfloor n^\gamma\rfloor}$ wrong tapes on input $1^n$.
* With all three oracles, **no** polynomially clocked deterministic machine solves $L$ using a total of $o(n^\gamma/\log(n+2))$ first-level gates embedded in its second-level questions. Direct calls can be polynomially numerous and adaptive.
* **On the same oracles**, one legal second-level question with $O(n^\gamma/\log(n+2))$ embedded gates suffices. Its sampler also puts $L$ in $\mathrm{prZPP}^{A\oplus G_1}$.

The lower bound preserves a possible nonblank parent computation while controlling how many data entries it commits. A child which is blank on every tape can still influence the parent. The proof protects both a set of changes making the requested reply plausible and a set of entries blocking competitors. For the matching upper bound we fill the remaining first-level answers in a particular permitted way. The parent grows a certified homogeneous region from one address by a factor up to $n+1$ per inner gate. The growth test works because of those choices on illegal children. A random translation avoids the locked questions and errors often enough to make the parent legal. Every successful computation certifies more equal entries than the error budget.

This strengthens [Report 11 A5](../pure/ACCESS.md#a5-an-unconditional-limit-for-one-level-of-oracle-calls). The bound concerns the sum of embedded gates, not nesting depth or ordinary computation time. A fixed solution for the preceding level need not solve the problem over the full combined oracle. Neither a relativized counterexample to [Fortnow's implication](https://doi.org/10.1145/3710795.3710799) nor a separation for disclosed Boolean circuits follows. [Li, Pyne and Tell, Theorem 1.15](https://eccc.weizmann.ac.il/report/2024/139/download/) characterize the target equality by certified derandomization. Their extra certification hypothesis is not supplied by mere validity of an exclusion function.

## 6. How tightly should the program pack?

[Proof and assumptions](PRECISION.md) · [Lean](Precision.lean) · [Two printed circuits](tight.json)

The ample space in §2 matters. Let $n=k^2$, $K=2^{k-1}$. Even for the public-answer family of §2, suppose a polynomial compiler works whenever there are at most $K$ leaks. Require an injection into the prefix space sending all but polynomially many leaks into a fixed target of size at most $K+\lfloor K 2^{-\lceil k^\alpha\rceil}\rfloor$, for any fixed rational $0<\alpha\le1$. Allow a polynomial list with one good entry and no guarantee above $K$. **This would imply $\mathrm{PP}=\mathrm{NP}=\mathrm{coNP}$.** The reduction puts both sides of a majority comparison inside the original strict error promise. Above the threshold each candidate has a short, verifiable failure. A tight numerical upper estimate on every instance would even give exact witness counts in FP. Neither guarantee is needed for the one-slice construction.

**Open step.** Can a specific polynomial program for $D_m$ supply usable one-sided capacities on its own wrong replies without already implementing general deterministic approximate counting? The raw grid, fixed translation and limited nested-query lower bounds leave this possibility open.
