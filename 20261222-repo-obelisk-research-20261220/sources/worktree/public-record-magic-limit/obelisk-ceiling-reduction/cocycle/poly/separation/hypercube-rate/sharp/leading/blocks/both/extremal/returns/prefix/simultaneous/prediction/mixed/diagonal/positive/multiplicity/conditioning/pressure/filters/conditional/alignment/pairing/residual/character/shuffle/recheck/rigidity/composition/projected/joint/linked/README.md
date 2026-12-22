# Overlapping stars in the powered signing law

**Result.** A physical powered state must carry a four-letter correction of order at least $1/r$ within a bounded neighborhood. Its coefficient has lower limit at least $1/[e(e+2)]$. Full conditional positivity and exact overlap identities alone can simulate a formal squared value tending to 1 on every set covered by a growing number of stars. The simulation fails powered stationarity. **The unrestricted $1/e$ upper bound and existence of a genuine advantage remain open.**

[Interactive explorer](index.html) · [Vector figure](figure.svg) · [Powered proof](Proof.md) · [Counterexample and thresholds](Obstruction.md) · [Audit](audit.txt)

![Signed balance, conditional negativity and the two widths](figure.png)

## 1. What the record forced

At $h=N\lceil\log r\rceil$, take the direct sum of the signed physical Hamiltonians H, with $N=r2^{r-1}$, and weight by $H^{2h}/\mathrm{Tr}(H^{2h})$. This keeps both the signing masses and conditional state of the [joint experiment](../Proof.md). The target is $J=\phi((\sqrt r H/N)^2)$. The earlier concentration argument gives $J=B_r^2+o(1)$ for the unrestricted normalized norm.

For a and c conflicting and b commuting with both, cycling the trace forces
$$
 p_{cb}-p_{ab}=L_{abc}=\sum_g \phi(D_gD_cD_aD_b)
$$
over g outside the triple conflicting with an odd number of its letters. The same statement holds within any event on the original signing, with every signed letter retained. In particular the sum uses the **same state** as the two conditional pair readings. Let $D_6$ be the largest absolute such sum for site diameter at most six. [The radius-six argument](Proof.md#4-stronger-result-on-radius-six) gives for odd $r\ge17$
$$
 \frac{J^2}{1+2J}\le(r+280)D_6+3605/r,
 \qquad \liminf rD_6\ge\frac1{e(e+2)}=0.07796894\ldots.
$$
The finite remainder is large. The limit is the useful assertion. The lower bound is on a **sum**, with no claim about any one summand.

At $r=3,h=24$, [integer verification](checks.txt) reconstructs all 4,096 physical Walsh coefficients from $H_\sigma^{24\,*}H_\sigma^{24}$ using gauge conjugacy. It checks 1,408 conditional matrices across the 28 pairs of vertex stars and 2,748 overlap agreements. Positivity follows by explicit sums of squares. Of 240 eligible triples, 192 have a nonzero correction. The largest absolute difference is 0.30049660 to eight decimals. [All numerators](ledger.json) are exact. The small cube tests the identity, outside the dimension range of the asymptotic estimate.

## 2. What it did NOT force

[The constructed family](Obstruction.md) uses a random projection of directions and a shared orientation. Every small displayed event has a positive physical matrix. Intersections agree by summing out signs. It even reproduces the form of the previous random-panel experiment with hypothetical normalized bias 1. It cannot extend to a global physical state. Its prior is uniform and its powered commutator is wrong. No eigenvalue or physical advantage can be inferred from its formal $J_*\to1$.

| Test on that family | Guaranteed pass | Explicit failure |
|---|---|---|
| Conditional positivity for arbitrary physical effects | $4tk^2\le1$ | $q\binom k2>1$ |
| Unconditional Gram of individual signed letters and identity | $2tk\le1$ for $t\le1/4$ | two groups of $O(\sqrt r)$ stars |
| Unconditional signed-word commutators | lengths 0, 1 and 2 | length 3 |

Here k counts covering stars, $t\sim2/\sqrt r$ and $q\sim1/\sqrt r$. At $r=1{,}050{,}625$ the full test passes through 11 and fails by 46. The linear test passes through 256 and fails by 2,052. These are evaluated bounds on one explicit construction. [Exact table](scale.json) · [Threshold checks](stress.txt).

## 3. Exact minimum repair

For the elementary selection gate, retaining two conflict bits merges 000 and 001 when the last bit is omitted. The target parity differs. One extra binary symbol suffices and is necessary. Once all three bits are present, XOR costs zero change gates. For the particular imitation, the first failing commutator has length three and inspects moments through degree four. General completion requires additional constraints. No optimal width for all possible tables is claimed.

### Executable language and proof boundary

The [32 definitions and resource conventions](../Dictionary.md), [source hierarchy](../Grounding.md), [current runtime dictionary](dict.json), [source hashes](sources.tsv), [canon search](canon.txt) and [parsed receipts](bridge.txt) identify the exact language used. Its ordered tokens are

    model port line case word bit read compare
    other change branch turn braid produce witness compose
    compile enact covers force switch perp cancel derive
    reuse reversible build encode decide perp_inf prove refute

The conformance suite and prior mathematical programs together exercise all 32 tokens. The new calculations use the following subsets.

| Case, available readings and target | Execution and verification |
|---|---|
| Three conflict bits to commutator support | [Commute.obl](Commute.obl) uses other, refutes covers on two bits, proves derive and build at cost zero. |
| Six-coordinate endpoint masks to the three exchanges | [Exchange.obl](Exchange.obl) computes all 27 incidences by other and change. [Six forced outputs](exchange.txt) check edges and conflicts. |
| Ordered words to physical signs | [Transport.obl](Transport.obl) enacts 1,824 word products including the two pivot terms per triple. [check.py](check.py) verifies each phase and sums using [Column](Column.obl) and [Carry](Carry.obl). |
| Projection to active class, then signed witness | [Slice.obl](Slice.obl) checks the Boolean gate and [Clique.obl](Clique.obl) compares exact cleared integers in 60 cases. |
| Collision, sign and effect probabilities | [Core replay](native/linked.out.json) checks finite repair, selected physical products and two diagonal two-outcome encodings of the pair probabilities. Local recovery checks alphabet size. [Physical state replay](native/jointstate.out.json) and independent full matrices supplement those scalar encodings. |

Python supplies enumeration, addressing, exact integers, geometry and matrix reconstruction. The .obl judgments concern finite displayed cases. Lean 4.36.0 single-file runs use the existing artifacts, one thread, warnings as errors, standard axioms only and no native decision shortcut. [Probe](Probe.lean) contains the recovery, ring and scalar steps. [Power](Power.lean) proves stationarity from cyclicity and the entire finite signed sum. [Radius](Radius.lean) checks the weighted Gram inequality, error bootstrap and maximum bound. [Scale](Scale.lean) checks covariance compression and related estimates. The 32 axiom reports include two imported declarations. This count is incidental to the size of the language. The cube geometry, physical construction and limits are written proofs with [finite geometry tests](geometry.txt).

Run `bash verify.sh` here with the existing local tools and NumPy to reproduce the components. [Browser logic tests](browsercheck.txt) exercise all triples and threshold crossings with a simulated DOM. The figure uses actual signed contributions, base-two axes and evaluated formulas.

## 4. Next foundational reduction

Keep the three **signed** differences $S,V_0,U_0$ in [equation (4)](Proof.md#4-stronger-result-on-radius-six). Put
$$
 Q=\frac{J^2S+(1+J)^2V_0+2J(1+J)U_0}{(1+2J)^2}.
$$
The calculation forces $Q+40K+4/(r-1)\ge J^2/(1+2J)$, where K measures local off-diagonal pair correlations. Thus, along any putative advantage subsequence with $K=o(1)$, Q must exceed $1/[e(e+2)]$ by a fixed positive amount. A proof using this test needs a converse on Q and control of the large-K case. The next target is the joint signed sum for these three exchanges under the same trace weights. Bounding each term in absolute value loses their relative signs. The local counterexample explains why positivity at small widths alone cannot provide the converse.
