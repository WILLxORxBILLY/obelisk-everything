# Signed crossings and live recovery in Boolean DAGs

## Verdict

The signed test **can exceed both proposed thresholds while charging at most one on every single product**. It fails the next test. On 16 inputs the alternating sum over cuts gives **126** for an explicit function of exact cost **8**. Adding just one product to a matching causes the entire jump. The ratio grows exponentially.

Three restrictions on what can work survived.

1. Signed prices on one tree of cuts have an n/2 ceiling, even with only a one-sided upper budget.
2. A real polynomial of degree at most seven in the signed truth values, invariant under free affine output changes and with unit increments in every prior circuit, has range at most 24/5. Eight-point cube tests evade the averaging argument but give 216 on a two-AND DAG.
3. For all translations as continuations, the **entire future-collision relation**, including the actual pairs that collide, is reproducible in exactly ⌈d/2⌉ ANDs, with d≤n. Even giving a charge the entire probe-selection search under all future unions cannot distinguish this representative if its input consists only of those conflicts. The corresponding joint prefix partitions admit at most n strict refinements.

These are barriers for specified classes. No superlinear Boolean lower bound follows. No variable elimination is used. [Reproduction and sources](README.md) · [Circuit witnesses](witnesses/) · [Native receipts](native/batches.json)

## 1. Exact compilation and the added observations

Let χ_f(x)=(−1)^f(x). An unrestricted circuit can be listed as gates gᵢ=LᵢRᵢ with affine masks in the inputs and *all* earlier results, followed by an affine output. The masks may share arbitrary subexpressions and refer to the same gate repeatedly. With W(x,z,p)=i^p X^x Z^z, the frozen multiplication is

    W(x,z,p)W(a,b,q) = W(x⊕a,z⊕b,p+q+2(z·a) mod 4).

In one cell Z^L X^R has phase 2LR, and X^R Z^L has phase zero. Their commutator is (−1)^(LR) I. Feed the extracted high phase bit forward, once, as gᵢ. Multiplication of signs is XOR. This is exactly one **scalar crossing** per AND in both directions, allowing free affine operations, phase-bit readout and reuse. An entire vector dot product is not one scalar crossing. Repeated normalization with feedback is essential. A single flat word with purely affine controls can accumulate only a quadratic sign.

The frozen Boolean operator calls Exchange.crossing directly. [kernel.py](kernel.py) tests the four word commutators, compiles every mask into Boolean gates, and compares every intermediate product and final bit with [cases.py](cases.py). All assignments are covered. The signed multiplication and crossing are native. Which records to observe and how to turn them into triples are modeling choices below. The kernel supplies no universal conversion from detector dimension, probe count or determinant to an AND bill.

**Geometry.** Use depths x=1−h and y=r. The two setpoint tests impose x,y∈[0,1]. A cell additionally needs 0<x≤y. With a=1/2 and b=3/4, the strict cell (a,b) swaps to (b,a) in the strict interior. Swapping a diagonal pair leaves it fixed. The remainder form has 4 det M=x²−y². Its determinant is zero at the diagonal pairs and ∓5/64 at those two strict points. In a record triple, exactly one radial depth equals b and exactly one vertical depth equals a. The two exceptional positions may coincide. Across all rows the respective exceptional names form exact covers R,V. Hence the minimum positive determinant sum, counted once per name, is (5/64) min |R∩V|. The signed row sum is always −5/64. With R fixed, a disjoint V exists exactly when the remaining two names per row form a bipartite graph. Joint minimization changes both covers.

**Recovery.** For reading R₀ and target T, each equal-reading pair with unequal targets must be separated. Probes give sets of separators for these pairs. A selection succeeds exactly when it hits every set. After removing duplicates and strict supersets, the unresolved sets are precisely the memory for arbitrary future additions. To distinguish two different memories add the complement of one differing minimal set. This is the isolate argument in ObeliskSearch.memory_iff. It concerns the selection search. Input translations form a separate continuation system. We compute both.

## 2. Signed cut prices

Write R_f(S)=log₂ rank over the reals of the sign matrix of f across S and its complement. Multiplying rows or columns by signs leaves it unchanged. For a quadratic, removing within-side terms leaves characters, so R is the binary rank of the crossing polar block. Rank calculations are exact. The decimal logs in [signed.json](signed.json) are for display. The integer rank histogram with signed multiplicities specifies each alternating score exactly.

### A calibrated exponential false positive

Consider

    A(f) = (1/2) | Σ_{S⊆[n]} (−1)^|S| R_f(S) |.

A product of two affine forms labels each coordinate by its two coefficients. An unused coordinate makes the sum cancel. Group the rest into the three nonzero binary types. On each side the crossing pairing is the alternating form on the span of its types. Rank is the lesser of the two dimensions except for equal one-dimensional spans, which give zero. For a type occurring m>0 times, its signed multiplicities for left only, right only, and both are (−1)^m, 1, and −1−(−1)^m. For m=0 there is only the absent option. The 27 cases of absent, odd, or positive even multiplicity per type give twice the oriented score in {−2,0,2}. This proof is finite for every n. The complete table is in [signed.json](signed.json) under types. Constants in the operands only add affine terms.

For m≥2 take

    fₘ(x,y) = ⊕_{i≠j} xᵢ yⱼ = (⊕ xᵢ)(⊕ yⱼ) ⊕ (⊕ xᵢyᵢ).

The matrix J+I has rank m for even m and m−1 for odd m over F₂, by solving v=(Σv)1. This is the exact AND cost by quadratic rank. For a cut, write A for the x indices on the left and B for the y indices on the right. The two cross blocks are (J+I)[A,B] and its complementary counterpart. They contribute equally in the alternating sum. With i=|A∩B|, the rank of the first is

    i + [A∖B and B∖A both nonempty] − [A=B and i odd].

Indeed the common square is J+I. An extra row and column of ones give i+1 pivots by subtraction. If only one side has extras it supplies any missing pivot in the common square. With neither extra use the rank just computed. Under weights (−1)^(|A|+|B|), the i term sums to zero. The middle indicator sums to 2^m−2 by inclusion-exclusion on A⊆B and B⊆A, and the last sums to 2^(m−1). The shift from B to its complement only supplies a global sign. Thus

    A(fₘ) = 2^(m−1) − 2.

The matching alone has A=0 for m≥2 because each summand of its cut rank depends on just two coordinates. Its transition to fₘ costs one extra AND. For even m the sign of the oriented sum is positive, so dropping the absolute value does not rescue this linear signed combination. See [12 inputs](witnesses/crown6.json) and [16 inputs](witnesses/crown8.json).

### A ceiling for arbitrary signed prices on one tree

Take any binary tree with inputs as leaves and arbitrary real edge prices wₑ. Each edge induces a cut. Suppose only that ΣwₑR(Sₑ)≤1 on every product. Testing xᵢxⱼ bounds the price of each leaf-to-leaf path by one. At every trivalent vertex the three nonnegative log ranks satisfy triangle inequalities. Indeed the tensor lies in the product of its two minimal supporting subspaces on any two branches tensored with the remaining space. Its rank across their union is at most the product of their dimensions. Suppress a degree-two root by adding its prices.

For incident loads a,b,c route (a+b−c)/2 between the first two branches and the analogous amounts between each other pair. All amounts are nonnegative. Split flows as needed across each edge. In a finite tree a path that never backtracks ends at leaves, giving a fractional path decomposition of all loads. Total path mass is half the sum of leaf loads, at most n/2. Each path has price at most one, proving the ceiling **even with negative prices**. The tree may be selected after seeing the function if each candidate weighting obeys its own universal budget. This proof does not extend to arbitrary mutually crossing cuts.

Path calibration alone is insufficient for soundness. The balanced-tree example in [signed.py](signed.py) gives magnitude 2 on broadcast8 after absolute path normalization. The stronger normalization in gate_budget maximizes the signed total over all one-product assignments, with both orientations. Its state records inside and outside type sets. It tries every pair of child sets whose union is the inside set, passing the sibling union outside to each child. Leaves admit at most one type. This normalized experiment has only the capacity guarantee above. It is not asserted to lower-bound arbitrary circuits.

## 3. Signed moments with live backgrounds

Represent a charge P by a multilinear real polynomial in the signs χ(x), one sign per full input. Its degree counts distinct **evaluations** in a correlation, unrelated to Boolean ANF degree. Arbitrary signed weights and fixed linear Walsh changes of basis are allowed. Assume

- free affine outputs do not change P,
- for every f and every affine product uv, P(f⊕uv)−P(f)≤1.

The second test is necessary for a terminal score billed by increments on every circuit. It is stronger than simply being a lower bound. Any f can be the previous output, and the move reverses itself, so the absolute increment is ≤1.

**Theorem.** If the evaluation degree is at most seven, the range of P is at most 24/5. For degree at most four it is at most 8/3.

**Proof.** Write χ_S=∏_{x∈S}χ(x). Affine invariance and uniqueness of multilinear expansion leave only even sets whose XOR is zero. Distinct two-point sets cannot occur. A surviving nonconstant term therefore has four or six points. Average the move over independent uniform affine forms u,v and call the operator T. With columns zₓ=(1,x) and Z the matrix of these columns for S, the eigenvalue on χ_S is

    E_{a,b} (−1)^(aᵀZZᵀb) = 2^(−rank₂(ZZᵀ)).

For four points rank Z=3. For six it is 5. Indeed six points need affine dimension at least three. In dimension three their complement in the eight-point flat is two distinct points, contradicting zero XOR. The all-ones relation bounds the dimension above by four. In both cases ker Z is generated by the all-ones vector, itself in the row space. Hence rank ZZᵀ is |S|−2. The two eigenvalues are 1/4 and 1/16.

Write C for the constant coefficient and Δ=(I−T)P. Then

    P−C = (44 Δ + 64 TΔ)/45.

Check separately on the two eigenvalues. Both Δ and TΔ have sup norm at most one, giving |P−C|≤12/5. With only four-point terms the factor is 4/3. This argument includes signed purity combinations before logarithms. It makes no claim about nonlinear postprocessing such as logarithms, optimization over prices, or unrestricted adaptive state.

**First obstruction.** On an affine three-cube ZZᵀ=0, so a product cannot change its eight-sign correlation. Average the indicator of odd XOR over all basepoints for each coordinate triple, then sum these averages. This score vanishes on every quadratic, even after adding a product of raw affine forms to any history. But the product of three parities on disjoint blocks of six needs just two gates and scores 6³=216. The final gate consumes an earlier nonlinear wire. [moments.py](moments.py) checks this, the four- and six-point eigenvalues, and every fixture. The degree-seven theorem concerns the polynomial class, not all phase functionals.

A conventional surviving Walsh bound is log₂‖χ_f‖₁ in the normalized Fourier basis. Take the maximum norm over signs of all affine combinations of available wires. A new product multiplies this maximum by at most two, by expanding its sign as (1+χ_u+χ_v−χ_{u⊕v})/2 and absorbing the previous combination into each term. The initial maximum is one. Parseval and Cauchy–Schwarz cap the log by n/2. In fact it is at most d/2 below because the support lies in a d-flat.

## 4. Full-evaluation continuation repair

### Which memory?

At x observe the vector of first differences f(x+eᵢ)⊕f(x), with every coordinate flip an allowed action. Two inputs agree under all future actions exactly when their translated truth tables agree up to overall sign. Indeed equality of every translated gradient makes the difference constant along every hypercube edge. Equivalently use the target

    T_f(x)(t) = f(x+t) ⊕ f(x)     for every t in F₂ⁿ.

With L={h : f(z+h)⊕f(z) is constant in z}, the target fibres are cosets of L. For literal translated values with no sign removed use L₀={h : f(z+h)=f(z) for every z}. Let Ω be the nonzero Fourier support of χ_f, choose ω₀∈Ω and put B=span{ω⊕ω₀ : ω∈Ω}, d=dim B. Fourier inversion gives

    L = B^⊥,       L₀ = (B + span{ω₀})^⊥.

Translation multiplies each nonzero coefficient by its character, so the translated phase is a scalar multiple exactly when these multipliers agree. This uses the full Boolean truth function. [live.py](live.py) also verifies f(x)=ω₀·x ⊕ g(Bx) pointwise, using a basis as the rows of B. Free affine changes preserve B.

### Exact barrier for the entire conflict relation

Each AND has two masks on the original inputs in addition to its dependencies on previous gates. All paid results factor through the ≤2s raw linear forms. The free output bypass only translates the Fourier support. Thus d≤2s.

**Conversely the entire pair (L,L₀) is reproducible at cost ⌈d/2⌉.** Take independent coordinates b₁,…,b_d from B. For even d use the XOR of disjoint pair products. For odd d≥3 use one product of three, then pair the rest. Every nonzero translation in these coordinates gives a nonconstant derivative. A shifted cubic has nonzero quadratic difference in any nonzero direction, and nonzero pair directions give nonzero linear differences on disjoint coordinates. Add ω₀·x to set the raw periods correctly. The empty case is affine and d=1 is impossible because a one-bit function is affine. The preceding bound proves optimality for this pair of partitions.

This matches **labelled input pairs**, not just the number of classes. Fix any collection of prior readings R, including overlapping input cuts, and any probe library of functions on the original inputs. The conflicts R(x)=R(y), T_f(x)≠T_f(y) are identical for the representative. So are all separator sets, the full success truth table of probe selections, its equivalence under every future union, and the transition system on input classes under translations. Any sound charge factoring solely through these data is at most ⌈d/2⌉. The same holds if one chooses the readings adaptively from those data. It need not hold if the library or choice sees the actual target labels, restricted continuation subsets before taking equivalence, the initial gradient partition, or internal nonlinear gates. Those can encode additional information.

In particular, an n-bit directional disperser whose every nonzero derivative is nonconstant has d=n. The same holds for the directed Hamiltonian parity polynomial on loopless arcs for m≥3. In any nonzero shift, the degree m−1 part of the derivative retains a path obtained by deleting a shifted edge from a Hamiltonian cycle. That directed path has a unique closing edge and occurs once. Every arc belongs to a cycle. Thus the full collision relation is already realized by an inner product of cost m(m−1)/2. With self-loops present the loop variables are ignored. This is a bound on what the charge can certify about HC, not an upper bound on HC itself.

### Probe searches and two-sided geometry

Use a constant initial reading and all nonzero parities of the d quotient coordinates as repair probes. A selection works iff its span is the full dual space. The minimum is d. Two selections have identical success under every future union iff they span the same subspace. To separate distinct spans choose a hyperplane containing one but missing a vector of the other and add its basis. Equivalently the minimal conflict sets are the parities nonzero on each nonzero quotient difference. They have equal cardinality and are distinct, so memory_iff applies. The number of states is

    M(d) = Σ_{k=0}^d ∏_{j=0}^{k−1} (2^d−2^j)/(2^k−2^j).

This counts subspaces by ordered bases. Already log₂ M(d)≥⌊d²/4⌋ by graphs of linear maps between complementary halves. The calibrated score log₅ M(d) equals one on a nonaffine product but grows quadratically on matchings. With basis probes only, every one is mandatory and there are 2^d states. With original coordinate probes only, every coordinate appearing in B is mandatory. The 18-input broadcast has 18 such coordinates and costs one AND. Free affine preprocessing radically changes the library.

For a **specific two-sided encoding**, give each distinct target class a name. For every unequal pair i,j require the native ordinary record on (i,j,pᵢⱼ), with a new private name. This is the graph-edge construction in PhaseFold and the native reduction. It adds incidence constraints explicitly. Let M=2^d. In a single exact cover, the selected class vertices form an independent set in K_M, hence there is at most one. All private names are then forced. For two covers, every edge missing both chosen vertices forces an overlapping private name. Choosing two distinct vertices attains

    D = binom(M−2,2) for M≥2, with D=0 for the trivial singleton.

The positive determinant minimum is 5D/64. Without quotienting, the graph is complete multipartite with equal part size 2^(n−d). Each independent set lies in one part. Taking two entire distinct parts minimizes overlap and multiplies D by 2^(2(n−d)). Thus even deduplication matters. The quotient version gives one on a nonaffine product, yet [matching18](witnesses/matching18.json) costs nine with D=34,359,083,011. The signed row totals cannot respond to the repair at all. The determinant identity remains true. Its normalization as an AND bill fails.

[cone.py](cone.py) exhausts every pair of covers on K₂ through K₈, checks the fixed-side criterion by graph traversal, and evaluates the determinant with rational arithmetic. It separately counts all-cell configurations on K₂ through K₅ with a Python transcription of the two-bit incidence fold. Each node keeps the two XOR syndromes on crossing rows, checks outside span membership and nonzero joint coverage, and combines equal signatures by adding counts. [cone.json](cone.json) records the rows and minimizing assignments. Larger values use the proven formula, without materializing the complete graph.

### Monitoring every paid prefix

There is also a barrier before the final readout. Retain all previously paid wires as a vector, with a separate constant sign ambiguity on each component. In an irredundant DAG the joint space B after i gates is exactly the span of the raw input masks of the first i gates. Irredundancy here only requires that neither operand is constant and the two do not differ by a constant as functions. Otherwise that product can be obtained affinely.

For the induction, every translation in the old joint L fixes all earlier paid wires exactly, initially vacuously. It therefore changes the next two operands by constants a,b given by their raw masks. The product difference is aR⊕bL_operand⊕ab. By irredundancy this is constant only for a=b=0, in which case it vanishes. Thus the next joint period space intersects the old one with the two kernels. This also proves the inductive exact-fix assertion.

The joint partition makes at most n strict changes. Moreover its **sequence with repeated consecutive entries suppressed** can itself be reproduced with one product per strict change. Use two newly independent raw forms for a jump of two, or one fresh form times an old nonzero form for a jump of one. The first strict jump must be two. This reproduces the joint partition history, not the designated output. Gate positions, individual wire labels and repeated entries are not preserved. In the [balanced eight-bit conjunction](witnesses/balanced_clause8.json) the sequence is 2,4,6,8,8,8,8. The last three gates make zero change and the exact minimum is seven. [flags.py](flags.py) checks each prefix via separate full Walsh transforms of its paid outputs against the mask-span prediction.

## 5. Wall B and the adversarial ledger

The H fixtures use one block parity per vertex and one affine equality per edge bit. The q=k+ℓ binom(k,2) linear parts are independent by testing the zero and unit labels in each block. In these coordinates H is a point indicator on q bits. Its cost is q−1 by degree and a product chain. For q≥2 its normalized continuation dimension is q. Its Walsh support has size 2^q and normalized Fourier ℓ₁ norm 3−2^(2−q), obtained by flipping one entry of the constant sign. The repair bound ⌈q/2⌉ respects the cheap construction. The determinant and full parity-search state charges grow too quickly as q increases.

For the signed cut calculation write H=[Ax+By=c] across a split with full joint row rank q. Put a=rank A, b=rank B, h=a+b−q. The attainable shared syndromes form a translated intersection of size m=2^h. Removing duplicate rows and columns leaves an all-ones matrix with a matching of m entries flipped, plus an extra all-ones row if a>h and column if b>h. The rank is m+1 with both extras, m with just one, and m with neither except that m=2 gives rank one. This gives every H cut using full evaluations. It also applies to the three-parity and conjunction controls.

| Saved case | Exact ANDs | Alternating A | Odd three-cubes, summed mean | d | D on quotient |
|---|---:|---:|---:|---:|---:|
| [broadcast18](witnesses/broadcast18.json) | 1 | 1 | 0 | 2 | 1 |
| [broadcast8](witnesses/broadcast8.json) | 1 | 1 | 0 | 2 | 1 |
| [matching18](witnesses/matching18.json) | 9 | 0 | 0 | 18 | 34,359,083,011 |
| [reused](witnesses/reused.json) | 2 | 1.340 | 4 | 4 | 91 |
| [disjoint](witnesses/disjoint.json) | 2 | 0.170 | 3 | 4 | 91 |
| [graph_2_3](witnesses/graph_2_3.json) | 4 | 88.451 | 140 | 5 | 435 |
| [graph_3_1](witnesses/graph_3_1.json) | 5 | 23.840 | 27.5 | 6 | 1,891 |
| [HC₃](witnesses/hc3.json) | 4 | 0 | 2 | 6 | 1,891 |
| [Q₈ loop](witnesses/loop6.json) | 3 | 0 | 0 | 6 | 1,891 |
| [activated 3-CNF](witnesses/clause8.json) | 7 | 1 | 1.75 | 8 | 32,131 |
| [crown6](witnesses/crown6.json) | 6 | 30 | 0 | 12 | 8,378,371 |
| [crown8](witnesses/crown8.json) | 8 | 126 | 0 | 16 | 2,147,319,811 |
| [triple18](witnesses/triple18.json) | 2 | 0.510 | 216 | 3 | 15 |

All values other than displayed log approximations are integral or exact dyadic quantities. The three-cube column is the sum over coordinate triples of the fraction of all basepoints giving an odd eight-point XOR. The activated formula has eight possible clauses, each forbidding one of the eight assignments on three SAT variables. Its eight **input** bits activate clauses. Unsatisfiability is conjunction of all eight activations. The native SAT engine checked each of the 256 formulas. This is a control and makes no claim for unrestricted SAT.

Additional failed charges are logged in [moments.json](moments.json), [signed.json](signed.json) and [live.json](live.json). The unscaled rectangle and six-point sums score 81 and 1512 on broadcast18. The parity-memory score log₅ M gives log₅ 374 and log₅ 2825 on the two H examples, both just below their costs. It already overcharges HC₃ (4.937 versus 4) and matching18 (36.123 versus 9). On HC₃ and the Q₈ loop all 64 inputs are pairwise distinguishable after translations, with the same full input partition and group action. Their initial gradient partitions have 25 and 64 classes. That difference pinpoints information lost by retaining only final collision equivalence.

**What remains open.** Collision-only scores cannot discriminate a hard function from its cheap representative. Joint prefix refinement alone misses essential silent gates. Low-order polynomial scores have the constant-range obstruction under the stated increment hypothesis. These arguments do not exclude using the signed labels attached to each transition, nested changes of the allowed continuations, or a genuinely nonlinear functional of the evolving wire algebra. A result about all possible Obelisk readings would require further restrictions on what counts as a reading.
