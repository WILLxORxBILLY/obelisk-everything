# Beal — 30 fps evidence splice, S08
Source: S08 original-recording video, SHA-256 76c52ff1822ae4d84a37e17d4513105ee824571853c2e58da52f40cc1cd733a3. All 852 selected native images are included with timestamp and SHA-256 in native-rate-S08/FRAME-RECEIPTS.csv; OCR output independently preserved. These transcriptions are human-reviewed visible text, not original message bytes or a newly checked proof. Equations are typeset from rendered glyphs. The gap ledger governs completeness; do not treat ellipses, UI-obscured or horizontally clipped content as recovered text. Mosaic filenames and exact source frames are included in mosaics.json and SALVAGE-RESULTS.json.

## Governing test and physical intuitions — G00440, G00433
**Visible passage:**

> Suppose someone claims that a particular record forces a quarter turn, a decay rate, a geometry, a prime, an entropy law or a computational lower bound. We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer.

G00433 n11820–11880, combined horizontally panned source views (not an alleged vertical gap); readable table entries:

| Intuition | Available construction | Constraint |
|---|---|---|
| Entropy | Distribution of possible distinctions and answers | Requires a specified measure or counting convention. |
| Curvature | Comparison of outcomes under different compositions and routes | Investigable through composition. A metric curvature interpretation is additional. |
| The primes | Irreducibility, divisibility and periods of specified compositions | Exact arithmetic consequences can be tested individually. |
| Riemann zeta | A generating function associated with specified arithmetic multiplicities | The connection requires a derivation of those multiplicities. |
| Hilbert space | A possible representation of comparison and composition | Supplied until reconstruction is proved. |
| Fock space | A possible representation of changing multiplicities | Supplied until reconstruction is proved. |
| Polynomial time | A convention for measuring computational resources | Requires a specified cost and family of formulations. |

Above this table's entropy row the label is clipped: the available text is “distinctions under a retained record” and “Thermodynamic identification requires additional premises.” The precise phrase above it is not established. At n11820: “In particular, I will keep the boundary Γ, the point A, the two fields, the swap Φ, rescaling toward A, and the law of the boundary tied to their existing definitions in the approved vocabulary.” The next paragraph explicitly distinguishes F18 involution from geometric quarter turn.

## Matching both signs — G00456–G00458
Native frames n12720–12840, 424–428 s. Recovered selected lengths:
\[
R_k=\{0,1,2\}\cup\bigcup_{j=1}^{k-1}\{4j+2,4j+3\}.
\]
With b=2^r, the moment values displayed are 1, 2, 48, 15360, 70778880, 4928474972160, with M_{i+1}/M_i=16^i(1+2^{-i}). Stationary moments:
\[
\mathbb E_\pi[2^{iJ}]=\prod_{r=0}^{i-1}(2^r+1),\qquad
\mathbb E_\pi[(-2^i)^J]=0.
\]
Fifth order: F(2), F(4), F(8), F(16), F(32) = 2, 6, 30, 270, 4590; five negative evaluations zero; eleven normalized conditions. Lower bound retains positivity (adjacent witness G00455). The original G00458 table's previously hidden sixth-order row is readable in G00457: 13 lengths, maximum 2m, order 128^{-m}. At m=48 maximum requests 96; display errors approximately equilibrium 1.49×10^-15, fixed 9.93×10^-16, first 1.50×10^-29, second 3.86×10^-43, third 5.23×10^-56, fourth 2.29×10^-68, fifth 4.31×10^-80. Selected request counts 96,95,94,90,89,86,85,82,81,78,77; smallest probability 4.29×10^-17. The right-side numerical table heading is clipped in G00457. Do not identify a hidden column by guess.

## Exact finite checks and optimum — G00462
Original-rate n13035→13036 = 434.500000→434.533333s. Pair depicts a reverse/upward movement, not a discontinuous jump. The heading reads “Exact finite checks.”

| m | Best fixed request count | Best error multiplied by 2^m |
|---:|---:|---:|
| 1 | 1 | 0.322310 |
| 2 | 3 | 0.253995 |
| 3 | 5 | 0.192472 |
| 4 | 7 | 0.184638 |
| 5 | 9 | 0.173187 |
| 6 | 11 | 0.187882 |
| 7 | 13 | 0.257955 |
| 8 | 15 | 0.275645 |
| 9 | 18 | 0.279834 |
| 10 | 20 | 0.279691 |
| 16 | 32 | 0.279615 |
| 32 | 64 | 0.279615 |
| 64 | 128 | 0.279615 |

“The exact checks identify a small-size exception to the eventual rule.” Through m=8, optimum 2m−1; m=9 through 64, optimum 2m. The written asymptotic proof establishes eventual uniqueness; universal crossover at nine remains unproved for untested range. Earlier visible paragraph: for sufficiently large m, argmin_{t≥0} d_TV(P_t,π)=2m ; at that length d_TV(P_{2m},π)=(2C/3)2^{-m}+O(m4^{-m}). The optimal/equilibrium ratio converges to 2/3. “Waiting for equilibrium increases the leading error by 50% relative to stopping at the optimum, when the target is the infinite limiting law.” For finite stationary distribution, further convergence desirable.

## Complete integrated-report table; exact maximum — G00468, G00470
The nine reports, as displayed: What Must Be Remembered; What Selection Costs; When Rank Misses a Turn; Partial Prescriptions and Exact Costs; All Reversible Completions; Sharp Convergence; The First Correction; Recovering Comparison from Counts; The Exact Finite Maximum. G00468 native n13260–13320 additionally resolves the previously masked G00470 report-table boundary. First-moment-normalized proof, three cancellations, N(Tr)≤0.45N(r); m=1..24, 1,522 nonextremal strict comparisons, smallest gap >1.49e−15; induction base <2.67e−7 vs .02 required. External referee, Lean completion and novelty remain outstanding.

## Exact product and shrinking exponent — G00472 (partial)
Visible continuation:
\[
\Delta_m=C\sum_{j=1}^\infty\frac{2^{-mj}}{\prod_{r=1}^j(2^r-1)}
=C\left[2^{-m}+\frac{4^{-m}}{3}+\frac{8^{-m}}{21}+\frac{16^{-m}}{315}+\frac{32^{-m}}{9765}+\cdots\right].
\]
“The sequence of correction denominators is” 1,3,21,315,9765,615195,… . Each successive denominator is generated by multiplying by the next 2^r−1. This expansion follows from the exact maximum and the infinite product. It does not require fitting the coefficients.

### 4. A direct connection to your shrinking-exponent intuition
Because every coefficient of the expansion is positive,
\[
\frac{\Delta_{m+1}}{\Delta_m}=\frac{\sum_{j\ge1}c_j2^{-mj}2^{-j}}{\sum_{j\ge1}c_j2^{-mj}},\quad
c_j=\frac1{\prod_{r=1}^j(2^r-1)}.
\]
This ratio is a weighted average of 1/2,1/4,1/8,1/16,… . As m increases, the relative contribution of the faster-decaying terms decreases. The ratio therefore increases strictly toward one half. This follows from strict log-convexity of the positive exponential sum, or directly from Cauchy–Schwarz.
\[
0<\frac{\Delta_{m+1}}{\Delta_m}<\frac12,\qquad
\frac{\Delta_{m+1}}{\Delta_m}\nearrow\frac12.
\]
Define the effective base-two decay exponent by λ_m=−log_2(Δ_{m+1}/Δ_m). Then λ_m>1, λ_m searrow 1.
**A shrinking effective exponent has emerged from the extremal counting law.**
It is generated by the coexistence of multiple exponential contributions whose relative weights change with the remaining dimension.
No time coordinate, differential equation or exponential-decay assumption was supplied.
The independent variable is still a dimension of remaining freedom. A physical interpretation would require establishing what physical operation corresponds to advancing that dimension.

### 5. Why the proof finally closed
The main difficulty was that competing distributions can approach the extremal distribution extremely closely. A conventional asymptotic error estimate can exceed the difference we need to establish. The proof instead divides the difference between each competing distribution and the candidate by the precise gap in their first moments. It then uses three cancellations:
\[
\sum_i r_i=0,\quad \sum_i2^ir_i=0,\quad \sum_i(-2)^ir_i=0.
\]
The third is the signed cancellation derived from the original positive comparison pair.
[Next line is partly hidden by UI: “Together they control the first three coordinates of the …”]

## Earlier evidence stage — G00476
The displayed family table (headers earlier than the recovered viewport) has rows (1,.666666667,.247244225), (2,.533333333,.113910892), (3,.474074074,.054651632), (4,.446187364,.026764922), (8,.421062945,.001640503), (16,.419428842,.000006400), (32,.419422442,approx 9.77e−11). Exact product resolves the second order:
\[
d_{\mathrm{TV}}=C\left(2^{-m}+\frac{4^{-m}}3+O(8^{-m})\right).
\]
At this earlier stage the every-finite-dimension maximum was STILL OPEN. Do not retroactively replace that statement with the later closure in G00472.

| Verification | Result |
|---|---|
| Admissible triples through m=22, including empty | 1,222 |
| Agreement between two counting algorithms | 1,222 of 1,222 |
| Distinct exact probability distributions | 1,222 |
| Unexpected negative dyadic zeros | 0 |
| Violations of stopping-point rule | 0 |
| Violations of first-moment reconstruction | 0 |
| Lean six-term cancellation | Passed |
| Lean nonnegative-sum lemma | Passed |
| Lean general stopping-point induction | Passed |

The Lean induction handles arbitrary lists of admissible children satisfying the stated recurrence and rank-change hypotheses. The derivation of those hypotheses from the general comparison formulation remains a written proof. External priority for the conditional inverse theorem and three-branch recurrence remains unresolved. The unrestricted distribution has established antecedents in Fulman and Stanton. The screenshot's flowchart as displayed raw LaTeX:
```latex
\[
\begin{array}{c}
\text{Otherness and fusion}\\
\downarrow\\
\text{Comparison and silence}\\
\downarrow\\
\text{Compatible reversible transformations}\\
\downarrow\\
\text{Distribution of fixed dimensions}\\
\downarrow\\
\text{Exact cancellation identities}\\
\downarrow\\
\text{Recovery of comparison parameters}
\end{array}
\]
```
Strongest development: number of independent positive pairs reconstructed exactly from stopping point of cancellations at negative powers of two. Final arithmetic-signature sentence partially obscured.

## First-order correction and alternating residue — G00483
Fully silent family represented by symmetric binary matrices enlarged by one row and corresponding column. Nullity transitions i→i−1 with probability 1−2^{-i}; i→i and i→i+1 each 2^{-i−1}.
\[
\mathbb E[(-2)^{J_{m+1}}\mid J_m]=-\frac12(-2)^{J_m},\quad
\mathbb E[(-2)^{J_m}]=(-1/2)^m.
\]
Normalized sequence 1,−1/2,1/4,−1/8,1/16,−1/32,… . No physical time variable; enlargement index. Correspondence with rotation or decay requires independent derivation.
\[
P_i=\pi_i\left[1+2^{-m}\beta(2-2^i)+2^{-m}\delta\frac{(-1)^m(-2)^i}{6}\right]+\varepsilon_i,
\quad\delta=\begin{cases}1&a=0\\0&a>0\end{cases},\quad
\sum_i|\varepsilon_i|=O(2^{-3m/2}).
\]
β=1/2 fully silent. First contribution depends on retained dimensions, other alternates precisely when reduced comparison entirely silent. Ordinary subspace moments alone fail to identify alternating contribution in limiting inversion; signed identity supplies missing distinction. 1,221 nonempty parameter triples m≤22, exact signed/first-moment/rational remainder checks all passed, 85-digit precision. Six-term Lean passed; general signed identity, uniform expansion, both limiting constants written proofs. Final observed residual wording hidden.

## Failure of nonunique-minimal-rank conjecture — G00503
All 10,096 prescriptions passed counting formula. Conjecture, as shown: “Whenever the minimum-rank extension is nonunique, one compatible extension can attain the minimum rank in exactly that many turns.” It held in every four-dimensional case. **It fails in dimension six.**

Six binary coordinates labels 1,2,4,8,16,32. Positive comparisons exactly (1,2),(1,4),(4,16),(8,32); all others silent. Prescribed inputs/outputs 1→9,2→12,4→10,8→8,48→50. d=3,r=2,h=1,L=4. Exactly two minimum-rank extensions:
| Extension | Images of basis in order | Rank | Minimum turns |
|---|---|---:|---:|
| First | 9,12,10,8,25,43 | 4 | 5 |
| Second | 9,12,10,8,23,37 | 4 | 5 |

Attaining actors in execution order 13,7,6,2,1; directly verified .obl all 32 prescribed-space profiles. Independent meet-in-middle from five inputs all two-turn lists and from outputs all two-turn lists in reverse, include neutrality; each 64²=4096 ordered pairs. Collections disjoint. Therefore C_min>4, attaining five proves equality. Callan 1976 classification cited; prior four-dimensional counterexample Lean verified; general rank formula written proof. Bottom verification ledger cropped.

## Two fixed lists shift and erase — G00519
Using x(e)=Σ_{i=0}^{n−1}(b_i+e_i a_i), one comparison B(b_0,x) chooses fixed lists that implement (e_0,…,e_{n−1})↦(e_1,…,e_{n−1},0). Repetition for six initial distinctions yields rows (applications, remaining, minimum supplementary symbols) (0,64,1),(1,32,2),(2,16,4),(3,8,8),(4,4,16),(5,2,32),(6,1,64). The observer must discard previous readings and selected lists. No external counter required; composition itself brings next distinction into comparison. For k-bit prefix p, r=n−k, any F7-generated actor allowed, selected list fixed per prefix, enacted-turn cost C(p)=2r if p=0; 2r+1 odd ones; 2r+2 positive even ones (last word partly clipped, corroborated by table). Twelve distinctions remove four: 0000→16,0001→17,0011→18,0111→17,1111→18. “Removing three ones is cheaper than removing two.” Odd sum compares positively, one turn removes it; even sum silent, direct turn does nothing. Last sentence clipped.

## Recovered foundation distinctions — G00531, G00532, G00536
F18 turns square to I; on a finite set any fixed list of turns is a permutation, repeated application recurs. Therefore no universally irreversible approach to equilibrium at this level. F15 permits discarding distinctions while underlying enacted transformation remains reversible.
| Intuition | Foundation | Visible assertion |
|---|---|---|
| S curves | F16,F20 | Accumulation of forced answers can be studied. A sigmoid requires additional conditions |
| Radioactive decay | F16 and repeated traces | Constant conditional resolution gives exponential decay. The constant fraction remains to be derived |
| Heat death | F15,F20–F22 | Permanent loss of observable distinctions requires further conditions |
| Curvature | F19–F22 | Differences between composed continuations are available for investigation. Geometric curvature requires an explicit construction |
| Quantum structure | F7,F8,F18,F19 | Alternating binary comparison and reversible transformations emerge. A full quantum representation requires further derivation |
| Primes and arithmetic | F4,F7,F11,F19 | Periods and decomposition can be investigated once the relevant construction is defined. [remaining text masked] |

At n16080: for retained record R, F_r={x:R(x)=r}. Force is R=r ⊨ q=y iff F_r≠∅ and ∀x∈F_r,q(x)=y. Compatible answers ∅ infeasible, {0} forced false, {1} forced true, {0,1} underdetermined. “Unknown remains a separate status concerning the…” [next line clipped].
At n16100, n16121 corresponding full horizontal table rows:
| Foundation | Expression | Meaning |
|---|---|---|
| F10–F11 Logic and programs | Constructed queries | Boolean consequences and finite constructions |
| F12 Formulation | (X,S,T,A,C) | Explicitly identifies every supplied choice |
| F13–F14 Derivation and equivalence | Justified constructions and equalities | What can be derived and in what sense it agrees |
| F15 Preservation | R⊢q | Which distinctions survive |
| F16 Force | R=r⊨q=y | What a particular retained value determines |
| F17 Derivability | Available Boolean queries | Which consequences can be constructed |
| F18 The turn | T_a(v)=v+B(a,v)a | Reversible transformation |
| F19 The crossing | T_a T_b T_a=T_{T_a(b)} | Composition and rewriting of transformations |
| F20 Trace | h | Ordered enacted interactions |
| F21 Trace becomes a query | Q_h(t)=view(ht) | Possible continuations become probes |
| F22 State emerges | Equivalence of observable futures | State through preservation of future distinctions |

The next line starts “The important dependency is that we can reach F22” but further text not fully in this interval. See raw frames and ledger. No original Lean source reconstructed from these screenshot reports.
