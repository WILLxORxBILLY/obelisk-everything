# How much coherent memory does a public-record violation need?

With exact private basis readback, the smallest possible instance is **two charges and one stored qubit**. The original eight-charge, 20% experiment needs **three stored qubits**. These are register sizes. The experiment constrains the storage operation and does not count injected magic states or require that the stored qubits themselves be magic states.

| Question | Sharp answer |
|---|---|
| Two charges, independent crossover $0<t<1/2$ | Stabilizer $2t$, one qubit $4t(1-t)$, zero qubits 0 |
| Eight charges, $t=1/5$ | At most two qubits give at most $3/28$. Unlimited stabilizer gives $13148/78125$. Three qubits give at least $0.238076807$ |
| Eight charges, $0<t\le 1/5$ | One qubit up to the first strict crossing, two up to the second, then three. Exact endpoints below |
| Erasure channel, arbitrary number of charges | No violation, even with unlimited unrestricted memory |
| Drop exact readback for plain translations | Zero qubits can violate. The output distribution and failure accounting still matter |
| Rephase a twisted menu by complex scalars | Commutator zero permits full rescue. For sequences the signed operator norm criterion below distinguishes positive limiting visibility from collapse |

## Record and target

Use the even binary strings $E$ of length $n$, $N=2^{n-1}$. The instrument must emit the prescribed classical report $g$ on **every** basis input $x$. The private record contains unrestricted classical flags and at most $k=2^r$ levels per flag. A later choice requests exact readback of $x$ or a swap $x\leftrightarrow x+s$ for any weight-two $s$. Readers may be arbitrary. The score is a common multiplier of the target observable on all states. A mean aligned-entry bound suffices for every converse below. Probabilities refer to the entire experiment, including failed trials. The untwisted problem uses ordinary translations.

Write $D=\binom n2$ and use **pair score** $P=DV$ throughout the calculations. A strict win requires $P$ above the optimum for unlimited stabilizer storage with the same public law. For the circuit class take stabilizer ancillas, Cliffords, Pauli measurements, coins, discarding and adaptive classical control. The upper bounds also allow pure stabilizer Choi refinements. The constructions that attain stabilizer bounds use actual parity measurements and classical randomization.

### The dimension obstruction

On a refined flag let $a_x$ be the norm of its output vector for input $x$. Exact readback forces at most $k$ positive entries. In fact, write the readout as stacked amplitudes $B_{xjy}$ where $x$ is the guess, $j$ a hidden index and $y$ an output level. Unit column lengths give total squared mass $k$. For every supported input, perfect recovery and Cauchy–Schwarz force the squared mass of its guess block to be at least one. This also works for a decoder shared across hidden Kraus rows since every nonzero row must succeed. Conversely, assign distinguishable levels to the supported inputs. On attained labels the identity target factors through the level record precisely when the fibres are singletons, by Obelisk's recovery theorem.

An edge contributes at most $a_x a_y$. Each supported input has at most $k-1$ other supported inputs. Summing $2a_xa_y\le a_x^2+a_y^2$ and normalizing gives
$$
P_Q(k,W)\le k-1
$$
for **any** public law. For $k=1$ every row is a singleton. Postprocessing the classical outcomes, even by a nonlinear rule for choosing accepted outcomes, cannot distinguish the two relative signs. If discarded trials are unconstrained, the specified task changes. Exact readback on the accepted subinstrument still forces its rows to be singletons.

At eight positions two qubits give $P\le3$ while the attained stabilizer score is $368144/78125=4.7122432$. This provides a score emulator for every common contrast in that range. Use the matching stabilizer mixture from [the previous certificate](../lean-ceiling/StabilizerCeiling.lean#L1000) and attenuate the delayed answer by $V/(13148/78125)$. The same construction works whenever a smaller-register score is below an attained stabilizer optimum. It reproduces the required public law, exact readback and target contrasts. It need not simulate the original encoder or its full private statistics.

## The smallest experiment and arbitrary channels

At $n=2$, write $p_g=W(g|00)$ and $q_g=W(g|11)$. For **any** two report columns,
$$
V_{\rm stab}^{\infty}=\sum_g\min(p_g,q_g),\qquad
V_Q(1\text{ qubit})=\sum_g\sqrt{p_gq_g}.
$$
Every common refined stabilizer row has equal squared mass on the two inputs by affine uniformity. All others contribute zero. Conversely put mass $m_g=\min(p_g,q_g)$ on branches that report $g$ independently and retain the logical qubit. With the remaining probability measure the basis and sample the residual law $(p_g-m_g)$ or $(q_g-m_g)$ normalized by $1-\sum m_g$. If this denominator vanishes omit that arm. This is a stabilizer implementation. For unrestricted storage Cauchy–Schwarz within each public fibre gives the second upper bound. The diagonal filters $\operatorname{diag}(\sqrt{p_g},\sqrt{q_g})$ and an $X$ reader attain it. The squared matrices sum to the identity. Basis recovery uses the two orthogonal output levels.

Thus a strict win occurs exactly when **some report has two unequal positive likelihoods**. With equal-or-disjoint likelihoods the stabilizer construction reproduces even the optimal contrast. This is an exact arbitrary-channel classification at the minimum size. A single charge has only one even input and no pair target.

| Public law on the two inputs | Unlimited stabilizer | One qubit |
|---|---:|---:|
| Independent bit noise $1/5$, columns $(16,4,4,1)/25$ and their reversal | $2/5$ | $16/25$ |
| Independent erasure probability $3/5$ on each bit, coarsen revealing outcomes to the input | $9/25$ | $9/25$ |
| Asymmetric report, columns $(1,0)$ and $(9,16)/25$ | $9/25$ | $3/5$ |
| Correlated flip of both bits with probability $1/5$ | $2/5$ | $4/5$ |

The correlated and independent examples have identical per-bit error rates and different optimal contrasts. In the correlated core run each report is split proportionally across two Kraus rows. The erasure compression can be reversed by sampling the revealing pattern conditional on the recovered input. For all $n$, a BEC permits coherence only if both requested positions were erased. That event has probability $e^2$ at erasure rate $e$. Measuring only the revealed coordinates and retaining the rest attains it by stabilizer operations. The argument extends to input-independent random erasure masks with the least pair inclusion probability in place of $e^2$.

**General finite reduction.** At larger $n$, for an arbitrary public channel, give each report $g$ and support $S\subset E$, $|S|\le k$, a real positive semidefinite Gram matrix supported on $S$. Sum their diagonals at $x$ for each $g$ to $W(g|x)$. Maximize the minimum summed edge entry. This is exact. Every instrument is bounded by the Gram matrices of its row norms. Conversely factor the matrices, take entrywise absolute values of the factors (only increasing the edge terms), and implement each factor by orthogonal levels. On each requested matching attenuate complete pairs individually. This does not require a channel symmetry.

For the stabilizer **circuit** comparison there is also an exact finite description for general $W$. Use a convex mixture of binary decision trees that query linear parities on the current affine set and label leaves with reports. Keep the free coordinates of the leaf coherently. Prescribe each input's report marginal and maximize the minimum probability that the two endpoints terminate in the same leaf. These are linear constraints on finite tree probabilities. To see completeness, refine every intermediate branch, retaining discarded systems until computational measurement. At each node the distribution of the input under the uniform prior is affine uniform by the stabilizer Choi argument. A binary measurement either has only one possible child, two full-support children with input-independent probabilities, or two disjoint proper subflats covering the parent. Indeed a full child contributes a constant likelihood on the parent, leaving a constant remainder. Two proper children have relative size at most half, so both must be complementary hyperplanes. Independent choices can be sampled in advance. Every proper split then removes a dimension. The tree reproduces branch probabilities exactly, and the within-leaf overlap bounds any original reader. This gives a threshold procedure even for asymmetric and correlated reports. The histogram LP needs the extra symmetry for its converse to be attainable. This tree argument uses circuit refinements at every node and does not assume every abstract stabilizer Choi decomposition is implementable.

### Zero retained qubits with a failure budget

Classical selection **after a stabilizer encoding** cannot exceed the original unconditional stabilizer inequality. Allowing an unrestricted measurement before storage changes matters. Apply the square-root public filter and immediately measure the commuting translations in their common Fourier basis. Only the report and character remain. This realizes the full column affinity for plain shifts. Mixing this arm at probability $\delta$ with exact classical basis measurement gives a sufficient violation condition $\delta\,4t(1-t)>V_{\rm stab}^{\infty}$ for the BSC pair menu. This sufficient condition need not be sharp at finite size.

At $n=2,t=1/5$ there is a sharper exact **zero-memory onset**. Under a uniform basis prior, let $u_f$ be the smaller posterior probability after all classical outputs. A rank-one refinement can only improve readback, and the contrast is at most $\mathbb E[2\sqrt{u_f(1-u_f)}]\le2\sqrt{\delta(1-\delta)}$ for $\delta\le1/2$. For $0\le\delta\le1/17$ every public posterior lies in $[\delta,1-\delta]$. Split it into posteriors $\delta,1-\delta$ by convex interpolation. For each posterior of weight $w$ and first-input probability $p$, use the two effects $w|v_\pm\rangle\langle v_\pm|$ with $v_\pm=(\sqrt p,\pm\sqrt{1-p})$. Here $w$ is the joint prior mass of report and split, before the sign. The sum restores the exact report POVM. Read the majority bit or return the sign. This attains the bound. Therefore zero retained qubits beat $2/5$ exactly for
$$
\delta>(1-\sqrt{21}/5)/2\simeq0.04174243.
$$
Above $1/17$ reuse a winning smaller-error device. At equality there is a tie. The advantage uses non-stabilizer effects during encoding, without conditional scoring.

## Stripping size and noise

For product crossover $t$ let $T_w=\binom nw t^w(1-t)^{n-w}$. Think of a row as a vector over error patterns $z=x+g$. Implement one copy for every report, with amplitudes on compatible inputs. A row may be confined to one parity. Averaging over coordinate permutations equalizes the pair scores and restores uniformity within weights. The score $P$ is the sum of the ordered adjacency quadratic forms in error coordinates. The sum of squared masses is one. More generally every physical row can be put in these coordinates with the $1/\sqrt N$ prior factor. The total mass at weight $w$ is then $T_w$.

### Fixed 20% noise

| $n$ | Stabilizer pair score | Minimum retained qubits for a strict win |
|---:|---:|---:|
| 2 | 0.4 | 1 |
| 3 | 0.84 | 2 |
| 4 | 1.344 | 2 |
| 5 | 1.96 | 2 |
| 6 | 2.718976 | 2 |
| 7 | 3.632832 | 3 |
| 8 | 4.7122432 | 3 |
| 9 | 5.9601024 | 3 |
| $\ge10$ | at least $0.16D$ | more than 3 |

For $n\ge10$ independently mark with probability $2t$ and retain the marked set, publishing fair bits there and true bits elsewhere. The stabilizer score $4t^2D$ already exceeds 7. The final row rules out all three candidate budgets. It does not assign an exact larger budget to each $n$.

The dimension bound handles every losing positive budget in the table except $n=3,r=1$. There, the even-error sector consists of the origin and three weight-two words. If mass $u\le T_2$ is paired with the origin, its score is at most $2\sqrt{T_0u}+T_2-u$. This increases to $u=T_2$ since $T_0>T_2$. The odd sector scores at most its own mass. Both bounds are attainable by distributing origin mass uniformly over its three incident edges and pairing the weight-three mass with an equal amount of weight-one mass, then pairing the remaining weight-one words symmetrically. Thus
$$
P_Q(2\text{ levels})=1-T_0-T_2+2\sqrt{T_0T_2}
=0.8354050067\ldots<0.84.
$$

For the winning budgets set $l=\min(n,2^r)$ and take a clique consisting of zero and $l-1$ pairs sharing one fixed position. Give zero mass $T_0$ and each pair mass $T_2/(l-1)$ in the sense of squared amplitudes. At each remaining weight $1\le w<n$, take an equal-amplitude clique of size $\min(l,\max(w+1,n-w+1))$ by adding one bit to a fixed $(w-1)$-set or deleting one from a fixed $(w+1)$-set. Leave weight $n$ alone. Permute coordinates privately. The resulting score is
$$
(l-2)T_2+2\sqrt{(l-1)T_0T_2}
+\sum_{1\le w<n,\ w\ne2}\big[\min(l,\max(w+1,n-w+1))-1\big]T_w .
$$
The [exact checks](thresholds.txt) compare these radicals by squaring and verify the parent LP certificates for $2\le n\le10$. At eight positions even the simpler construction retaining only the weight-one clique and the zero-plus-pairs clique gives $73728/390625=0.18874368$. Its Kraus rows have relative amplitudes $2:1$ on zero versus any leaf. The checker evaluates all 28 shifts and all 256 error masses. This construction serves as an independent control for the higher-contrast original witness.

### Eight positions, variable channel noise

Let $h=t/(1-t)$, $f=(0,1,4,11,24,45,60,55,112)$. On $0\le t\le1/5$ the exact stabilizer pair score is
$$
S(t)=\sum_w f_w T_w.
$$
Dual feasibility is independent of $t$. For attainment, [thresholds.py](thresholds.py) inverts the nine active histogram columns on the polynomial vector $\binom8w h^w$. It checks every coefficient identity and nonnegativity of each solution polynomial on $[0,1/4]$ using degree-eight Bernstein coefficients. Divide by $(1+h)^8$ and multiply each per-assignment mass by its block cardinality to obtain the mixture.

For $a=1,3$ corresponding to $k=a+1$ levels, put $u=\min(T_2,aT_0)$. The exact quantum pair score in this range is
$$
Q_a(t)=a(1-T_0)-u+2\sqrt{aT_0u}.
$$
Indeed, in each row containing the origin only weight-two neighbors connect to it. The other vertices number at most $a$, so their internal score is at most $(a-1)$ times their squared mass. Outside these rows the bound is $a$. If weight-two mass $v$ lies in origin rows, their cross term is at most $2\sqrt{aT_0v}$ by Cauchy–Schwarz. Optimizing gives $u$. Attain this by the preceding star with weight-two allocation $u$. Give the all-ones word its own complementary star using $aT_8\le T_6$ of weight six. Fill every leftover interior weight with uniform $(a+1)$-cliques.

Let $t_a$ be the unique interior root of
$$
2\sqrt{28a}+8(a-1)+28(a-1-f_2)h+
\sum_{w=3}^8\binom8w(a-f_w)h^{w-1}=0,\qquad t=h/(1+h).
$$
The left side is $(Q_a-S)(1+h)^8/h$ before saturation and strictly decreases from a positive constant. Both roots occur before saturation. Afterwards $Q_a=a$, and $S$ cannot decrease because any extra independent public noise can be added classically. Strict increase on this polynomial interval also follows from monotonicity and nonconstancy. Above $1/5$ the stabilizer value remains at least $S(1/5)>3$ through $1/2$. For the three-qubit upper endpoint, the winning clique construction minus $S$, multiplied by $(1+h)^8/h$, has strictly positive Bernstein coefficients on the entire checked interval.

| Crossover | Minimum qubits |
|---|---:|
| $0<t<t_1$, $t_1\approx0.062913081055$ | 1 |
| $t_1\le t<t_3$, $t_3\approx0.149736971830$ | 2 |
| $t_3\le t\le0.20$ | 3 |

At $t=0$ the public output reveals the input. At $t=1/2$ unlimited stabilizer storage already gives one. The two roots are bracketed with rational endpoints in the log. For $t>0.20$ the two smaller budgets are excluded. The displayed three-qubit interval is a proved range, without claiming 20% as its upper crossing.

## Which phase information survives complex rephasing?

Take the even group $E$, the menu $M$ of all shifts of one fixed positive even weight $d$, and a normalized sign cocycle $\omega$ on the group. Use the twisted regular shifts, made Hermitian by an individual scalar if necessary. The commutator
$$
(-1)^{B(s,t)}=\omega(s,t)/\omega(t,s)
$$
is alternating and bilinear. Scalar rephasing changes the multiplier by a coboundary and cannot change $B$. A diagonal basis change also preserves the commutator. Choosing arbitrary new input-dependent phases that change the commutator would change the experiment.

**Full simultaneous untwisting** is possible iff $B=0$ on the generated group. For $n>d$ the menu spans $E$ since two $d$-sets with a common $(d-1)$-set give any desired pair. To see sufficiency, normalize the commuting basis lifts to square to identity, take ordered products and adjust the signs of the Hermitian targets. The resulting regular representation is diagonally conjugate to translations by following its action on the zero vector of the binary group. A symmetric nontrivial sign cocycle such as $(-1)^{s_i t_i}$ therefore permits full rescue by complex phases. More generally two multipliers with the same commutator are equivalent over complex phases by applying the same argument to their quotient.

**Positive visibility is weaker than simultaneous untwisting.** For a finite family, randomize which one test to implement and give fair answers for others. For fixed positive noise and positive failure allowance this already gives a positive lower bound for every cocycle. A limit question needs a sequence $B_n$ and a marked menu, not just an abstract cohomology class up to arbitrary basis permutation.

### An exact spectral criterion for collapse

For each $B$ construct Hermitian lifts $U_s$. This needs only $B$ in the given coordinates. For instance take the strict upper triangular part of its matrix in an ordered binary basis as the exponent of a sign cocycle, then correct squares with powers of $i$. Define the following finite quantity using probability weights $p$ on the menu,
$$
G(B,M)=\min_{p\in\Delta(M)}\max_{\sigma_s=\pm1}
\left\|\sum_{s\in M}p_s\sigma_s U_s\right\|_{\rm op}.
$$
It is independent of representative, basis used to construct the lifts and Hermitian sign conventions. Equivalently minimize $z$ with $p\ge0$, $\sum p=1$ and $-zI\preceq\sum p_s\sigma_s U_s\preceq zI$ for every sign vector. This is a finite semidefinite test using only the marked commutator, with no storage variables.

For zero qubits, arbitrary measurement during encoding, fixed $\delta>0$, and an independent BSC with fixed $0<\epsilon\le1/2$, one has for each $n$
$$
\boxed{\quad\delta\,b(\epsilon)^d G(B,M)\le V_0\le G(B,M),\qquad b(\epsilon)=2\sqrt{\epsilon(1-\epsilon)}.\quad}
$$
Consequently **collapse occurs iff $G(B_n,M_n)\to0$**. Uniformly positive limiting lower visibility occurs iff $\liminf G>0$. This criterion also handles oscillating families. It is a variational classification, potentially exponential, and gives no claim that commutator rank by itself suffices.

**Proof.** First ignore publication and readback. Let $E_f$ denote the encoder POVM effects and $a_{fs}\in[-1,1]$ the signed conditional answers. Pair the recovered test with $U_s$ using normalized trace. The weighted answer is at most
$$
\frac1N\sum_f \operatorname{Tr}(E_f)
\max_{\sigma}\left\|\sum_s p_s\sigma_s U_s\right\|,
$$
by convexity in the answer cube. This gives the upper bound. For equality take the convex hull of vectors $(\sigma_s\operatorname{Tr}(\rho U_s))_s$ over density matrices and signs. Its maximum minimum coordinate is $G$ by finite-dimensional minimax, since maximizing a weighted functional over states gives the top eigenvalue and globally reversing signs permits the absolute norm.

Each such vector is realizable as exact multipliers. Take the $N$ right twisted translations $R_a$ (right multiplication in the same twisted algebra, commuting with left multiplication) and the $N$ character diagonals $Z_\chi$. The effects
$$
E_{a,\chi}=N^{-1}Z_\chi R_a\rho R_a^* Z_\chi^*
$$
sum to identity. Character averaging deletes off-diagonal entries and right translations average the diagonal. Answer $\sigma_s\chi(s)$. The signed character sum selects only displacement $s$. The average over right translations commutes with all of them, since they commute projectively and the character diagonals commute with them up to scalar. A commuting matrix supported on that displacement is proportional to $U_s$ because its column at the group identity determines every column. Pairing with $U_s$ gives exactly $\sigma_s\operatorname{Tr}(\rho U_s)$. Mix the POVMs and attenuate excess coordinates. This proves the unrestricted classical-record optimum $G$.

Now put the public diagonal square-root filters before that POVM. Each displacement is multiplied by the public-column affinity $b(\epsilon)^d$, independent of input and of phase. Mix this measurement with probability $\delta$ and an exactly reading, zero-contrast arm otherwise. Both arms have the exact public law. This proves the sandwich. For a different public channel a uniform lower bound on the relevant affinities only gives the same construction directly when each shift has constant affinity along its edges. A perfectly revealing record alone can force zero for every $B$.

### Countermodels to a rank-only law

Use basis $p_i=e_i+e_n$ for $E$, with $m=n-1$ even. Consider the same weight-$d$ menu in both examples.

* **Collapse at full rank.** Set $B(p_i,p_j)=1$ for all distinct $i,j$. Its matrix $I+J$ squares to identity in characteristic two for even $m$. On even words this is the ordinary dot product. The $k=n-d+1$ requests sharing a $(d-1)$-core are pairwise anticommuting. Their uniformly weighted signed sum squares to $I/k$, so $G\le1/\sqrt k$. The resulting $kV^2\le1$ holds regardless of rephasing. Strict loss against $\delta b^d$ in the limit starts at every $\delta>0$ for positive noise.
* **Survival at the same full rank.** Pair consecutive basis elements into disjoint symplectic pairs, with all other entries zero. Represent the pairs by separate one-qubit $X,Z$ generators. This representation occurs in the twisted regular representation. Indeed the ordered Pauli monomials form a matrix basis and left multiplication acts independently on each matrix column. Use a product state whose Bloch coordinates are all $1/\sqrt3$. A physical weight-$d$ word involves at most $d$ of the $p_i$ and hence at most $d$ nonidentity tensor factors. All absolute expectations are at least $3^{-d/2}$. Choosing output signs in the convex-hull construction yields $G\ge3^{-d/2}$. Thus the limit inferior is positive even though the commutator has unbounded rank.

The four-generator runs [clique](runs/local-clique.result.json) and [split](runs/local-split.result.json) both find 16 charges, zero radical and three missing bits for one probe. The complete marked comparison matrices distinguish them. The spectral result concerns the growing families and is a written proof.

### If the original signed lifts must already be Hermitian

Put $q(s)=\alpha(s,s)$ for $\omega=(-1)^\alpha$. Then $q(s+t)=q(s)+q(t)+B(s,t)$. For $n\ge d+2$, imposing $q=0$ on the entire weight shell forces $B=a\,s\cdot t$ on even strings and $q(s)=a|s|/2\bmod2$, with $a\in\{0,1\}$. Indeed swapping $i$ for $j$ in a $d$-set $S$ gives $B(e_i+e_j,S)=q(e_i+e_j)$. Vary one other position to see that disjoint pairs commute. Bilinearity makes the pairing of intersecting pairs constant, first for each fixed pair and then globally by symmetry and connectedness. Since $d-1$ is odd, the exchange identity gives this same constant as every pair's square bit. Sum disjoint pairs to obtain $q$. The case $a=0$ splits already over real signs. The case $a=1$ is possible precisely when $4\mid d$ and then collapses as above. In particular the strictly real, Hermitian all-pair problem at $d=2$ admits no nontrivial sign class on the even group. This distinguishes changing the allowed lifts from changing the public law.

## Audit and replay

Run the following commands in this folder. The Lean invocation inside [check.sh](check.sh) is single-file with a local output. It imports the checked, read-only sibling object and uses the v7 cache. The numeric script reads the existing parent LP code without writing bytecode.

~~~sh
zsh check.sh
python3 -B thresholds.py
python3 -B engines.py
~~~

* [Reduction.lean](Reduction.lean) and [Lean log](lean.txt) cover the recovery criterion, explicit collision, physical decoder trace argument, ordered-pair degree bound, the original eight-charge threshold and the minimal two-input filter and stabilizer bounds. The new file uses the existing Choi representation and theorems for the eight-charge ceiling, matching LP and witness. In the two-input proof use any two distinct even inputs in the eight-bit frame with six padded zeros. Binary readback in the filter uses the explicit level map. The finite trace argument uses the amplitudes of a readout, without assuming an input-count bound. The log prints the relevant axioms. The circuit interpretation, implementation of the matched LP, general tree and Gram reductions, intermediate-size witnesses, continuum crossing arguments and full cocycle classification are written mathematics with the indicated computational checks, outside the Lean claims.
* [Threshold checker](thresholds.py) and [output](thresholds.txt) give rational mixture and dual verification, strict comparisons, the polynomial checks and the simpler eight-level control. Approximate decimals are for display.
* [Engine driver](engines.py), [receipts](engines.txt) and [raw runs](runs/) retain concrete records, targets, matrices, probabilities and all native replay requests with expected digests. The native [operator and sign run](runs/core-signs.result.json) checks $XZ=-ZX$ and two channels on both signs. The $X$-positive effect gives $41/50$ and $9/50$ after the filter, versus $1/2$ and $1/2$ after dephasing. The $Z$ effect is always $1/2$. The finite decoder repairs the first collision with one probe and finds the second impossible with that probe. The exact [star run](runs/core-star.result.json) gives $9/10$ and $1/10$ conditional on one two-level slice of the simpler eight-level star. These local probabilities are not its unconditional contrast.
* Local [quantum](runs/local-filter.result.json) agrees to rounding. Probability-profile recovery does not imply deterministic single-shot discrimination. The filtered signs have optimal binary success $0.82$. Local [recovery](runs/local-levels8.result.json) and native [finite](runs/core-levels8.result.json) find the same collision and one-bit repair. Local [analyze](runs/local-actions.result.json) keeps labels 0 and 1 indistinguishable even under the two supplied permutations. Local [charges](runs/local-zero.result.json) checks the commuting control. The three local [quantum retention](runs/local-grid1.result.json) calls yield $0,1/2,1$ for $d=2$ and grid parameter $k=0,1,2$. That tool solves its own Clifford sign-grid problem. Its parameter is not the memory dimension in this report.

## 1. What the record forced

A target must be constant on each attained record fibre. Exact basis recovery forces distinct levels within each surviving row, and a row with $k$ levels supplies at most $k-1$ units of pair score per unit mass. Signed Pauli stabilizer equations force affine uniformity. Together with the actual public law these facts imply the bounds above.

## 2. What it did NOT force

The record did not choose the system size, the channel, the permitted decoding error or the cocycle lifts. At two inputs the dephased signs share exactly the same state and have opposite targets. Four levels labeled by index modulo four identify levels 0 and 4 of the eight-level star. The 4-by-4 alternating forms in the charge runs have identical rank and different marked commutations. The individual collisions alone do not exclude alternative encoders. The row bound and the spectral arguments supply the necessary universal statements.

## 3. Exact minimum repair

For nonempty all-pair tasks with exact readback the global minimum is $n=2,r=1$ and is realized at the original noise. At $n=8,t=1/5$ it is $r=3$. Adding the high bit repairs the specific eight-level collision, and the three-qubit witness repairs the contrast deficit. No four-level redesign can do so. For erasure publication additional coherent storage cannot produce a violation. With imperfect readback, zero retained qubits suffice above the two-input failure threshold given earlier.

## 4. Next foundational reduction

The remaining phase question is whether a simpler combinatorial condition on the marked commutator is equivalent to the spectral criterion without enumerating signed sums. A growing anticommuting subfamily suffices for collapse. The matched full-rank counterexamples rule out rank or radical size alone. The next test is to bound the spectral criterion on families with bounded anticommuting clique size and increasing incompatibility elsewhere.
