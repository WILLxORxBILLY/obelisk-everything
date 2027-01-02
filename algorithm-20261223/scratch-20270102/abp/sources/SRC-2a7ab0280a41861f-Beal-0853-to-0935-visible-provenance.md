# T03 / S08: reverse-scroll anchors for the entropy, computation and recurrence arc

**Evidence type:** screen recording reconstruction, not rollout export. S08 playback time runs upward through the conversation, so display chronology runs in reverse of these capture offsets. The recorded clock values below are displayed by the native UI, not normalized to UTC. Each gap has endpoint-frame IDs and SHA-256 hashes in `MOSAIC-RECEIPTS.csv`; the associated mosaic is saved verbatim. Written quotations and formulas below are pixel transcriptions, with ordinary Markdown/LaTeX delimiters normalized. No raw original tokenization, unrendered source, unseen message, report body, collapsed execution detail, or hyperlink target is claimed. The source assistant's verification/priority claims are transcribed, not independently replayed here.

## 8:36 AM → 8:47 AM: force, shared nonlinear control, exact memory cost

**G00300 (S08, 218 s); G00304 (224 s, partial).**

> The advance in this pass is that the computational foundation beneath the selector–entropy–Fano connection has progressed from a written argument with supporting certificates to a general Lean-verified optimum.

> Yes. I found and checked the original session 01a29754-1262-7461-9a01-6fe4569fbb0f, including its final entropy, orthogonality, recovery and computational complexity results. I also traced its connection to the December 12–17 work.

This is an in-thread citation to the earlier entropy session, not proof that we have its bytes. The screenshot names the new eight-page mobile report **Entropy and the Cost of Recovery**. The visible construction takes `b` control bits and `d` private pairs, with arbitrary reuse, free XOR, a record of width `w` and unrestricted final decoder:

$$D=x_1x_2\cdots x_b,\qquad Y_i=(u_i\oplus D)c_i.$$

$$C(b,d,w)=\begin{cases}
\infty&w<d,\\
b-1+2d-w&d\leq w\leq 2d,\\
\max(0,b+2d-w)&w>2d.
\end{cases}$$

G00304 shows the antecedent dyadic parity mechanism and separate Fano-plane specialization:

$$\mathbb E[(-1)^f]=\frac{2^{m-1}-w}{2^{m-1}},\quad Q=(a+b,a+c,b+c),\quad MC(Q)=3(m-1).$$

The source names `Shared.threePairs` as the general common-block-length Lean declaration. It compares two rank-two records `R_1=(a,b)`, `R_2=(a+b,b+c)` under the same weighting, with costs `2(m-1)` and `3(m-1)` and ratio 3/2. The screenshot table's rightmost column header is clipped; the original document remains missing.

## 8:53 AM: inverse law for hidden control-group sizes

**G00297 (214 s, partial), G00292 (206 s), G00290 (204 s), G00289 (202 s).**

> The single-point theorem generalizes. More importantly, the generalization is invertible.

Visible report: **Recovering the Control Sizes**, seven pages. Ten input bits, A splits eight controls into groups 2+6; B into groups 4+4. Both have identical answer distribution, entropy, essential inputs, and minimum single-output cost.

| Record width | A · 2+6 | B · 4+4 |
|---:|---:|---:|
| 1 | 7 | 7 |
| 2 | 6 | 6 |
| 3 | 6 | 6 |
| 4 | 5 | 5 |
| 5 | 4 | 4 |
| 6 | 3 | 3 |
| 7 | 2 | 3 |
| 8 | 1 | 2 |
| 9 | 1 | 1 |
| 10 | 0 | 0 |

The general law displayed in G00290 assumes sorted control sizes \(2\le b_1\le\cdots\le b_k\), \(r\) additional raw bits:

$$N=\sum_{i=1}^k b_i+k+r,\qquad S_j=\sum_{i=1}^j(b_i-1),\qquad J(s)=\max\{j:S_j\le s\}.$$

$$W(s)=\max(1,N-s-J(s)),\quad C(w)=\min_{0\le j\le k}\max(S_j,N-w-j),\quad p_j=N-\sum_{i=1}^j b_i.$$

> The recovered structure is the group-size multiset within this specified family. Individual input identities and internal circuit layouts remain underdetermined.

The source permits arbitrary mixing, shared computation and unrestricted decoder, and states two necessary constraints on some subset \(U\) of the groups:

$$N\le s+w+|U|,\qquad\sum_{i\in U}(b_i-1)\le s.$$

It derives the general tradeoff \(W(s-1)\le W(s)+2\), equivalently \(C(w+2)\le C(w)-1\) where finite and positive. The stated proof removes the last paid change and prints its two factors for the free decoder to restore the product. The graph extension using the chromatic number \(\chi_h\) displays

$$\log_2\chi_h\le w+2\max(0,s-N+h).$$

Reported 22 native programs, 4,480 inputs/budgets, 5,144 independently enumerated profiles and 5,144 successful group-size reconstructions, 0 duplicate profiles or placeholder axioms. Matching upper constructions, inversion, two-bit limit, and chromatic extension are written proofs; formalization covers the shared-circuit lower bound and collision consequence, not all claims. The referenced external preprint is displayed as Braulov et al., *Explicit Lower Bounds on Multiplicative Complexity* (Dec 14, 2026); citation target not captured. It is an antecedent to the restriction method, not proof of the new theorem's priority.

The preceding answer (G00297) reports direct parity construction across all 128 subsets of the seven questions, rank-dependent costs \(C=b-1+2^d-2^{d-r}\); 65,536 native assignments, 32,904 odd Boolean control graphs and 691,920 small-case gate/kernel combinations. The exact width theorem's full formalization is outstanding. Last table heading clipped; retain gap.

## 8:59 AM → 9:05 AM: two constructions with identical full exact costs, separated by entropy and success

**G00287 (200 s), G00282 (194 s, partial).** Report: **Equal Costs and Unequal Entropy**, eight pages.

$$M=A\oplus t(A\oplus B),\qquad P=U\oplus e_1 1_{\{X=0\}}.$$

Each takes \(2k+1\) input bits and returns k answer bits; each has reversible extension, uniform output under uniform inputs. Visible exact curves:

$$C(w)=\begin{cases}\infty&w<k\\ k&w=k\\ \max(0,2k+1-w)&w>k\end{cases}$$
$$C_{\rm zero}(w)=\begin{cases}2k-w&1\le w\le k\\\max(0,2k+1-w)&w>k.\end{cases}$$

For k=2 the screenshot contrasts the selector and first A bit (conditional entropy 1.5000 bits, whole-answer success 37.5%) with both A bits (1.5488 bits, success 62.5%). Equal record width and cost. Reported four named Lean statements passed: two-point circuit restriction, shared-selector lower bound, explicit failure-of-force witness, whole-word recovery lower bound. 24 native programs, 2,112 input/budget combinations, 29,586 distinct affine kernel subspaces, zero entropy/guessing formula disagreement or placeholder axioms. General entropy and guessing formulas have written mathematical proofs, not full Lean formalization. The table success header remains clipped in G00282.

> Exact force, entropy reduction and successful prediction are three distinct optimization problems that can diverge enormously inside the same underlying system.

## 9:07 AM → 9:10 AM: entropy plateaus under arbitrary reversible operation

**G00277 (188 s), G00274 (186 s), G00273 (184 s, partial), G00272 (182 s), G00270 (180 s), G00268 (176 s).** Report titles: **Entropy of a Rare Reversal**, four pages; **Entropy and Reversible Cycles**, five pages.

For selector, let d=k-s:

$$H_M(s)=\begin{cases}(d+1)/2&d\ge2\\h_2(1/4)&d=1\\0&d=0;\end{cases}
\qquad H_P(s)=\begin{cases}h_2(2^{-k-1})&s<k\\0&s=k.\end{cases}$$

The source generalizes to any fixed-point-free involution \(\pi\) with \(\pi^2=I\), \(\pi(u)\ne u\), and

$$Y=\begin{cases}U&X\ne0\\\pi(U)&X=0.\end{cases}$$

For k≥4 the lower bound survives allowing each printed record coordinate Boolean degree at most k. Arbitrary pairing may require more than k changes for exact recovery: the sharp endpoint k holds for the original fixed-mask reversal. The accounting identity for uniform same-width answer/record:

$$H(Y\mid R)=H(R\mid Y)+H(Y)-H(R)=H(R\mid Y)+k-H(R).$$

This distinguishes variation within an answer from loss of record diversity. G00273 reports 159,744 exact two-bit record representatives; complete Lean entropy theorem outstanding. The rare-reversal table cells clip at the right.

For arbitrary permutation P, with independent k+1 control bits, let \(m=2^k, M=2^{k+1}\), t the number of moved words. The source states for every budget below k:

$$\varepsilon_{\min}=\frac{t}{mM},\qquad H_{\min}(Y\mid R)=\frac{t}{m}h_2(1/M).$$

$$\Delta_P=\{u\oplus P(u):u\in\mathbb F_2^k\},\quad r=\dim_{\mathbb F_2}\operatorname{span}(\Delta_P),\quad C_{\rm exact}\ge k+r-1.$$

The bound is stated attainable at every rank 1 through k; cycle length L implies \(r\ge\lceil\log_2L\rceil\). Cheapest nonidentity \(C_{\rm exact}=k\) iff \(P(u)=u\oplus v\) for fixed \(v\ne0\). Two-coordinate quarter-turn construction runs 00→10→01→11→00. 448 native evaluations. General displacement bound, rigidity, permutation entropy theorem written proofs, formalization and external priority verification outstanding.

## 9:13 AM → 9:15 AM: arithmetic of minimum recurrence cost

**G00267 (174 s), G00265 (172 s, partial), G00264 (170 s, partial), G00263 (168 s), G00262 (166 s).**

Report: **The Cost of a Period**, five pages. For invertible affine \(P(u)=Au+c\) (nonidentity) in the declared trigger model:

$$C_{\rm exact}(P)=k+\operatorname{rank}(A-I).$$

For arbitrary permutations, \(r=\dim\operatorname{span}\{P(u)\oplus u\}\) implies \(C_{\rm exact}\ge k+r-1\); equality requires all cycles even. Any odd cycle forces \(C_{\rm exact}\ge k+r\). The minimum additional cost of an odd prime-period p is \(\operatorname{ord}_p(2)\). Composite period n uses

$$D(n)=\min_{\substack{n=a_1\cdots a_j\\a_i>1,\ \gcd(a_i,a_l)=1\ (i\ne l)}}\sum_i\operatorname{ord}_{a_i}(2).$$

A bug is explicitly documented: repeated factors were initially allowed. Period nine exposed it because two independent three-cycles still have joint period three. Corrected LCM condition; 77 takes 13 instead of 30 dimensions by splitting into 7×11. Multiple appearances of seven share the same binary structure and must not be counted as independent physical evidence. G00265/G00264 clip table headers. Verification report: 1,368 affine permutations (24 two-bit, 1,344 three-bit), 23 native nonidentity two-bit constructions, 736 input evaluations, zero reconstruction/rank disagreements.

> The physical interpretation remains open. There is no derivation here of gravity, Planck-scale structure, the Riemann hypothesis or a universal causal geometry.

The next report, **From Entropy to Returns**, states for \(n=2^a m\), m odd and D(1)=0,

$$L(a)=\begin{cases}0&a=0\\2^{a-1}&a>0\end{cases},\quad d_{\min}(n)=D(m)+L(a),\quad C_{\min}(n;k)=k+D(m)+L(a)-1_{\{a>0\}}.$$

Requirement \(k\ge d_{\min}(n)\). Mixing odd and power-of-two components in a block cannot improve minimum according to the source.

## Entropy to fixed-point counts to cycles: 9:15 through 9:35 AM

**G00259 (162 s, partial), G00258 (160 s, partial), G00253 (154 s, partial), G00252 (152 s), G00250 (150 s).**

For trigger-model conditional entropy H(j) of repeated P and fixed words F(j):

$$F(j)=2^k\left(1-\frac{H(j)}{h_2(2^{-k-1})}\right),\quad F(j)=\sum_{d\mid j}dc(d),\quad c(n)=\frac1n\sum_{d\mid n}\mu(n/d)F(d).$$

$$Z_P(z)=\exp\left(\sum_{j\ge1}\frac{F(j)}j z^j\right)=\prod_{d\ge1}(1-z^d)^{-c(d)}.$$

$$Z_P(z)=\exp\left[2^k\sum_{j\ge1}\left(1-\frac{H(j)}{h_2(2^{-k-1})}\right)\frac{z^j}{j}\right].$$

Example P(a,b,c,d)=(a⊕1,b⊕a,d,c⊕d) has order 12 and cycles of lengths 4 and 12, so \(Z_P(z)=1/((1-z^4)(1-z^{12}))\). G00258 reports 323,930 affine permutations in dimensions 1–4 and 3,072 native evaluations; Riemann zeta distinct from finite dynamical zeta. No independent prime/orbit correspondence. The two table headers and end of arrow formula are clipped, accordingly partial.

Then an untriggered comparison yields the exact affine entropy-deficit law

$$1-H(B_j\mid A)=2^{-r_j};\quad C_{\rm exact}(P^j)=k-\log_2(1-H(B_j\mid A))$$

for nonidentity power in the triggered model. General inequality

$$H(B_j\mid A)\ge 1-\Pr[D_j=D'_j]$$

with independent displacement draw D′ and equality iff displacement is uniform on an affine subspace. The source explicitly notes 448 nonlinear three-bit permutations attaining equality: affine displacement distribution is not affine dynamics. Rightmost table column incomplete. At six compositions pooled entropy 1 but conditional on mask zero; twelve compositions return all 16 words. G00252 reports mask-toggle, signed return count and binary specialization Lean passed, 3,072 comparisons, all 12 powers, 40,576 additional maps/permutations, 0 equality disagreements, no placeholder axioms. Full Lean entropy inequality/equality proof outstanding.

> The most consequential finding is that the same binary comparison reveals recurrence under one conditioning and geometry under another.

## 9:35 AM: correlated sampling, reversibility and irreversible entropy

**G00250 (150 s), G00248 (148 s, partial), G00247 (146 s).** Report: **Which Sampling Laws Are Forced?**, five pages.

Under correctness for every reversible operation, the visible table says uniform mask distribution is forced; uniform input words is conditional; independence no; uniform inputs given independence yes; independent uniform sampling given uniform inputs and correctness for every deterministic map yes. Neither spatial geometry nor physical clock forced.

Reference u: draw X uniformly. If X=u choose zero mask; otherwise choose uniformly among masks distinguishing X from u; compare selected parity before/after. Uniform marginals. N=2^k, minimum pair support \(1+N(N-1)/2\) and

$$H_{\min}(X,A)=k+(1-2^{-k})(k-1).$$

The source specifically states the savings concern support and entropy, not necessarily sample complexity. G00248 rightmost table header clipped and remains open.

For arbitrary finite deterministic P on equal input/output sets, define

$$F=\#\{x:P(x)=x\},\quad d(u)=\#\{x:P(x)=u\},\quad S(u)=\frac{F+1-d(u)}N.$$
$$F=\sum_u S(u),\qquad d(u)=1+F-NS(u).$$

Reversibility iff S constant. Under uniform inputs,

$$p(u)=d(u)/N;\quad H(P(X))=-\sum_u\frac{d(u)}N\log_2\frac{d(u)}N;\quad H(X\mid P(X))=\frac1N\sum_ud(u)\log_2d(u).$$

Image size \(\#\{u:d(u)>0\}\). The visible eight-state progressive-loss table reports multiplicities starting (1,1,1,1,1,1,1,1), ending (8,0,0,0,0,0,0,0); loss sequence 0.0000, 0.2500, 0.5944, 1.0000, 1.4512, 1.9387, 2.4564, 3.0000 bits at compositions 0–7. The actual final equation at the bottom is partly covered by the UI arrow; see neighboring capture to disambiguate. This sequence connects force and recurrence to irreversibility without introducing a physical clock.
