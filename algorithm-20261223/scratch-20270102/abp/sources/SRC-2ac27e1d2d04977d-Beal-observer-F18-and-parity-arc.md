# T03 / S08: observer inclusion, cost of acquisition, and selector-parity theorem

Working source-qualified reconstruction, based on the manually adjudicated registered pixel mosaics identified below. No report bodies are supplied by these captures: only visible native narrative, tables, equations, and artifact names. The native source's reported checks are not new Lean replays. Clock times are UI labels, not normalized UTC. Source-order direction is reverse playback; this supplement arranges mathematical dependence/visible chronological sequence.

## Earlier decay and return, before the feedback result
G00412 (366 s), G00410 (364 s), G00409 (362 s, partial), G00407 (360 s, partial), G00406 (358 s), G00404 (356 s).

For an original maximal silent comparison subspace R and transformed question space W, with dim(R intersect W)=j, dim(R+W)=2m-j. The additional rank and, under supplied uniform profile weighting, missing entropy is m-j. Let q=2^m. For transformations known and independently uniformly selected actors, a fixed initially forced nonzero question has present recoverability probability
$$F_{n+1}=\tfrac12 F_n+\tfrac1{2q}(1-F_n),\quad F_0=1,$$
$$F_n=\frac1{q+1}+\frac q{q+1}\left(\frac{q-1}{2q}\right)^n.$$
Uninterrupted survival is $S_n=2^{-n}$, exactly for every finite m. Present recoverability is different: a previously lost distinction can return. The difference $F_n-S_n$ is the probability of prior loss followed by return; at n=2 it equals $1/(4q)$. Mean requests until first loss equals 2; mean requests to restore after loss is $2^{m+1}$. This is a discrete process and not a derivation of a physical clock, Hamiltonian, radioactive decay, or actual thermodynamics. The diagram's right-side labels are clipped in G00407/G00409.

Source reported 256 two-pair checks, repair enumeration through three pairs, attaining construction through four, and Lean recovery component using existing `Obelisk.recovery_iff_constant_on_fibres`; full entropy and decay proofs in writing, full formalization and external priority outstanding. Visible key connection: reversible constituent operations → changes in recoverable distinctions → exact conditional entropy → orthogonality and signed quarter turns → rapid loss and delayed return. Selection/retention rules are supplied.

## Learning and Return: fixed and adaptive actors
G00402 (352 s), G00401 (350 s), G00400 (348 s), G00398 (346 s), G00396 (344 s), G00393 (340 s), G00391 (336 s, partial), G00390 (334 s), G00388 (332 s, partial), G00386 (330 s, 7:56 AM end).

Original $x=(Y,U)$, current $z=(O,W)$, actor $v=(a,c)$, operations other(a,b)=a+b mod 2 and change(a,b)=ab.
$$B(v,z)=a\cdot W+c\cdot O,\qquad T_v(z)=z+B(v,z)v.$$
For fixed actors $v_1,\ldots,v_n$, the entire visible history $\mathcal R=(O_0,\ldots,O_n)$ determines and is determined by $(Y,a_1\cdot U,\ldots,a_n\cdot U)$. Set $r=\operatorname{rank}(a_1,\dots,a_n)$. For fixed Y there are $2^r$ possible histories and $2^{m-r}$ hidden words per history; minimum additional width r. Under uniform input,
$$H(\mathcal R\mid Y)=r,\qquad H(U\mid\mathcal R)=m-r.$$
Original parity $s\cdot Y$ remains recoverable from every individual read iff $s\cdot a_i=0$ for all actors. Exactly $2^{m-r}$ such masks (including zero) and the same number of hidden words per history. Full acquisition r=m means every original nontrivial parity lost recoverability at least once, not necessarily all at a single time.

If d is endpoint rank of the final visible dependence on original hidden word, fixed-sequence admissible region:
$$0\le d\le r\le m,\quad n\ge 2r-d.$$
Every integer combination in region attainable with neutral padding, as stated by source. Under uniform,
$$n\ge 2H(\mathcal R\mid Y)-H(O_n\mid Y).$$
Complete acquisition and return costs 2m fixed actors vs m+1 adaptive. Both lower bounds even for visible-only return, attained full original profile return. Number of enacted turns is counted; observer retained record and actor selection not charged in this formulation.

Adaptive strategy in G00393: test successive coordinate directions. Before first visible change choose hidden component zero. Remember first changing coordinate h, then choose $v_i=(e_i,e_h)$. Original hidden bit $U_i=L_i+c_i\cdot O_{i-1}$. After m acquisitions construct accumulated difference $D=z+x$. First positive turn creates invariant $B(x,z)=1$, subsequent positive turns preserve. Since $B(D,z)=B(x+z,z)=1$, $T_D(z)=z+D=x$. If there were no changes, profile already restored. The observer still possesses the record; not reset of full observer-plus-profile system or erasure violation.

Report `symmetry-f18` source names: TurnHistory.same, TurnHistory.recovery, Feedback.invariant, Feedback.restore. 23 historical outputs reportedly matched byte-for-byte despite changed executable identifier; 12,288 fixed sequences; 87,380 adaptive full-profile input cases through eight pairs. Arbitrary-dimensional rank bound and full adaptive induction written only. Prior art Lee/Yannakakis finite-state identification; novelty of precise combination unestablished. G00391/G00388 right-sided headers incomplete.

7:56 end boundary (G00386) asks:
> What is the minimum information that must remain somewhere when every enacted transformation is reversible, the observed profile returns exactly, and the observer has acquired a previously hidden distinction?

## Resetting the Observer: retained record as resource
G00382 (326 s), G00381 (324 s), G00379 (320 s partial), G00377 (318 s partial), G00374 (312 s partial), G00372 (310 s), G00371 (308 s), G00370 (306 s, 8:01 AM boundary).

The source exact fixed-memory-width law is
$$N_{\min}=2m-\max(0,t-1).$$
Acquisition a and restoration b: $a\ge m$, $b+t\ge m$. For a=m, visible actor directions independent along realized branches. Completely silent forward pattern occurs for at most one hidden word, so completely silent reverse pattern is possible for at most one final record across experiment. If K is number of attainable final records for fixed Y,
$$2^m\le1+K(2^b-1),\quad K\le2^t.$$
If b+t=m and t>0, RHS $2^m-2^t+1<2^m$, contradiction. Consequently a+b+t≥2m+1 when t>0. Uniform initial hidden words conditional on visible Y and s=2m-N≥1 gives stated strict actual conditional entropy lower bound
$$H(M_{\rm final}\mid Y)>s.$$
Exact minimum Shannon entropy for every possible saving not established; fixed-width optimum stated exact.

Attaining m-bit observer: divide into t retained pairs and m-t to clear; acquire each, then reverse unwanted records, restore remaining profile with one accumulated difference (the final turn is unnecessary if t=0). Count m+(m-t)+1 for t>0; 2m for t=0. Restoring profile and retaining all yields m+1 turns/m bits, half (even m) 3m/2+1 and m/2 bits, retaining one 2m/1 bit, reset 2m/0. The comparison table header is partly cut in G00377/G00379. Diagram in G00374 right branch clipped.

`reset-f18` reports all profiles/retention widths through m=8, full permutation checks and every initial observer register state through m=5. Reset.forced, Reset.blank, Reset.bound; axiom receipt propext, Classical.choice, Quot.sound. Full silent-path implication, general attainment and strict entropy inequality written rather than formalized end-to-end. Bennett 1973 identified as existing reversible-computing antecedent; no publication priority established. No physical temperature, energy, duration, Planck constant or heat derived.

Next reduction at 8:01: observer itself built from the same profile and F18 operation language, all observer actions counted. Prior advantage depends on external free record/controller.

## Counting Every Turn: visibility vs direct access
G00363 (298 s), G00361 (296 s), G00360 (294 s), G00359 (292 s), G00357 (290 s partial), G00353 (284 s), G00351 (282 s partial), G00350 (280 s), G00349 (278 s, 8:10 boundary).

The source lower bound for original visibility count h and observer visibility count w: original actor matrix A rank m, comparison strings b with Ab=0 when original visible returns; at least 2^m strings, so $h\ge2m$. Observer blank → acquisition stage → t retained bits requires $w\ge2m-t$. At most j shared visible-direction turns; $h+w\le n+j$. Thus
$$n\ge\max(2m,4m-t-j),\qquad \frac Nm=\max(2,4-\tau-\gamma),\quad\tau=t/m,\ \gamma=j/m.$$
This is stated as exact for the earlier shared-visible-direction budget. Explicit actor counterexample $v=(1,0,0,1)$, comparison L=U:
$$(Y,U,0,0)\mapsto(Y+U,U,0,U).$$
Observer visible still zero but hidden acquired. No-change-of-visible-word restriction is not access prohibition.

Stricter contact counts whenever $a\ne0$ and $(d,e)\ne(0,0)$. For $j\ge\max(0,2t-m)$, previous exact result is $N=L+1$ at j=2m-t-1 and L otherwise; full reset t=0 gives 2m+2 at j=2m-1. At this point the remaining t/j range still open. Exceptional rank argument: $k=\operatorname{rank}\{(a_i,c_i)\}$, full comparison-string rank exactly k, n≥2k. Short 2m+1 solution forces k=m, visible projection injective on full original actor span, so a=0 implies c=0. Observer-only actions cannot import new distinctions.

Exact seven-turn two-pair constructions, actors compact binary IDs (not actual report source):
- A reset with one direct contact: 18,1,98,5 (full profile recoverable), then 102,5,18.
- B retain one hidden answer with no contact: 98,3,18,5 (full profile recoverable), then 5,98,1.
Both reportedly executed in native .obl adapter/Core. Equal costs 4m-t-j=8-1=7 for different uses of resource; no universal preference for seven.

`joint-reset-f18` reported 251 configurations per rule, 453,896 input/config checks per rule, 907,792 combined; strict unresolved range constructions are upper bounds, not optimality. Joint.core, Joint.movement, Joint.writing, Joint.total supporting Lean results reported. Full derivation and general attaining constructions written only at this point. G00351/G00357 clipped diagram/header. The physical implication explicitly separates possible comparison, ability to change hidden profile, ability to change visible record; no actual causal cone or gravitation.

## Why Seven Appears: exact strict-access extension and Fano geometry
G00349 (278 s, 8:10 boundary), G00338 (266 s), G00336 (264 s), G00330 (256 s, partial, 8:18 boundary).

Ten-page report Why Seven Appears. Strict-access problem: both profiles consist of m supplied positive pairs, original visible Y and hidden U, observer blank, F18 turns only and each counted. At some stage the visible record determines original profile, final original profile must return exactly, observer retains t specified original hidden answers, at most j direct comparisons with original hidden answers involving observer. Define $L=\max\{2m,4m-t-j\}$. Report's completed written law:
$$N(m,t,j)=\begin{cases}
L+1&t<m,\ j=2m-t-1,\\
L+1&t=m,\ m-j\in\{1,3,5\},\\
L&\text{otherwise}.
\end{cases}$$
No remaining unmatched upper/lower bounds in this specific written formulation. The first attainable odd equality case gives Fano incidence, source says, under this model. G00338 shows strict-access 21-row actor sequence's tail, endpoint $(Y,U,0,0)\mapsto(Y,U,U,0)$, seven observer-writing directions 15,48,63,64,79,112,127 (all nonempty binary sums of 15,48,64). 16,384 possible 14-bit profiles passed direct evaluation, native adapter and all 7 recovery assertions, full endpoint matrix Lean with propext (source report).

Conditional family: for each uniform Y choose unique U making all original-visible-direction comparisons silent; remaining answers CY, rank 3. Each single balanced, every pair independent; triples split 7 collinear, entropy 2, 28 noncollinear, entropy 3. Whole joint entropy 3, total correlation 7-3=4 bits undetected by pairwise mutual information. Retain any two; one additional forced at Fano line, 4 balanced. On specified invariant spaces, displayed source law
$$H(Q\mid R)=1\Longleftrightarrow JT_Q=-T_QJ\Longleftrightarrow(JT_Q)^2=-I.$$
Under unrestricted uniform input the seven observer-writing comparisons are jointly independent: the three-bit conclusion is for conditional family, not all inputs. Source explicitly says this is model-dependent structural necessity, not a physical law for seven. G00330 diagram right branch clipped, but user message visible:

> 01a29754-1262-7461-9a01-6fe4569fbb0f
>
> You checked this session yes? Don’t want to interrupt your flow but could be massively consequential

This is direct identification by user; the answer says it reopened actual session history. The original antecedent transcript is still not available from our independent source searches. Do not conflate with historical archives.

## 8:19 AM and following: The Price of a Parity
G00326 (252 s), G00325 (250 s), G00324 (248 s), G00322 (246 s), G00319 (242 s partial), G00317 (240 s), G00315 (238 s), G00314 (236 s).

The source converges two rigidity-at-equality instances: conditional entropy, simultaneous orthogonality, hidden answer cube, rigidity at optimal change budget ↔ F18 entropy, binary self-orthogonality, seven comparisons generated by three independent bits, Fano geometry at optimal turn budget. Question: when .obl expression attains minimum recovery cost, what extra algebraic/geometric/informational structure is forced? Unrestricted P vs NP open; separation distinct from finite lower bounds.

Ten-page report The Price of a Parity. For independent selector conjunctions $Y_i=\prod_{j=1}^{m_i}x_{ij}$ and binary record Q=AY with free other, affine combinations/constants, arbitrary reuse and mixing, arbitrary output width, charge only nonlinear change. Reported exact direct cost:
$$\operatorname{MC}(AY)=\sum_{i:A_{\cdot i}\ne0}(m_i-1).$$
For common m and l used selector answers, l(m-1). Mixed record (a+b,b+c,a+c) rank 2 but cost 3(m-1) vs ordinary (a,b) 2(m-1). At width two arbitrary free decoder cannot avoid this because all permutations of four words affine; wider nonlinear recoding possible, no automatic extension. Single parity a+b+c costs just as much as all seven; exists an optimum exposing them all, not every optimal circuit necessarily exposes them. G00319 table header clipped.

Central reduction: shared circuit outputs free XOR combinations F(X) and G(X,Z) for disjoint raw variables. If s paid products and F independent of Z:
$$s\ge MC(F)+D_\oplus(G(x,\cdot))-1$$
for each fixed x. If signed mean of G(x,Z) for uniform Z has reduced denominator $2^p$, $s\ge MC(F)+p$. First product using remaining z has input z+u(X,Z'); branch on value b and substitute z=b+u, removes product but preserves F(X) everywhere on both branches. Each leaf retains at least MC(F) gates and each branch halves signed average.

For independent conjunctions,
$$\mathbb E[(-1)^{Y_1+\cdots+Y_k}]=\prod_i\frac{2^{m_i-1}-1}{2^{m_i-1}},\qquad MC(Y_1+\cdots+Y_k)=\sum_i(m_i-1).$$
Odd numerator/no cancellation, no required primality. Projection onto quotient by span of any nonzero column type v deletes those selected blocks and preserves all others, then protected F and XOR of selected comparisons allow additive bound. Equal-rank cost excess $\Delta=(\ell-r)(m-1)$, equality when coordinate subspace. The screen explicitly says arbitrary XOR direct-sum additive complexity false; antecedent CslibFrontier's counterexample, parity decision tree granularity theorem Chistopolskaya/Podolskii, specific candidate simultaneous-output theorem priority not established.

Join with actual F18: $Y=a\cdot1+b\cdot16+c\cdot64$, $U=a\cdot15+b\cdot48+c\cdot64$ (fixed binary masks; arithmetic XOR). 21 actual turns, seven comparison order a,b,a+b,c,a+c,b+c,a+b+c. 64 raw inputs in two-link-selector example matched. Fixed F18 actor linear XOR adds no paid change: (3(m-1)) nonlinear operations and 21 enacted turns are different resources.

Verification report 23 historical native responses matched, 128 Fano subsets, all 8 decision words/subset, 64 composed raw inputs, odd-weight denominator identities through 9 variables; 8 named supporting Lean declarations `ParityCost.pivot`, `step`, `split`, `product`, `obstruct`, `force`, `cutScale`, `cost`. Pivot no axioms. Entire arbitrary circuit normalization into substitution tree and binary-matrix projection induction not yet encoded end-to-end in Lean at this boundary. The adjacent 8:36 AM answer reports later full optimum formalization, preserved in the previous supplement, and must not be retroactively imposed on this older reported status.

## Explicit remaining gaps

All partial intervals are still open in the canonical ledger; clipped diagram right branches, table headings or hidden columns are not completed from mathematical context. Source references to artifacts, prior papers and named declarations are preserved, not evidence those files themselves are recovered. The later 179-page SymTFT and 243-page/44,996-word reports remain unresolved separate T04 gaps.

## Foundational actor-label and entropy-disk antecedent (newly reconciled)
G00422 (382 s, partial), G00421 (380 s), G00420 (378 s), G00418 (376 s, partial), G00417 (374 s, partial), G00416 (372 s), G00414 (370 s), G00413 (368 s). This is the source immediately before the decay/return section above, not a new independent theorem.

For profile (Y,U), actor (A,C), supplied m positive pairs silent across, F8/F18 gives $L=A\cdot U+C\cdot Y$, $O=Y+LA$. Exactly $Y\in\{O,O+A\}$; known nonzero A admits both original possibilities, A=0 only one. Uniform independent profiles and actors give $H(Y\mid O,A,C)=1-2^{-m}$. Hide actor, q=2^m, and
$$\Pr(Y=O\mid O)=\frac{q+1}{2q},\qquad\Pr(Y=O+a\mid O)=\frac1{2q}\quad(a\ne0).$$
$$H(Y\mid O)=1+\frac m2-\frac{q+1}{2q}\log_2(1+1/q)-\frac m{2q}.$$
The identical reversible turn has zero loss for full transformed profile plus actor, at most one bit for specified half plus actor, extensive missing entropy for same half with actor concealed. Not intrinsic entropy per turn.

For nonzero mask s, $X_s=(-1)^{s\cdot Y}$, retain O and actor information F:
$$\mathbb E[X_s\mid O,F]=(-1)^{s\cdot O}\Pr(s\cdot A=0\mid F).$$
Write $p=\Pr(s\cdot A=0\mid F)$; supplied operational identification gives $d=0$, $U=1-p^2$, $V=p^2$, $H=h_2((1-p)/2)$, $r^2=1-p^2$. Uniform concealed actor p=1/2 yields U=3/4, V=1/4, r=√3/2 and H2(1/4)=0.811278124459... This is the specific experiment's disk, not inferred physical significance.

The other session's identity is displayed as $d^2+U+V=1$, $d=|\mathbb EX|$, $U=\mathbb E[1-\mathbb E[X\mid R]^2]$, $V=\mathrm{Var}(\mathbb E[X\mid R])$. With P projection onto retained-record functions, T signed multiplier, J=2P-I, on smallest invariant space generated by visible functions:
$$H(Y\mid R)=1\iff PTP=0\iff JT=-TJ\iff(JT)^2=-I.$$
Quarter-turn condition in actor-labelled setup is $s\cdot A=1$ for every admitted actor A; exists such s iff zero is not in binary affine span of admitted A. F18 turn itself squares to identity; quarter turn is representation from conditional projection/answer sign. G00422 comparison table and G00418/G00417 right-hand entropy column headings clipped; no guessed missing pixels.

With b actor bits retained and k dependent additional original-answer bits (1≤k<m), exact criterion $b+k\ge m+1$. For each label S of possible nonzero directions, $1+|S|\le2^k$, covering all nonzero directions yields $2^b(2^k-1)\ge2^m-1$. Attain by first m-k+1 actor bits, ask k-1 remaining answer bits and one original coordinate at positive retained prefix to infer L, zero-prefix needs no correction. One fixed original-answer function independent of actor needs m bits: choose any distinct y,z and O=y,A=y+z, both feasible; thus injective. Exact width separation only, not circuit-size or time-complexity separation.
