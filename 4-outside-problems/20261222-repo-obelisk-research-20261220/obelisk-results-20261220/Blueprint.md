# Obelisk blueprint · 273 statements

[Research register](index.html) · [Reading edition](Results.md) · [Coverage](Coverage.md)

These are statements from the six frozen v7 blueprint chapters. The blueprint includes elementary lemmas, known results, conditional interpretations and candidate contributions. The original files contain the mathematical context, definitions, named formal references and proof text where supplied. This extraction preserves the source TeX. It strips reference metadata from the body and lists the first formal reference separately. Chapter-specific TeX macros may require the source definitions.

## Content · 36

### BP-content-1 · Smoke test

For every real $x$, $0 < e^{x}$.

[Original lemma · line 45](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L45) · `ObeliskV6.Smoke.exp_pos_smoke`

### BP-content-2 · Reindexing

For every $k \in \mathbb{Z}/n$, $\sum_{b} f(b + k) = \sum_{b} f(b)$.

[Original lemma · line 71](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L71) · `ObeliskV6.Sums.fsum_shift`

### BP-content-3 · The loop sum kills coboundaries

For every $n$, every $\beta$ and every $a, c$: $I_{\delta\beta}(a,c) = 0$, exactly.

[Original lemma · line 103](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L103) · `ObeliskV6.Cocycles.loop_kills_coboundary`

### BP-content-4 · Pentagon, exact form

$h(b,c,d) - h(a+b,c,d) + h(a,b+c,d) - h(a,b,c+d) + h(a,b,c) = -n \lfloor (a+b)/n \rfloor \lfloor (c+d)/n \rfloor$.

[Original lemma · line 123](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L123) · `ObeliskV6.Cocycles.Cyclic.h_pentagon_exact`

### BP-content-5 · $h$ is a 3-cocycle

For every $n \ge 1$ the pentagon sum of $h$ is $0$ modulo $n$.

[Original theorem · line 136](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L136) · `ObeliskV6.Cocycles.Cyclic.h_pentagon`

### BP-content-6 · Loop value

For every $n \ge 1$: $I_h(a,c) = -a c$, exactly, in units of $1/n$.

[Original lemma · line 149](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L149) · `ObeliskV6.Cocycles.Cyclic.loop_value`

### BP-content-7 · $h$ is not a coboundary, integer cochains

For every $n \ge 2$ there is no $\beta : D^2 \to \mathbb{Z}$ with $h \equiv \delta\beta \pmod n$.

[Original theorem · line 162](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L162) · `ObeliskV6.Cocycles.Cyclic.h_not_coboundary`

### BP-content-8 · $h$ is not a coboundary over $\mathbb{Q}/\mathbb{Z}$

For every $n \ge 2$ there is no $\beta : D^2 \to \mathbb{Q}$ with $h/n - \delta\beta$ integer-valued.

[Original theorem · line 175](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L175) · `ObeliskV6.Cocycles.Cyclic.h_not_coboundary_Q`

### BP-content-9 · Lemma 0: the case $n = 3$

On $\mathbb{Z}/3$, $h(a,b,c) = -a \cdot [b + c \ge 3]$ is a 3-cocycle with loop sum $-ac$ modulo $3$, and it is not a coboundary over $\mathbb{Q}/\mathbb{Z}$. Cited, not proved: this $h$ is the boundary associator of Kapustin and Saulina (arXiv:1008.0654v2, §5.3).

[Original corollary · line 188](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L188) · `ObeliskV6.Cocycles.Cyclic.lemma0_h, ObeliskV6.Cocycles.Cyclic.lemma0_pentagon, ObeliskV6.Cocycles.Cyclic.lemma0_loop, ObeliskV6.Cocycles.Cyclic.lemma0_not_coboundary, ObeliskV6.Cocycles.Z3.not_coboundary_QZ`

### BP-content-10 · Lemma 4: a 4-cocycle on $\mathbb{Z}/2 \times \mathbb{Z}/2$ that is not a coboundary

In units of $1/2$, $\pi(a,b,c,d) = a_1 b_2 c_2 d_2$ is a 4-cocycle on $G = \mathbb{Z}/2 \times \mathbb{Z}/2$. No $\beta : G^3 \to \mathbb{Q}$ has $\pi/2 - \delta\beta$ integer-valued. Cited, not proved: that such a class is one of the data of a fusion 2-category (arXiv:2411.05907, Theorem A).

[Original theorem · line 202](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L202) · `ObeliskV6.Cocycles.Z2xZ2.pi_cocycle, ObeliskV6.Cocycles.Z2xZ2.J_kills_coboundary, ObeliskV6.Cocycles.Z2xZ2.J_pi, ObeliskV6.Cocycles.Z2xZ2.pi_not_coboundary, ObeliskV6.Cocycles.Z2xZ2.pi_not_coboundary_Q`

### BP-content-11 · Lemma 5: four braided structures on $\mathrm{Vec}_{\mathbb{Z}/2}$ in the ansatz

In the ansatz $\omega = 4w \cdot abc$, $c = t \cdot ab$ (units of $1/8$) both hexagon equations hold for exactly $(w,t) = (0,0), (0,4), (1,2), (1,6)$, that is $q(1) \in \{1, -1, i, -i\}$, and $\omega(1,1,1) = q(1)^2$. The twisted associator $abc/2$ is not a coboundary over $\mathbb{Q}/\mathbb{Z}$: it is $-h$ for $n = 2$. The swap $(w,t) \mapsto (w+1, t+2)$ exchanges the plain pair with the twisted pair; it is not an involution on the four. Cited, not proved: completeness up to braided equivalence (Drinfeld, Gelaki, Nikshych and Ostrik, arXiv:0906.0620, Prop.~2.41).

[Original theorem · line 215](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L215) · `ObeliskV6.Cocycles.BraidedZ2.braidings, ObeliskV6.Cocycles.BraidedZ2.twist_is_q_sq, ObeliskV6.Cocycles.BraidedZ2.omega_not_coboundary_Q, ObeliskV6.Cocycles.BraidedZ2.swap_exchanges, ObeliskV6.Cocycles.BraidedZ2.swap_sq_not_id`

### BP-content-12 · Lemma 10: $h$ on $\mathbb{Z}/3$ admits no braiding

No $c : (\mathbb{Z}/3)^2 \to \mathbb{Q}$ makes both hexagon expressions of $h/3$ integer-valued. Controls: the same equations accept the twisted $\mathbb{Z}/2$ associator, and in the ansatz on $\mathbb{Z}/n$ they have $2, 4, 3, 8, 5$ solutions for $n = 1, \dots, 5$. Cited, not proved: the hexagon axioms (arXiv:0906.0620, §1.1); the scalar form is not cited.

[Original theorem · line 229](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L229) · `ObeliskV6.Cocycles.Hexagon.no_braiding, ObeliskV6.Cocycles.Hexagon.z2_twisted_braids, ObeliskV6.Cocycles.Hexagon.ansatz_table`

### BP-content-13 · $L_d$ is an isotropic subgroup, every $n$

For every $n$ and every $d \mid n$: $n \mid ab$ on $L_d$, and $L_d$ contains $0$ and is closed under addition modulo $n$.

[Original lemma · line 255](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L255) · `ObeliskV6.Forms.Hyperbolic.Ld_isotropic, ObeliskV6.Forms.Hyperbolic.Ld_zero, ObeliskV6.Forms.Hyperbolic.Ld_closed`

### BP-content-14 · Different divisors, different subgroups

For $n \ge 1$ and divisors $d, d'$ of $n$: if $L_d$ and $L_{d'}$ have the same elements then $d = d'$.

[Original lemma · line 268](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L268) · `ObeliskV6.Forms.Hyperbolic.Ld_distinct`

### BP-content-15 · The Lagrangian subgroups are the $L_d$, $n \le 7$

For $n = 1, \dots, 7$: each $L_d$ has $n$ elements, every Lagrangian subgroup is an $L_d$, and their number is the number of divisors of $n$: $1, 2, 2, 3, 2, 4, 2$. Cited, not proved, for general $n$: Etingof, Nikshych and Ostrik, arXiv:0909.3140, Prop.~10.3.

[Original theorem · line 288](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L288) · `ObeliskV6.Forms.Hyperbolic.Ld_size, ObeliskV6.Forms.Hyperbolic.count_eq_divisors, ObeliskV6.Forms.Hyperbolic.all_are_Ld`

### BP-content-16 · Lemma 2: $n = 2, 3, 4$

The hyperbolic metric group has $2, 2, 3$ Lagrangian subgroups for $n = 2, 3, 4$. For $n = 2$ they are $\{0, (0,1)\}$ and $\{0, (1,0)\}$.

[Original corollary · line 302](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L302) · `ObeliskV6.Forms.Hyperbolic.count_Z2, ObeliskV6.Forms.Hyperbolic.count_Z3, ObeliskV6.Forms.Hyperbolic.count_Z4, ObeliskV6.Forms.Hyperbolic.list_Z2, ObeliskV6.Forms.Hyperbolic.subs_enumeration_agrees`

### BP-content-17 · Quadratic, symmetric and alternating counts differ

The self-orthogonal subgroups of order $n$ of $\mathbb{Z}/n \oplus \mathbb{Z}/n$ number $(2,3,3)$, $(2,2,4)$, $(3,5,7)$ for $n = 2, 3, 4$ and the forms $ab/n$, $(ab'+a'b)/n$, $(ab'-a'b)/n$. For $n = 2$ the extra symmetric one is $\{0, (1,1)\}$, and $q(1,1) = 1/2 \ne 0$.

[Original theorem · line 315](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L315) · `ObeliskV6.Forms.Bilinear.table, ObeliskV6.Forms.Bilinear.quad_agrees, ObeliskV6.Forms.Bilinear.count_Z2_bilinear, ObeliskV6.Forms.Bilinear.extra_not_isotropic`

### BP-content-18 · $p\mathbb{Z}/p^2$ is isotropic

For every $p$, $k$ and $i$: $p^2 \mid k (pi)^2$. So $p\mathbb{Z}/p^2$ is isotropic for $q(x) = kx^2/p^2$.

[Original lemma · line 329](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L329) · `ObeliskV6.Forms.PrimeSquare.pZ_isotropic`

### BP-content-19 · $(\mathbb{Z}/p^2, kx^2/p^2)$ has one Lagrangian subgroup, $p = 3, 5, 7$

For $p = 3, 5, 7$ and every $k$ prime to $p$, the only Lagrangian subgroup is $p\mathbb{Z}/p^2$. Lemma 2's case is $p = 3$: $\{0, 3, 6\}$. Contrast: $\mathbb{Z}/4$ with $q = kx^2/8$, $k$ odd, has none.

[Original theorem · line 341](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L341) · `ObeliskV6.Forms.PrimeSquare.p2_unique, ObeliskV6.Forms.PrimeSquare.count_Z9, ObeliskV6.Forms.PrimeSquare.z4_none`

### BP-content-20 · Lemma 6: quadratic forms on $\mathbb{Z}/2 \oplus \mathbb{Z}/2$ with values in $\mathbb{Z}/4$

There are $32$ quadratic forms; $16$ have $\mathrm{Bil}(q)((1,0),(0,1)) = 2$; $4$ of these are symmetric: $(q(1,0), q(0,1), q(1,1)) = (0,0,2), (1,1,0), (2,2,2), (3,3,0)$. The exchange of the two factors maps the $16$ to themselves, and its fixed points are the $4$. Cited, not proved: the identification with invertible bimodules and the criteria (Bhardwaj, D\'ecoppet, Schafer-Nameki and Yu, arXiv:2408.13302v3, Lemmas 4.2.4 and 4.2.5, Example 4.2.6).

[Original theorem · line 355](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L355) · `ObeliskV6.Forms.Mu4.count_quadratic, ObeliskV6.Forms.Mu4.count_nondegenerate, ObeliskV6.Forms.Mu4.count_symmetric, ObeliskV6.Forms.Mu4.survivors, ObeliskV6.Forms.Mu4.swap_closed, ObeliskV6.Forms.Mu4.swap_involutive, ObeliskV6.Forms.Mu4.fixed_iff_survivor`

### BP-content-21 · Lemma 3, part 4: $O(\mathbb{Z}/2 \oplus \mathbb{Z}/2, q)$ is the identity and the exchange

Exactly two automorphisms of $\mathbb{Z}/2 \oplus \mathbb{Z}/2$ preserve $q(a,b) = ab/2$: the identity and the exchange $(a,b) \mapsto (b,a)$. The exchange swaps the two Lagrangian subgroups and fixes neither.

[Original theorem · line 369](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L369) · `ObeliskV6.Forms.Orthogonal.bulk_symmetries, ObeliskV6.Forms.Orthogonal.exchange_swaps_lagrangians, ObeliskV6.Forms.Orthogonal.exchange_fixes_none`

### BP-content-22 · The kernel count $|K|$

For $g \in O(\mathbb{Z}/2 \oplus \mathbb{Z}/2, q)$ let $K$ be the kernel of $P \circ g$ on the second summand, $P$ the projection to the first. Then $|K| = 2$ for the identity and $|K| = 1$ for the exchange.

[Original lemma · line 382](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L382) · `ObeliskV6.Forms.Orthogonal.kerCount, ObeliskV6.Forms.Orthogonal.kerCount_values, ObeliskV6.Forms.Orthogonal.kerCount_one_iff`

### BP-content-23 · A fusion ring

The rules have unit $1$, are commutative and associative, and $1$ appears in $x \otimes y$ exactly when $x = y$.

[Original lemma · line 406](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L406) · `ObeliskV6.Fusion.Ising.fus_unit, ObeliskV6.Fusion.Ising.fus_comm, ObeliskV6.Fusion.Ising.fus_assoc, ObeliskV6.Fusion.Ising.based_selfdual`

### BP-content-24 · $N$ has no inverse

No basis element $y$ has $N \otimes y = 1$. $N \otimes N$ has two outcomes. $\eta \otimes \eta = 1$.

[Original theorem · line 419](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L419) · `ObeliskV6.Fusion.Ising.N_no_inverse, ObeliskV6.Fusion.Ising.N_N_two, ObeliskV6.Fusion.Ising.eta_inverse`

### BP-content-25 · No whole-number size

There is no $d : \{1, \eta, N\} \to \mathbb{N}$ with $d(1) = 1$ and $d(x) d(y) = \sum_z N_{xy}^z d(z)$.

[Original theorem · line 432](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L432) · `ObeliskV6.Fusion.Ising.no_nat_size, ObeliskV6.Fusion.Ising.total_four`

### BP-content-26 · The grading

The only non-trivial $\mathbb{Z}/2$ grading of the rules has grade $0 = \{1, \eta\}$ and grade $1 = \{N\}$.

[Original theorem · line 445](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L445) · `ObeliskV6.Fusion.Ising.grading_unique, ObeliskV6.Fusion.Ising.grade_counts`

### BP-content-27 · Lemma 7: a constant element under convolution is not a unit

For any law $\mathrm{op}$ on $\{0, \dots, n-1\}$ with $n > 1$, any scalars with $1 \ne 0$ and any $c$: the constant element $c \cdot C$ has no inverse under $(f * g)(k) = \sum_i f(\mathrm{op}(k, i)) g(i)$. Also $C * C = n C$, $C * \delta_h = C$ and $C * (C - n \delta_0) = 0$. Cited, not proved: that the duality defect fuses as such a sum (Kaidi, Ohmori and Zheng, arXiv:2209.11062, eq.~5.13 and 5.14).

[Original theorem · line 458](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L458) · `ObeliskV6.Fusion.Convolution.no_inverse, ObeliskV6.Fusion.Convolution.C_sq, ObeliskV6.Fusion.Convolution.C_absorbs, ObeliskV6.Fusion.Convolution.C_annihilates`

### BP-content-28 · Lemma 11: term counts

$\#\mathrm{Hom}(\mathbb{Z}/m, \mathbb{Z}/N) = \gcd(m, N)$ for $1 \le m, N \le 12$. For $N = 2$ the term counts for $H_1$ of $S^3$, $L(3,1)$, $\mathbb{RP}^3$, $S^1 \times S^2$, $T^3$ are $1, 1, 2, 2, 8$. Cited, not proved: $H_2(M; \mathbb{Z}_N) \cong \mathrm{Hom}(H_1(M), \mathbb{Z}_N)$ for closed orientable $M$ (Hatcher, Thm.~3.30 and Thm.~3.2), and the homology of each space.

[Original theorem · line 471](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L471) · `ObeliskV6.Fusion.TermCount.hom_count_gcd, ObeliskV6.Fusion.TermCount.terms_N2, ObeliskV6.Fusion.TermCount.one_term_iff`

### BP-content-29 · The hidden part has a basis of $(n-1)^2$ squares

For $n = m + 1$ the squares $\mathrm{sq}_{ij}$, $i, j < m$, are hidden, independent, and span the hidden tables.

[Original theorem · line 488](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L488) · `ObeliskV6.Tables.sq_hidden, ObeliskV6.Tables.comb_eval_inner, ObeliskV6.Tables.hidden_spanned`

### BP-content-30 · The split

Every table with total $0$ is, after scaling by $n$, a totals-form table $r_a + s_b$ plus a hidden table. A totals-form table that is hidden is $0$.

[Original theorem · line 500](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L500) · `ObeliskV6.Tables.split, ObeliskV6.Tables.totals_meet_hidden`

### BP-content-31 · The sign split of $Q$

For every $n$: $2Q(t) = (\sum t)^2 - \sum \mathrm{rows}^2 - \sum \mathrm{cols}^2 + \sum t^2$. On hidden tables $2Q = \sum t^2 \ge 0$. On totals-form tables with total $0$, $Q \le 0$. The cross term is $0$. The constant table has $Q > 0$, so the total-zero condition is needed.

[Original theorem · line 512](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L512) · `ObeliskV6.Tables.Q_formula, ObeliskV6.Tables.Q_hidden_all, ObeliskV6.Tables.cross_zero, ObeliskV6.Tables.Q_totals, ObeliskV6.Tables.Q_totals_nonpos, ObeliskV6.Tables.ones_positive`

### BP-content-32 · The permanent of the all-ones table plus one square

For $n \ge 2$, a square of size $s$ on rows $0, 1$ and columns $0, 1$ raises the permanent of the all-ones table by $2 (n-2)! \, s^2$.

[Original theorem · line 525](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L525) · `ObeliskV6.Tables.perm_square`

### BP-content-33 · Lemma 3, part 5: $N$ sits at the exchange

If $c_1$ satisfies Definition~\ref{def:eno-grade-one} with $k$ the number of basis elements in grade $1$ of the Ising ring, then $c_1$ is the exchange. The exchange satisfies the hypothesis.

[Original theorem · line 561](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L561) · `ObeliskV6.Bridges.IsingExchange.N_sits_at_exchange, ObeliskV6.Bridges.IsingExchange.exchange_satisfies`

### BP-content-34 · The fold on the chart

$E$ keeps the diagonal, clears the off-diagonal entries and $E \circ E = E$. The eigenvalues of $\rho(x,y)$ are $(1 \pm y)/2$, and $E(\rho(x,y)) = \rho(x,x)$.

[Original theorem · line 595](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L595) · `ObeliskV6.Analysis.FoldBit.fold_eq, ObeliskV6.Analysis.FoldBit.fold_idem, ObeliskV6.Analysis.FoldBit.site_charpoly, ObeliskV6.Analysis.FoldBit.fold_site`

### BP-content-35 · The fold bit

For $0 \le x \le y \le 1$: the loss is $\ge 0$, and $0$ exactly when $x = y$. For $0 < x$ it is $< \log 2$; at $(0,1)$ it is $\log 2$. Its mixed second difference is $0$.

[Original theorem · line 603](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L603) · `ObeliskV6.Analysis.FoldBit.loss_nonneg, ObeliskV6.Analysis.FoldBit.loss_eq_zero_iff, ObeliskV6.Analysis.FoldBit.loss_lt_log_two, ObeliskV6.Analysis.FoldBit.loss_zero_one, ObeliskV6.Analysis.FoldBit.loss_cell_mass`

### BP-content-36 · The log-barrier Hessian at $(1,0)$

At unit slope the barrier is $-\log(D^2 - r^2)$. At $(D, r) = (1, 0)$ its matrix of second partials is $2I$.

[Original theorem · line 611](file:///Users/will/Developer/obelisk-v7/blueprint/src/content.tex#L611) · `ObeliskV6.Analysis.LogBarrier.barrier_hessian, ObeliskV6.Analysis.LogBarrier.hess_DD, ObeliskV6.Analysis.LogBarrier.hess_rr, ObeliskV6.Analysis.LogBarrier.hess_Dr, ObeliskV6.Analysis.LogBarrier.hess_rD`

## Information · 45

### BP-information-1 · $Q$ is the $\chi^2$ information on hidden tables

Perturb the uniform law on $n \times n$ cells by $\varepsilon t$. The margins stay uniform exactly when $t$ is hidden, and then the $\chi^2$ information of the law is $2n^2\varepsilon^2 Q(t)$; it is zero exactly when $t = 0$. With weighted margins the identity fails: a $2 \times 2$ witness gives $36$ against $48$.

[Original theorem · line 10](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L10) · `ObeliskV6.Bridges.Information.ChiSquare.chiInfo_law_hidden, ObeliskV6.Bridges.Information.ChiSquare.uniform_margins_iff_hidden, ObeliskV6.Bridges.Information.ChiSquare.chiInfo_law_hidden_eq_zero_iff, ObeliskV6.Bridges.Information.ChiSquare.weighted_margins_break`

### BP-information-2 · Seam cells and the price of a cut

On a chain of places, the cell of an interval is the plaquette second difference of the block entropies. The cells of span greater than $m$ add up to the price of cutting the chain to memory $m$, and they all vanish exactly when every far-past combination at that span vanishes.

[Original theorem · line 20](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L20) · `Obelisk.Readings.Information.SeamCells.cell_eq_square, Obelisk.Readings.Information.SeamCells.column_far, Obelisk.Readings.Information.SeamCells.cut_identity, Obelisk.Readings.Information.SeamCells.far_cells_zero_iff`

### BP-information-3 · A seam cell is a conditional mutual information

With Shannon block entropies, the cell of $[a, b]$ is the information $\omega_a$ shares with $\omega_b$ given the places between, so every cell is nonnegative. The price of the cut is the relative entropy of the law to its order-$m$ Markov approximation, and it equals the sum of the cells of span greater than $m$.

[Original theorem · line 27](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L27) · `ObeliskV6.Analysis.Information.SeamShannon.cell_eq_cmi, ObeliskV6.Analysis.Information.SeamShannon.cell_nonneg, ObeliskV6.Analysis.Information.SeamCut.far_eq_cmi, ObeliskV6.Analysis.Information.MarkovCut.relEnt_markov_eq_cells`

### BP-information-4 · The seam split

For any positive reference $\Lambda$ the information shared across a cut is $D(P\,\|\,\Lambda) - D(P_I \otimes P_J\,\|\,\Lambda)$ plus the correlation of $P - P_I \otimes P_J$ with $\log \Lambda$. Against a Gibbs reference the separable energies and the normalisation drop out, leaving the shift of the seam energy and the difference of two distances to equilibrium.

[Original theorem · line 35](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L35) · `ObeliskV6.Analysis.Information.SeamSplit.seam_split, ObeliskV6.Analysis.Information.SeamSplit.static_seam, ObeliskV6.Analysis.Information.SeamSplit.static_seam_gibbs`

### BP-information-5 · Gibbs, data processing and shared information

The relative entropy is nonnegative and zero exactly on equal laws. A stochastic map never raises it. Processing the two fields independently never raises the information one shares with the other, which is zero exactly on product laws.

[Original theorem · line 45](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L45) · `ObeliskV6.Analysis.Information.Shannon.relEnt_nonneg, ObeliskV6.Analysis.Information.Shannon.relEnt_eq_zero_iff, ObeliskV6.Analysis.Information.Shannon.relEnt_push_le, ObeliskV6.Analysis.Information.Shannon.sharedInfo_push_le, ObeliskV6.Analysis.Information.Shannon.shar`

### BP-information-6 · The chain rule for the loss of a coarse-graining

The loss of a coarse-graining (the relative entropy of a law to its average over the classes) is a difference of entropies and is nonnegative. The loss of two successive coarse-grainings is the sum of their losses, and the same along any chain. The fold of two labels loses $\log 2 - H(p)$, which is one bit on a point mass.

[Original theorem · line 52](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L52) · `ObeliskV6.Analysis.Information.Shannon.loss_eq_ent_sub, ObeliskV6.Analysis.Information.Shannon.loss_nonneg, ObeliskV6.Analysis.Information.Shannon.loss_comp, ObeliskV6.Analysis.Information.Shannon.loss_chain, ObeliskV6.Analysis.Information.Shannon.fold_loss_two, Obelisk`

### BP-information-7 · The gap of a coarser condition

Conditioning on $f(X)$ instead of $X$ raises the conditional entropy by $D(P\,\|\,\mathrm{glue}_f P)$, and for a positive law the two agree exactly when the law depends on the condition only through $f$.

[Original theorem · line 60](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L60) · `ObeliskV6.Analysis.Information.Conditional.condEnt_coarse_sub, ObeliskV6.Analysis.Information.Conditional.condEnt_coarse_ge, ObeliskV6.Analysis.Information.Conditional.condEnt_coarse_eq_iff`

### BP-information-8 · The entropic order parameter on two fusion rings

The order parameter of label $a$ is $\log(\dim / d_a^2)$. On Ising it is $(\log 4, \log 4, \log 2)$, on $\mathrm{Rep}(S_3)$ it is $(\log 6, \log 6, \log \tfrac32)$, and on each ring it is constant exactly when every label is invertible. On $\mathbb{Z}/2$ it is $\log 2$: the fold's bit. Cited, not proved: the order parameter (JHEP 06 (2026) 083, eq.~4.4), as the hypothesis \texttt{Cited.ZSMV.Eq\_4\_4}.

[Original theorem · line 70](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L70) · `ObeliskV6.Bridges.Information.EntropicOrder.const_iff_all_one, ObeliskV6.Bridges.Information.EntropicOrder.ising_values, ObeliskV6.Bridges.Information.EntropicOrder.ising_const_iff_invertible, ObeliskV6.Bridges.Information.EntropicOrder.repS3_values, ObeliskV6.Bridges.I`

### BP-information-9 · Plancherel entropy and the diagonal law

The Shannon entropy of the Plancherel law $d_a^2/\dim$ is the Plancherel average of the order parameter. When both rims read the same label, what one reads of the other is the entropy of the label law.

[Original theorem · line 79](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L79) · `ObeliskV6.Analysis.Information.EntropicOrder.plancherel_ent_eq_mean, ObeliskV6.Analysis.Information.EntropicOrder.ising_plancherel, ObeliskV6.Analysis.Information.EntropicOrder.diagonal_shared, ObeliskV6.Analysis.Information.EntropicOrder.fold_loss_is_bit_minus_entropy`

### BP-information-10 · The fold as one object

The condensation defect $C = 1 + \eta$ squares to $2C$, acts locally, erases what anticommutes with $\eta$ and keeps $\eta$. Its action on operators factors through the fold $E(x) = \tfrac12(x + \eta x \eta)$, which is idempotent and fixes exactly what commutes with $\eta$; with $\eta = Z$ it is the qubit fold of the Analysis chapter. The fold is the conditional expectation onto the commutant of an involution. The local action of the Kramers--Wannier defect (Okada and Tachikawa) is checked at $N = 3, 4$ and is not used as a hypothesis.

[Original theorem · line 87](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L87) · `ObeliskV6.Analysis.Information.FoldChannel.cond_sq, ObeliskV6.Bridges.Information.FoldDefect.cond_sq_three, ObeliskV6.Bridges.Information.FoldDefect.local_action_three, ObeliskV6.Bridges.Information.FoldDefect.erases_Z_three, ObeliskV6.Bridges.Information.FoldDefect.eta`

### BP-information-11 · The fold's cost marks the boundary

The fold's cost on a qubit state is $\log 2 - h_2(1 - h_{\max}/2)$, strictly decreasing in $h_{\max}$; at $h_{\max} = 0$ it is the order parameter of the broken $\mathbb{Z}/2$. A state lies on the boundary of setpoint $h$ exactly when the fold costs it what it costs at $h_{\max} = h$, and outside exactly when it costs more. These restate $r = 1 - h$ through a strictly monotone function; they are not characterisations by entropy.

[Original theorem · line 98](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L98) · `ObeliskV6.Analysis.Information.FormEntropy.boundary_iff_equal, ObeliskV6.Analysis.Information.BoundaryEntropy.shannon_eq_ent, ObeliskV6.Analysis.Information.BoundaryEntropy.fold_cost_eq, ObeliskV6.Analysis.Information.BoundaryEntropy.foldCost_strictAnti, ObeliskV6.Analy`

### BP-information-12 · The cross-ratio is a ratio of odds

On an axis through the two ports, the cross-ratio of two states with the ports is the ratio of their odds, so its logarithm is the change of log-odds and is additive. The Jeffreys divergence of the two read-outs is half the change in magnitude times the log cross-ratio. The log-odds has derivative twice the Fisher information along the axis.

[Original theorem · line 108](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L108) · `ObeliskV6.Bridges.Information.CrossRatioOdds.crossRatio_mul, ObeliskV6.Bridges.Information.CrossRatioOdds.crossRatio_axis, ObeliskV6.Bridges.Information.CrossRatioOdds.crossRatio_axis_one_iff, ObeliskV6.Analysis.Information.CrossRatioInfo.log_crossRatio_add, ObeliskV6.A`

### BP-information-13 · The Hilbert distance is a sum of two max-divergences

On the positive forms, the Hilbert distance is $D_{\max}(A\,\|\,B) + D_{\max}(B\,\|\,A)$. From the centre $\omega$ it is $\log\frac{1+r}{1-r}$, the log-odds of the state's larger eigenvalue. No multiple of a boundary form dominates an interior one, so the boundary is at infinite distance. The distance is symmetric and satisfies the triangle inequality.

[Original theorem · line 116](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L116) · `ObeliskV6.Analysis.Information.HilbertDisk.hilbert_eq_dmax, ObeliskV6.Analysis.Information.HilbertDisk.hilbert_state_omega, ObeliskV6.Analysis.Information.HilbertDisk.no_dmax_to_boundary, ObeliskV6.Analysis.Information.HilbertDisk.hilbert_tendsto_boundary, ObeliskV6.Ana`

### BP-information-14 · The distance on the Bloch ball

On Hermitian forms the Hilbert distance from the centre depends on the Bloch length alone, and between two states on their two lengths and the angle between them. A state read in any basis has entropy at least its own, with equality exactly at its own ports.

[Original theorem · line 126](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L126) · `ObeliskV6.Analysis.Information.BlochBall.hilbert_eq_hilb, ObeliskV6.Analysis.Information.BlochBall.factor_through_r, ObeliskV6.Analysis.Information.BlochBall.hilbert4_omega, ObeliskV6.Analysis.Information.BlochBall.ratio_states, ObeliskV6.Analysis.Information.BlochBall.`

### BP-information-15 · A collapse carries no information

At the collapse of a shadow the reading shares nothing with the input. A rotation's column has collision probability $(1 + \mathrm{perm}^2)/2$, and at the collapse it is $(\tfrac12, \tfrac12)$, with entropy $\log 2$.

[Original theorem · line 134](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L134) · `ObeliskV6.Analysis.Information.ShadowInfo.collapse_zero_info, ObeliskV6.Analysis.Information.ShadowInfo.rotation_collision, ObeliskV6.Analysis.Information.ShadowInfo.rotation_collapse_entropy`

### BP-information-16 · Memory rank

A response table that factors through $k$ classical states has rank at most $k$; one that a $d$-dimensional quantum memory produces has rank at most $d^2$, so $d \ge \sqrt{\mathrm{rank}}$. A reduced description that identifies two histories errs, on one of them, by at least half their total-variation distance.

[Original theorem · line 144](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L144) · `ObeliskV6.Analysis.Information.MemoryRank.classical_rank_le, ObeliskV6.Analysis.Information.MemoryRank.quantum_rank_le, ObeliskV6.Analysis.Information.MemoryRank.quantum_dim_ge, ObeliskV6.Analysis.Information.MemoryRank.tv_identify`

### BP-information-17 · The chain rule along a path

The relative entropy of two path laws is that of their present marginals plus the average relative entropy of the conditionals. A record of the present never shows more arrow than the whole path. Two witnesses: a biased cycle loses its arrow from the present yet keeps what the past says of the future, and a copy keeps the arrow yet loses the $\log 2$ the past shares with the future.

[Original theorem · line 151](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L151) · `ObeliskV6.Analysis.Information.PathChain.relEnt_chain, ObeliskV6.Analysis.Information.PathChain.lost_nonneg, ObeliskV6.Analysis.Information.PathChain.record_le, ObeliskV6.Analysis.Information.PathChain.arrow_lost_future_kept, ObeliskV6.Analysis.Information.PathChain.arr`

### BP-information-18 · A shared seed

With a shared random bit, a one-bit message reproduces the four-preparation table at full contrast exactly; four joint states cross the cut.

[Original theorem · line 159](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L159) · `ObeliskV6.Bridges.Information.SharedSeed.protocol_exact, ObeliskV6.Bridges.Information.SharedSeed.joint_states`

### BP-information-19 · The one-bit theorem

For a law on responses symmetric under $u \mapsto u^{-1}$ whose collision probability exceeds $\tfrac12$ (less than one bit of collision entropy), exactly one response holds a majority and it is self-inverse, so it is leaving the probe or harmonic conjugation; if leaving the probe is not a majority, it is the harmonic conjugation of an exterior element ($\delta_1$ shows the hypothesis is needed). At exactly one bit the conclusion fails. An atom of weight $m$ bounds the collision by $m^2 + (1-m)^2$, and contracting toward the majority stays below one bit.

[Original theorem · line 169](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L169) · `ObeliskV6.Bridges.Information.OneBit.one_bit, ObeliskV6.Bridges.Information.OneBit.one_bit_sharp, ObeliskV6.Bridges.Information.OneBit.collision_le_two_point, ObeliskV6.Bridges.Information.OneBit.contraction_stays, ObeliskV6.Bridges.Information.OneBitHarmonic.one_bit_ha`

### BP-information-20 · The barrier

Every continuous path of laws from the identity to the harmonic response meets collision $\le \tfrac12$. The barrier law has exactly one bit, and the fold of a sure response costs that same bit. A coherent path avoids the barrier in its spectrum, yet its label reading is a fair bit at the midpoint.

[Original theorem · line 177](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L177) · `ObeliskV6.Analysis.Information.OneBitBarrier.barrier, ObeliskV6.Analysis.Information.OneBitBarrier.barrier_iff_center, ObeliskV6.Analysis.Information.OneBitBarrier.same_bit, ObeliskV6.Analysis.Information.OneBitBarrier.coherent_path`

### BP-information-21 · Refinements of the one-bit theorem

Below one bit the two self-inverse responses carry more than two thirds of the law, and a law with collision exactly $\tfrac12$ has harmonic weight exactly $\tfrac23$. With identity weight $\tfrac14$, collision above $\tfrac{11}{32}$ forces a harmonic majority. Without the symmetry, collision plus return probability above $1$ with identity weight at most $\tfrac12$ forces the harmonic response above $\tfrac12$. Under approximate symmetry, with defect $\delta = \tfrac12\sum_u |w(u) - w(u^{-1})|$, collision above $(1 + \delta^2)/2$ and identity weight at most $\tfrac12$ force the harmonic response above $\tfrac12$.

[Original theorem · line 185](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L185) · `ObeliskV6.Analysis.Information.OneBitRefine.invariant_mass, ObeliskV6.Analysis.Information.OneBitRefine.invariant_two_thirds, ObeliskV6.Analysis.Information.OneBitRefine.two_thirds_sharp, ObeliskV6.Analysis.Information.OneBitRefine.eleven_32, ObeliskV6.Analysis.Informat`

### BP-information-22 · The test ladder

Any three points of the line can be sent to $0, \infty, 1$, so three readings carry no evidence about the map; a fourth is fixed by its cross-ratio with them and then determines it. $S^2 = (ST)^3 = -I$.

[Original theorem · line 193](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L193) · `ObeliskV6.Bridges.Information.TestLadder.three_points_no_evidence, ObeliskV6.Bridges.Information.TestLadder.fourth_point_cross_ratio, ObeliskV6.Bridges.Information.TestLadder.fourth_point_determines, ObeliskV6.Bridges.Information.TestLadder.composition_S, ObeliskV6.Brid`

### BP-information-23 · The response does not see the scale; the trace fixes it

The interior generator fixes the response up to a sign, and scaling the generator leaves the response unchanged. The Hilbert distance is blind to scaling a form, while $D_{\max}(cA\,\|\,B) = \log c + D_{\max}(A\,\|\,B)$; fixing the trace fixes the scale. Purity $\tfrac12$ has entropy $\log 2$ and purity $1$ has entropy $0$.

[Original theorem · line 203](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L203) · `ObeliskV6.Bridges.Information.ResponseScale.response_determined, ObeliskV6.Bridges.Information.ResponseScale.scale_invariant, ObeliskV6.Analysis.Information.ScaleAndArea.hilbert_scale, ObeliskV6.Analysis.Information.ScaleAndArea.dmax_scale, ObeliskV6.Analysis.Informatio`

### BP-information-24 · The area law on two cells

For every stabiliser state of two cells, one cell has purity $1$ when the Lagrangian is a product and $\tfrac12$ otherwise; a product Lagrangian has two words on each cell alone, any other has one on each.

[Original theorem · line 211](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L211) · `ObeliskV6.Bridges.Information.AreaLaw.cell_purity, ObeliskV6.Bridges.Information.AreaLaw.crossing_count`

### BP-information-25 · The area law on every number of cells

On $n$ cells over $\mathbb{Z}/2$ with the symplectic form of the words, a Lagrangian subspace $L$ is its own orthogonal. For a cut into $A$ and $B$, $|A| - \dim L_A = |B| - \dim L_B$, and twice this number is $\dim L - \dim L_A - \dim L_B$: the entropy of the cut is half the crossing words.

[Original theorem · line 219](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L219) · `ObeliskV6.Analysis.Information.AreaLawN.omega_nondegenerate, ObeliskV6.Analysis.Information.AreaLawN.orth_U, ObeliskV6.Analysis.Information.AreaLawN.lagrangian_orth, ObeliskV6.Analysis.Information.AreaLawN.area_law, ObeliskV6.Analysis.Information.AreaLawN.area_law_half`

### BP-information-26 · The stabiliser reduction

The group projector $P_G = |G|^{-1} \sum_g \rho(g)$ is idempotent, with trace $\dim / |G|$ when the nontrivial elements are traceless. A partial trace that keeps exactly the subgroup $H$ sends $P_G$ to $(c|H|/|G|)\,P_H$. With the area law this gives the entropy of a cut of a stabiliser state, up to two facts about words that are checked at two and three cells.

[Original theorem · line 227](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L227) · `ObeliskV6.Analysis.Information.StabiliserReduction.proj_idem, ObeliskV6.Analysis.Information.StabiliserReduction.trace_proj, ObeliskV6.Analysis.Information.StabiliserReduction.reduce_proj`

### BP-information-27 · The first law

With the modular Hamiltonian $K = -\log p$: $\Delta S - \Delta\langle K\rangle = -D(\sigma\,\|\,p)$ exactly, so $\Delta S \le \Delta\langle K\rangle$, and to first order $\delta S = \delta\langle K\rangle$ for support-preserving perturbations. On a flat state $K$ is constant, so both sides are zero: the entropy is stationary under support-preserving perturbations.

[Original theorem · line 235](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L235) · `ObeliskV6.Analysis.Information.FirstLaw.first_law_exact, ObeliskV6.Analysis.Information.FirstLaw.first_law_le, ObeliskV6.Analysis.Information.FirstLaw.first_law, ObeliskV6.Analysis.Information.FirstLaw.flat_stationary`

### BP-information-28 · The temperature against a boost is set by the state

A boost of rapidity $\eta$ multiplies $t \pm z$ by $e^{\pm\eta}$ and keeps the determinant. A qubit state of Bloch length $0 \le r < 1$ is proportional to the boost element $g_\ell$, $\ell = \log\frac{1+r}{1-r}$, so it is the centre carried by the boost of rapidity $\ell/2 = \operatorname{artanh} r$, along any unit direction $n_x^2 + n_z^2 = 1$; its modular Hamiltonian is $-\ell$ times the boost generator, and $\ell$ is the Hilbert distance from the centre. Every $\beta \ge 0$ occurs, at $r = \tanh(\beta/2)$, so the temperature is set by the state and not by the boost; maximally mixed ($r = 0$) states have $\beta = 0$, whereas pure product stabiliser states have $r = 1$ ($\beta \to +\infty$). Unruh's $2\pi$ would need a vacuum condition, which is not yet built.

[Original theorem · line 243](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L243) · `ObeliskV6.Analysis.Information.BoostTemperature.rapidity_half, ObeliskV6.Analysis.Information.BoostTemperature.N_sq, ObeliskV6.Analysis.Information.BoostTemperature.boost_centre, ObeliskV6.Analysis.Information.BoostTemperature.state_any_direction, ObeliskV6.Analysis.Inf`

### BP-information-29 · The vacuum the derivation's symmetries select

Of the $15$ Lagrangian subgroups of two cells, $3$ are kept by the swap of the cells and the exchange of the two dualities, and as states exactly $4$ joint fixed directions are kept, all entangled with a flat cell. On the states $\sqrt p\,|00\rangle + \sqrt{1-p}\,|11\rangle$ opposite boosts and the swap keep every $p$, and the exchange keeps exactly $p = \tfrac12$, where the modular parameter is $0$.

[Original theorem · line 251](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L251) · `ObeliskV6.Bridges.Information.VacuumWords.invariant_lagrangians, ObeliskV6.Bridges.Information.VacuumWords.invariant_states, ObeliskV6.Analysis.Information.FiniteWedge.boost_fixes, ObeliskV6.Analysis.Information.FiniteWedge.swap_fixes, ObeliskV6.Analysis.Information.Fin`

### BP-information-30 · Where $2\pi$ would sit

The boost of rapidity $i\pi$ multiplies $t \pm z$ by $-1$: it is the reflection of the wedge, which fixes the generator's normalisation. One cell's modular parameter is $\log\frac{p}{1-p}$; it is $2\pi$ exactly at $p = e^{2\pi}/(1+e^{2\pi})$, strictly between flat and pure, so no stabiliser state has it.

[Original theorem · line 259](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L259) · `ObeliskV6.Analysis.Information.FiniteWedge.reflection_is_imaginary_boost, ObeliskV6.Analysis.Information.FiniteWedge.odds_eq, ObeliskV6.Analysis.Information.FiniteWedge.bw_iff, ObeliskV6.Analysis.Information.FiniteWedge.bw_strict`

### BP-information-31 · The causal action is a collision deficit

On eigenvalue moduli $a_1, \dots, a_N$ with $W = \sum a_i$, Finster's Lagrangian $L = \sum a_i^2 - W^2/N$ satisfies $L/W^2 = 2^{-H_2(p)} - 1/N$ for the spectral weights $p = a/W$, and $2NL = \sum_{i,j}(a_i - a_j)^2$, so $L \ge 0$ with equality exactly at equal moduli. At $N = 2$, $L/W^2 = C - \tfrac12$: the action is positive exactly below one bit.

[Original theorem · line 269](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L269) · `ObeliskV6.Analysis.Information.CausalAction.collision_eq, ObeliskV6.Analysis.Information.CausalAction.action_div, ObeliskV6.Analysis.Information.CausalAction.two_mul_action, ObeliskV6.Analysis.Information.CausalAction.action_nonneg, ObeliskV6.Analysis.Information.Causal`

### BP-information-32 · The causal action of two dualities

For traceless involutions $A, B$ with $g = \operatorname{tr}(AB)/2$: $\det AB = 1$ and $[A,B]^2 = 4(g^2-1)I$. For $|g| > 1$ the eigenvalues of $AB$ are real with product $1$ and the action is $2(g^2 - 1)$; for $|g| \le 1$ they have modulus $1$ and the action is $0$. So $L = \tfrac12\max(q, 0)$ with $[A,B]^2 = qI$. With eigenvalues $e^{\pm d}$ the spectral odds are $e^{2d}$, the composite's multiplier, and $L/W^2 = \tfrac12\tanh^2 d$.

[Original theorem · line 277](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L277) · `ObeliskV6.Analysis.Information.CausalAction.comm_entries, ObeliskV6.Analysis.Information.CausalAction.half_trace, ObeliskV6.Analysis.Information.CausalAction.det_AB, ObeliskV6.Analysis.Information.CausalAction.comm_sq, ObeliskV6.Analysis.Information.CausalAction.hyperbo`

### BP-information-33 · The parallelogram defect is the variation the boundary bit leaves out

For involutions $U, V$ and $C = (UV+VU)/2$: $P_a V P_a = a P_a C P_a$ and $C$ commutes with $U$, so the next response in sector $a$ is $(1 + ab\langle C\rangle)/2$. On Jordan blocks with $C = c_k$, two states of sector $a$ differ in next response by at most $\Delta_a = (M_a - m_a)/2$ over the blocks meeting that sector, attained at the extreme blocks; $\Delta_a \le \Delta$, with equality when $\operatorname{spec} C \subset (-1, 1)$, and the reduction to blocks is cited, not proved. A fair hidden choice between two states with next responses $p, q$ has $H(Z \mid B) \le h((1 + |p-q|)/2)$, with equality at $\tfrac12 \pm \delta/2$; so $I(Z; B \mid A = a) \ge \log 2 - h(\tfrac12 + \Delta_a/2)$ for $\Delta_a < 1$.

[Original theorem · line 287](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L287) · `ObeliskV6.Analysis.Information.HiddenVariation.compress_plus, ObeliskV6.Analysis.Information.HiddenVariation.compress_minus, ObeliskV6.Analysis.Information.HiddenVariation.C_comm_U, ObeliskV6.Analysis.Information.HiddenVariation.variation_le, ObeliskV6.Analysis.Informat`

### BP-information-34 · Distance from the centre, rapidity and inverse temperature are one quantity

For a state of Bloch length $0 \le r < 1$ the Hilbert distance from $\omega$ (without the factor $\tfrac12$), the parameter of the boost element $g_\ell \propto \rho$, and its modular inverse temperature against $H = -Z/2$ are all $\ell = \log\frac{1+r}{1-r}$; the boost carrying $\omega$ to $\rho$ has rapidity $\ell/2$. The quantity tends to $\infty$ as $r \to 1$, no boundary state is at finite distance, every $\beta \ge 0$ is attained at $r = \tanh(\beta/2)$, and it is $2\pi$ exactly at $r = \tanh\pi$.

[Original theorem · line 295](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L295) · `ObeliskV6.Analysis.Information.FormTemperature.one_quantity, ObeliskV6.Analysis.Information.FormTemperature.to_boundary, ObeliskV6.Analysis.Information.FormTemperature.boundary_unreachable, ObeliskV6.Analysis.Information.FormTemperature.every_beta, ObeliskV6.Analysis.In`

### BP-information-35 · At most one bit per crossing cell, attained for every number of cells; per unit area it needs a unit

The entropy of a cut is at most one bit per cell on the smaller side, and for every $k$ the $k$ copies of the selected two-cell vacuum across a cut of $k$ cells attain exactly $k$ bits: at most $\log 2$ nats per crossing cell, attained. With $u$ the declared area of one crossing cell, $\eta = \log 2/u$; rescaling the one free constant of the conformal factor by $c$ divides $\eta$ by $c^2$, every $\eta > 0$ occurs, and $\eta = \tfrac14$ exactly when $u = 4\log 2$.

[Original theorem · line 303](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L303) · `ObeliskV6.Analysis.Information.CutBits.bits_le_cells, ObeliskV6.Analysis.Information.CutBits.pairs_iso, ObeliskV6.Analysis.Information.CutBits.pairs_dim, ObeliskV6.Analysis.Information.CutBits.pairs_inf_U, ObeliskV6.Analysis.Information.CutBits.bits_eq, ObeliskV6.Analys`

### BP-information-36 · One bit forces the Clifford relation

For symmetric projections $P$ (a sector of $U$) and $Q$ (an outcome of $V = 2Q - 1$), with $N(\rho) = Q\rho Q + (1-Q)\rho(1-Q)$: $\operatorname{tr} N(P)^2 \ge \tfrac12 \operatorname{tr} P$, with equality exactly when $PQP = \tfrac12 P$, i.e.\ $PVP = 0$. So one bit of collision entropy gained on both sectors of $U$ forces $UV + VU = 0$, and conversely.

[Original theorem · line 311](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L311) · `ObeliskV6.Analysis.Information.OneBitClifford.collision_after, ObeliskV6.Analysis.Information.OneBitClifford.collision_split, ObeliskV6.Analysis.Information.OneBitClifford.one_bit_iff, ObeliskV6.Analysis.Information.OneBitClifford.compress_zero_iff, ObeliskV6.Analysis.I`

### BP-information-37 · From the compressions to the Clifford relations

In any ring whose $-$ corners are finite, the equalities $P_i U_j P_i = 0$ ($i < j$) together with $Q_0 U_1 Q_0 = 0$ force $U_iU_j + U_jU_i = 0$ for every pair, every port is balanced, and $(\sum c_i U_i)^2 = \sum c_i^2$. Without the seed's second sector this fails: $U = \operatorname{diag}(1,-1,-1)$, $V = X \oplus (-1)$.

[Original theorem · line 319](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L319) · `ObeliskV6.Bridges.Information.SeedClifford.seed, ObeliskV6.Bridges.Information.SeedClifford.balance, ObeliskV6.Bridges.Information.SeedClifford.spread, ObeliskV6.Bridges.Information.SeedClifford.one_bit_clifford, ObeliskV6.Bridges.Information.SeedClifford.all_balanced,`

### BP-information-38 · A fair and private port adds one bit at every integer Rényi order

If $PQP = \tfrac12 P$ and $\rho$ is supported on $P$, then $(Q\rho Q)^{k+1} = 2^{-k} Q\rho^{k+1}Q$ and $\operatorname{tr} N(\rho)^\alpha = 2^{1-\alpha}\operatorname{tr}\rho^\alpha$ for every integer $\alpha \ge 1$, so every integer-order Rényi entropy rises by exactly $\log 2$ and the Tsallis entropy changes affinely.

[Original theorem · line 327](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L327) · `ObeliskV6.Analysis.Information.RenyiFactor.corner_pow, ObeliskV6.Analysis.Information.RenyiFactor.compl_half, ObeliskV6.Analysis.Information.RenyiFactor.orth_pow, ObeliskV6.Analysis.Information.RenyiFactor.trace_pow, ObeliskV6.Analysis.Information.RenyiFactor.renyi_gain`

### BP-information-39 · Approximate one bit forces exact balance

The collision deficit of a sector is $\delta(P) = 2\operatorname{tr}(PQP - \tfrac12 P)^2 = \tfrac12\operatorname{tr}(PVP)^2$; $(\operatorname{tr}(PQ) - \tfrac12\operatorname{tr}P)^2 \le \operatorname{tr}P\cdot\delta(P)/2$; and if $\sqrt{\operatorname{tr}P_+\delta_+/2} + \sqrt{\operatorname{tr}P_-\delta_-/2} < \tfrac12$ then $2\operatorname{tr}Q = d$.

[Original theorem · line 335](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L335) · `ObeliskV6.Analysis.Information.ApproxBalance.deficit_eq, ObeliskV6.Analysis.Information.ApproxBalance.compression_eq, ObeliskV6.Analysis.Information.ApproxBalance.frob_cs, ObeliskV6.Analysis.Information.ApproxBalance.dev_sq_le, ObeliskV6.Analysis.Information.ApproxBalan`

### BP-information-40 · Entropy deficits of an unread binary output

For eigenvalues $(1 \pm r)/2$, $|r| \le 1$: $1 - S_1 \le r^2$, $1 - S_\infty = \log_2(1 + |r|)$, $1 - S_2 = \log_2(1 + r^2)$, in bits.

[Original theorem · line 343](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L343) · `ObeliskV6.Analysis.Information.UnreadEntropy.hasDerivAt_F, ObeliskV6.Analysis.Information.UnreadEntropy.hasDerivAt_G, ObeliskV6.Analysis.Information.UnreadEntropy.G_concave, ObeliskV6.Analysis.Information.UnreadEntropy.G_chord, ObeliskV6.Analysis.Information.UnreadEntro`

### BP-information-41 · Closed forms of the leaking-recovery error

With $L = (\arccos m - \arccos M)/2$: for a centred range $L = \arcsin\Delta$, $\cos L = \sqrt{1-\Delta^2}$ and $\Delta^2/4 \le (1 - \cos L)/2 \le \Delta^2/2$; with one deterministic extreme, $\cos L = \sqrt{1-\Delta}$. That $(1-\cos L)/2$ is the optimal recovery error is not proved here.

[Original theorem · line 351](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L351) · `ObeliskV6.Analysis.Information.LeakRecovery.centred_angle, ObeliskV6.Analysis.Information.LeakRecovery.centred_error, ObeliskV6.Analysis.Information.LeakRecovery.centred_bounds, ObeliskV6.Analysis.Information.LeakRecovery.defect_error, ObeliskV6.Analysis.Information.Lea`

### BP-information-42 · Loop traces see the spread of the anticommutator, not its sign

For Hermitian involutions $A, B$, $F = L_A L_B$ with $L = (1 - iA)/\sqrt2$ and $C = (AB + BA)/2$: $\nu = (1 + \operatorname{Re}\tau(F^2))/2 - (\operatorname{Re}\tau F)^2 = \tfrac14(\tau(C^2) - \tau(C)^2)$, which vanishes exactly when $C$ is scalar; the commutator $(AB)^2$ is unchanged by $B \mapsto -B$, which flips $C$.

[Original theorem · line 359](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L359) · `ObeliskV6.Analysis.Information.LoopTrace.re_F, ObeliskV6.Analysis.Information.LoopTrace.trace_F_sq, ObeliskV6.Analysis.Information.LoopTrace.nu_eq_var, ObeliskV6.Analysis.Information.LoopTrace.nu_zero_iff, ObeliskV6.Analysis.Information.LoopTrace.commutator_blind`

### BP-information-43 · One threshold on the square cycle's score certifies both opposite pairs

For four real symmetric involutions and a state, with signed score $S$ and deficit $D = 2\sqrt2 - S$: each opposite pair has $r^2 \le 2\sqrt2\,D$, and its unread readout is within $2\sqrt2\,D$ of one bit of von Neumann entropy.

[Original theorem · line 366](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L366) · `ObeliskV6.Analysis.Information.CycleBit.anticomm_cs, ObeliskV6.Analysis.Information.CycleBit.sqrt_pair_le, ObeliskV6.Analysis.Information.CycleBit.score_le_02, ObeliskV6.Analysis.Information.CycleBit.score_le_13, ObeliskV6.Analysis.Information.CycleBit.sq_le_of_score, O`

### BP-information-44 · One bit on any faithful state forces the compression

$\operatorname{tr} N(\rho)^2 = \tfrac12\operatorname{tr}\rho^2 + \tfrac12\operatorname{tr}(V\rho V\rho)$, and for $\rho = B^\top B$ the last term is $\tfrac12\operatorname{tr}(BVB^\top)^2 \ge 0$. For $\rho$ on the sector and faithful there, one bit of collision entropy is exactly $PVP = 0$.

[Original theorem · line 374](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L374) · `ObeliskV6.Analysis.Information.FaithfulOneBit.collision_split_V, ObeliskV6.Analysis.Information.FaithfulOneBit.gram_term, ObeliskV6.Analysis.Information.FaithfulOneBit.collision_ge, ObeliskV6.Analysis.Information.FaithfulOneBit.one_bit_faithful`

### BP-information-45 · Real von Neumann one-bit, Pauli stabilizer reduction, Clifford SVD forgetting, and cut coherence

Over real matrices, Lüders update at $\eta = \tfrac12$ achieves one bit of von Neumann entropy on faithful sector states iff $PVP = 0$. All-size signed Pauli stabilizers satisfy `lagrangian_cut_entropy_bits`. Balanced operational data yield matrix carriers whose Clifford CPTP transfers obey the sign-cube law, SVD trace-norm forgetting bounds, and memory lower bounds, while eight-endpoint records ($29 + 35 = 64$), cut-coherence block dimension bounds, and finite-history telescoping govern multi-region records.

[Original theorem · line 382](file:///Users/will/Developer/obelisk-v7/blueprint/src/information.tex#L382) · `ObeliskV6.Analysis.Information.VonNeumannOneBit.vonNeumann_one_bit, ObeliskV6.Analysis.Information.VonNeumannOneBit.vonNeumann_one_bit_faithful_iff, ObeliskV6.Analysis.Information.PauliAreaLawN.lagrangian_cut_entropy_bits, Obelisk.Substrate.Operational.AffineReciprocalM`

## Dynamics · 47

### BP-dynamics-1 · Semigroups divide; equal columns block a join

A semigroup of stochastic tables is divisible, joined by its own tables. If the earlier table has two equal columns and the later one does not, no table at all joins them.

[Original theorem · line 15](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L15) · `Obelisk.Readings.Dynamics.Semigroup.divisible, Obelisk.Readings.Dynamics.iterate_semigroup, Obelisk.Readings.Dynamics.tmul_assoc, Obelisk.Readings.Dynamics.tmul_id, Obelisk.Readings.Dynamics.tmul_stochastic, Obelisk.Readings.Dynamics.idT_stochastic, Obelisk.Readings.Dyn`

### BP-dynamics-2 · The $2 \times 2$ criterion and the two-cell witness

The symmetric table $\mathrm{sym}_2(\mu)$ has $(1+\mu)/2$ on the diagonal. It divides to $\mathrm{sym}_2(\mu')$ exactly when $\mu' = c\mu$ with $|c| \le 1$. The two-cell process (identity, uniform, swap) is indivisible: nothing joins the uniform table to the swap. Geometric contraction $\mu_k = r^k$ is a divisible semigroup.

[Original theorem · line 23](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L23) · `Obelisk.Readings.Dynamics.sym2, Obelisk.Readings.Dynamics.sym2_stochastic_iff, Obelisk.Readings.Dynamics.sym2_mul, Obelisk.Readings.Dynamics.sym2_divides_iff, Obelisk.Readings.Dynamics.twoCell, Obelisk.Readings.Dynamics.twoCell_stochastic, Obelisk.Readings.Dynamics.twoC`

### BP-dynamics-3 · The four-state cycle reproduces the two-cell process

The four-cycle, a divisible semigroup on four states, read through two labels with a uniform preparation, gives the two-cell process at times $0, 1, 2$: an indivisible process is the reading of a divisible one on more states.

[Original theorem · line 31](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L31) · `Obelisk.Readings.Dynamics.cycleStep, Obelisk.Readings.Dynamics.cycleStep_stochastic, Obelisk.Readings.Dynamics.cycleLabel, Obelisk.Readings.Dynamics.cyclePrep, Obelisk.Readings.Dynamics.cycleRead, Obelisk.Readings.Dynamics.cycle_reproduces, Obelisk.Readings.Dynamics.cyc`

### BP-dynamics-4 · Lumpable exactly when the pooled reading closes

A table is lumpable for a partition when states in one block send equal mass into every block (Kemeny--Snell). It is lumpable exactly when the pooled reading evolves on its own: one table on the blocks carries it from every start.

[Original theorem · line 41](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L41) · `Obelisk.Readings.Dynamics.blockMass, Obelisk.Readings.Dynamics.Lumpable, Obelisk.Readings.Dynamics.pool, Obelisk.Readings.Dynamics.stepV, Obelisk.Readings.Dynamics.Closes, Obelisk.Readings.Dynamics.unitAt, Obelisk.Readings.Dynamics.stepV_unit, Obelisk.Readings.Dynamics.`

### BP-dynamics-5 · The flat reading closes; the grid's does not

On the flat rival the pooled reading of the levels is a semigroup and closes. On the grid $\mathrm{Cone3D}(n)$ no table on the readings carries it: on the grid the pooled reading is not a chain.

[Original theorem · line 49](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L49) · `Obelisk.Readings.Dynamics.PooledReading.readBins, Obelisk.Readings.Dynamics.PooledReading.iterOp_add, Obelisk.Readings.Dynamics.PooledReading.flat_reading_semigroup, Obelisk.Readings.Dynamics.PooledReading.flat_reading_closes, Obelisk.Readings.Dynamics.PooledReading.con`

### BP-dynamics-6 · The fold remembers which partner it came from

On the grid the two partners of the fold's fibre $(0,1)$ escape at rates $4$ and $3$ for $n \ge 3$, so no preparation of the fibre makes the folded reading forget which partner it started in; on the flat rival they escape at equal rates and a preparation exists.

[Original theorem · line 59](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L59) · `Obelisk.Readings.Dynamics.FoldMemory.applyCols_unit, Obelisk.Readings.Dynamics.FoldMemory.escape, Obelisk.Readings.Dynamics.FoldMemory.cone_fibre01_rates, Obelisk.Readings.Dynamics.FoldMemory.cone_fibre01_rates_two, Obelisk.Readings.Dynamics.FoldMemory.flat_fibre01_rate`

### BP-dynamics-7 · The defect's shadow is indivisible; its mirror's is not

The Kramers--Wannier defect on $\mathbb{Z}/3$ and $\mathbb{Z}/4$ has a uniform shadow, and its square's shadow has differing columns, so nothing joins them: the defect's shadow is indivisible. The invertible $\eta$ line's shadow divides; the boundary's sign is invisible to the shadow; the mirror's shadow is divisible.

[Original theorem · line 71](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L71) · `ObeliskV6.Bridges.DefectShadow.checkTEq, ObeliskV6.Bridges.DefectShadow.checkTEq_sound, ObeliskV6.Bridges.DefectShadow.shadow, ObeliskV6.Bridges.DefectShadow.DD, ObeliskV6.Bridges.DefectShadow.shadowTwice, ObeliskV6.Bridges.DefectShadow.shadowProcess, ObeliskV6.Bridges.`

### BP-dynamics-8 · The entropy test for strong lumpability

For a chain, a reduction $q$ and any present law with full support, $H(Z_{t+1} \mid Z_t) = H(Z_{t+1} \mid X_t)$ exactly when the chain is strongly lumpable for $q$. The gap is the conditional mutual information $I(Z_{t+1}; X_t \mid Z_t)$, zero exactly when the next block reads the present state only through its block.

[Original theorem · line 79](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L79) · `ObeliskV6.Analysis.Information.LumpEntropy.relEnt_eq_zero_nonneg, ObeliskV6.Analysis.Information.LumpEntropy.blockM, ObeliskV6.Analysis.Information.LumpEntropy.StrongLump, ObeliskV6.Analysis.Information.LumpEntropy.joint, ObeliskV6.Analysis.Information.LumpEntropy.block`

### BP-dynamics-9 · The defect's shadow is indivisible on every chain

For every $N$ the defect squared is $D \cdot D = 2^N(1 + \eta)T$: a character sum over the $2^N$ states, after a cyclic reindexing, is nonzero exactly at $T s$ and $\eta T s$. So on every chain the shadow of $V = 2^{-N/2}D$ is uniform and the halved shadow of $V^2$ sends each state to $Ts$ and $\eta T s$ with chance $\tfrac12$; both are stochastic, and on every chain of at least two sites nothing joins them: the defect's shadow process is indivisible.

[Original theorem · line 87](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L87) · `ObeliskV6.Bridges.DefectShadowAll.isum, ObeliskV6.Bridges.DefectShadowAll.nsum, ObeliskV6.Bridges.DefectShadowAll.char_sum, ObeliskV6.Bridges.DefectShadowAll.rotate_sum, ObeliskV6.Bridges.DefectShadowAll.sgn, ObeliskV6.Bridges.DefectShadowAll.D_sgn, ObeliskV6.Bridges.De`

### BP-dynamics-10 · Character transforms cast indivisible shadows

The shadow $\chi_k(a)^2/\lVert\chi_k\rVert^2$ of the character transform of $\mathrm{Rep}(S_3)$ and of $\mathrm{Rep}(D_4)$ is stochastic with a kernel, so no table returns it to the identity: indivisible. (Fibonacci's only divider back, $\begin{pmatrix}1-\varphi & \varphi\\ \varphi & 1-\varphi\end{pmatrix}$, is an exact engine certificate.)

[Original theorem · line 95](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L95) · `ObeliskV6.Bridges.FusionShadow.no_return_of_kernel, ObeliskV6.Bridges.FusionShadow.charCheck, ObeliskV6.Bridges.FusionShadow.orthCheck, ObeliskV6.Bridges.FusionShadow.normSq, ObeliskV6.Bridges.FusionShadow.shadow, ObeliskV6.Bridges.FusionShadow.shadowProcess, ObeliskV6.`

### BP-dynamics-11 · The flow of a change of directions

For a traceless $A$ with $A^2 = sI$, the elements $pI + qA$ with $p^2 - sq^2 = 1$ form a group. On the exterior one port attracts and the other repels; on the boundary every direction moves toward the one port.

[Original theorem · line 105](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L105) · `ObeliskV6.Bridges.FlowShadow.flow, ObeliskV6.Bridges.FlowShadow.det, ObeliskV6.Bridges.FlowShadow.flow_mul, ObeliskV6.Bridges.FlowShadow.det_flow, ObeliskV6.Bridges.FlowShadow.conic_mul, ObeliskV6.Bridges.FlowShadow.flow_one, ObeliskV6.Bridges.FlowShadow.flow_inv, Obeli`

### BP-dynamics-12 · The interior's shadow is indivisible in every basis

A shadow returns to the identity only from a permutation, and the interior's flow passes through $-I$ while its shadow does not stay a permutation: the interior is indivisible in every basis. The lemma uses only the return to $-I$, whose shadow is the identity; the interior is where the flow reaches $-I$. On the line $A_c = \begin{pmatrix}0&1\\c&0\end{pmatrix}$ the shadow is divisible at $c = 1$ and $c = 0$ and indivisible at $c = -1$ here, and for every $c$ in Theorem~\ref{thm:dy-reading-divides}; the rotation sampled at $0$, an eighth and a quarter turn is the two-cell process, the eighth turn being the $\mathbb{Z}/2$ character transform.

[Original theorem · line 113](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L113) · `ObeliskV6.Bridges.FlowShadow.ent, ObeliskV6.Bridges.FlowShadow.colNorm, ObeliskV6.Bridges.FlowShadow.shadowM, ObeliskV6.Bridges.FlowShadow.shadowM_stochastic, ObeliskV6.Bridges.FlowShadow.divides_congr, ObeliskV6.Bridges.FlowShadow.return_only_permutation, ObeliskV6.Bri`

### BP-dynamics-13 · The cross-ratio rule

Read in a basis $e_0, e_1$, the shadow collapses exactly where the permanent of the flow vanishes, and on the flow the permanent is $1 - 2q^2 F(e_0)F(e_1)$ with $F$ the fixed-direction form. So a reading never sees the shadow collapse when the ports separate its two directions or one of them is a port; when both lie on one side, the shadow collapses at exactly one value of $q^2$, and from a collapsed point no table joins to any later uncollapsed point. The sign of $F(e_0)F(e_1)$ is the cross-ratio of the reading's two directions with the two ports.

[Original theorem · line 123](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L123) · `ObeliskV6.Bridges.ReadingShadow.perm, ObeliskV6.Bridges.ReadingShadow.fix_e0, ObeliskV6.Bridges.ReadingShadow.fix_e1, ObeliskV6.Bridges.ReadingShadow.perm_flow, ObeliskV6.Bridges.ReadingShadow.perm_flow_conic, ObeliskV6.Bridges.ReadingShadow.never_singular, ObeliskV6.Br`

### BP-dynamics-14 · A separated reading sees a divisible flow

Two 2 by 2 stochastic tables whose column masses are nested intervals divide. Along the flow, ordered by $q$, a reading with $F(e_0)F(e_1) \le 0$ sees the column masses nest, so the shadow process is divisible; with $F(e_0)F(e_1) > 0$ and a rational collapse point the process through it is indivisible, and so is the whole process along an exterior or boundary flow. On $A_c$ the shadow is divisible for every $c \ge 0$, and for every $c < 0$ the process $I, P, -I$ through a rational point $P$ of the flow is indivisible: the interior's collapse is never rational, and its indivisibility is the return to $-I$.

[Original theorem · line 131](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L131) · `ObeliskV6.Bridges.ReadingDivides.nested_divides, ObeliskV6.Bridges.ReadingDivides.FlowPt, ObeliskV6.Bridges.ReadingDivides.shadowAlong, ObeliskV6.Bridges.ReadingDivides.xy_pos, ObeliskV6.Bridges.ReadingDivides.slope_falls, ObeliskV6.Bridges.ReadingDivides.separated_divi`

### BP-dynamics-15 · Divisible only at the complex ports

The interior flow $U = cI - isH$ is unitary, and its shadow in a reading is $\mathrm{sym}_2(c^2 - s^2 + 2s^2w^2)$. It is divisible exactly at $w^2 = 1$, where the reading passes through the complex ports; the reading's cross-ratio with the ports is $\chi = -(1-w)/(1+w)$, and a real reading is harmonic with them.

[Original theorem · line 141](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L141) · `ObeliskV6.Bridges.UnitaryShadow.u00, ObeliskV6.Bridges.UnitaryShadow.u01, ObeliskV6.Bridges.UnitaryShadow.u10, ObeliskV6.Bridges.UnitaryShadow.u11, ObeliskV6.Bridges.UnitaryShadow.U_unitary, ObeliskV6.Bridges.UnitaryShadow.shadow_entries, ObeliskV6.Bridges.UnitaryShadow`

### BP-dynamics-16 · A shared port never collapses

Two agents sharing one port act by upper-triangular tables in a basis whose first direction is the shared port; their products stay upper triangular, and read with the shared port as the first direction the shadow never collapses: a determinant-one matrix fixing the first direction has permanent one. The boundary's shadow divides from time $x_1$ to $x_2$ exactly when $x_1 \le x_2$.

[Original theorem · line 151](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L151) · `ObeliskV6.Bridges.SharedPortShadow.Upper, ObeliskV6.Bridges.SharedPortShadow.upper_mul, ObeliskV6.Bridges.SharedPortShadow.perm_upper, ObeliskV6.Bridges.SharedPortShadow.never_collapses, ObeliskV6.Bridges.SharedPortShadow.upper_shadow, ObeliskV6.Bridges.SharedPortShadow`

### BP-dynamics-17 · Overshoot leaves no order-preserving root

The discrete replicator step of a two-strategy game is a deterministic map, not a table. Its fixed directions are the game's cubic. When it overshoots the interior rest point it has no order-preserving square root: the hawk--dove game $(-1/4, 1, 1, -1/4)$ at $s = 2/5$ is a witness.

[Original theorem · line 161](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L161) · `Obelisk.Readings.Dynamics.Selection.selF, Obelisk.Readings.Dynamics.Selection.selection_wedge, Obelisk.Readings.Dynamics.Selection.f1, Obelisk.Readings.Dynamics.Selection.f2, Obelisk.Readings.Dynamics.Selection.fbar, Obelisk.Readings.Dynamics.Selection.sel, Obelisk.Read`

### BP-dynamics-18 · A reading closes exactly when its obstruction vanishes

A reading $R$ with a lift $J$ ($RJ = 1$, $P = JR$) closes under an operation $\Phi$ ($R\Phi = MR$) exactly when $R\Phi = R\Phi JR$, which is the obstruction $P\Phi(1-P)$ read through $R$. For a pooling this is lumpability, and closing under each allowed operation gives closing under every composite: exact for every later response.

[Original theorem · line 171](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L171) · `Obelisk.Readings.Dynamics.Closure.tmul_assoc2, Obelisk.Readings.Dynamics.Closure.Eq2, Obelisk.Readings.Dynamics.Closure.ClosesUnder, Obelisk.Readings.Dynamics.Closure.tmul_congr_left, Obelisk.Readings.Dynamics.Closure.tmul_congr_right, Obelisk.Readings.Dynamics.Closure.`

### BP-dynamics-19 · A fusion rule does not force memory

The normalised Ising fusion algebra as stochastic tables on four states ($G^2 = 1$, $GD = DG = D$, $D^2 = (1+G)/2$, $D$ not invertible) gives the divisible process $1, D, D^2$: the indivisible shadow of the defect came from its signs, not from its fusion rule. A closed route.

[Original theorem · line 179](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L179) · `Obelisk.Readings.Dynamics.Closure.isingG, Obelisk.Readings.Dynamics.Closure.isingD, Obelisk.Readings.Dynamics.Closure.isingHalf, Obelisk.Readings.Dynamics.Closure.check4, Obelisk.Readings.Dynamics.Closure.check4_sound, Obelisk.Readings.Dynamics.Closure.ising_stochastic,`

### BP-dynamics-20 · An indivisible process needs more states than readings

An indivisible process on $n$ readings is not the powers of any table on those readings. The triangle $(-1,-1), (1,-1/3), (-1/3,1)$ holds the diamond of the four preparations $\pm X, \pm Z$ at contrast $2/3$.

[Original theorem · line 187](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L187) · `Obelisk.Readings.Dynamics.Closure.divides_congr_n, Obelisk.Readings.Dynamics.Closure.iter_stochastic, Obelisk.Readings.Dynamics.Closure.indivisible_not_chain, Obelisk.Readings.Dynamics.Closure.twoCell_memory, Obelisk.Readings.Dynamics.Closure.combo, Obelisk.Readings.Dyn`

### BP-dynamics-21 · The observed part is indivisible

The step $(x, u) \mapsto (x + u, -u)$ on $\mathbb{Z}/3 \times \{\pm 1\}$ is a permutation, so the whole is divisible. Its observed $x$ leaves its start uniformly and then returns surely, and nothing joins those two tables: the part is indivisible and no three-state chain.

[Original theorem · line 197](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L197) · `Obelisk.Readings.Dynamics.Observed.hstep, Obelisk.Readings.Dynamics.Observed.hiddenT, Obelisk.Readings.Dynamics.Observed.readX, Obelisk.Readings.Dynamics.Observed.prepX, Obelisk.Readings.Dynamics.Observed.observed, Obelisk.Readings.Dynamics.Observed.away, Obelisk.Readin`

### BP-dynamics-22 · What a consolidation keeps; a memory in the present state

A consolidation keeps what a deterministic step needs exactly when the step's table is lumpable for it. An invariant of every step persists for any number of steps and its reading closes with the identity: a memory carried by the present state, with no register.

[Original theorem · line 205](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L205) · `Obelisk.Readings.Dynamics.Observed.detT, Obelisk.Readings.Dynamics.Observed.Descends, Obelisk.Readings.Dynamics.Observed.blockMass_det, Obelisk.Readings.Dynamics.Observed.descends_iff_lumpable, Obelisk.Readings.Dynamics.Observed.steps, Obelisk.Readings.Dynamics.Observed`

### BP-dynamics-23 · Indivisibility forces three states

The $X$ reading has mean $\lambda, 0, -r^2\lambda, \dots$: nothing joins the first turn to the second, so for $\lambda, r \ne 0$ it is indivisible, and no one stochastic table gives it as its powers applied to the reading at time $0$. Separately, two states' means lie on a line, which cannot hold the diamond for $\lambda \ne 0$: no two-state model exists.

[Original theorem · line 223](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L223) · `Obelisk.Readings.Dynamics.MemoryCost.turnX_no_join, Obelisk.Readings.Dynamics.MemoryCost.turnX_indivisible, Obelisk.Readings.Dynamics.MemoryCost.turnX_not_chain, Obelisk.Readings.Dynamics.MemoryCost.two_states_fail`

### BP-dynamics-24 · Three states exactly when $3r^2 \le 1$

Preparing the diamond makes the three states' means affinely independent, so a three-state table carrying the turn has trace $1$ and trace of its square $1 - 2r^2$; a nonnegative table has trace of its square at least $1/3$, so $3r^2 \le 1$. Conversely the triangle $(0, 1), (\mp 1, -1/2)$ carries the turn up to $r = 1/2$ and $(0, 1), (\mp 1/(2r), -1/2)$ from $1/2$ to $1/\sqrt 3$. Four states carry it for every $r \le 1$.

[Original theorem · line 231](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L231) · `Obelisk.Readings.Dynamics.MemoryCost.det3, Obelisk.Readings.Dynamics.MemoryCost.diamond_nondegenerate, Obelisk.Readings.Dynamics.MemoryCost.trace_one, Obelisk.Readings.Dynamics.MemoryCost.trace_sq, Obelisk.Readings.Dynamics.MemoryCost.trace_sq_ge, Obelisk.Readings.Dynam`

### BP-dynamics-25 · The memory cost is what indivisibility forces, up to $1/\sqrt 3$

For every $r > 0$ the $X$ reading is indivisible and no two-state model holds the diamond. With the diamond at contrast $1/2$, a classical model needs three states exactly when $3r^2 \le 1$, and four always suffice; above $1/\sqrt 3$ the extra state is the trace bound's.

[Original theorem · line 244](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L244) · `Obelisk.Readings.Dynamics.MemoryCost.cost_is_indivisibility, Obelisk.Readings.Dynamics.MemoryCost.cost_is_indivisibility_at_half, Obelisk.Readings.Dynamics.MemoryCost.cost_exceeds_indivisibility_at_three_quarters`

### BP-dynamics-26 · The coarsest consolidation a braiding keeps

A consolidation finer than $q$ that a step descends to keeps $q$ of every later state, so the coarsest is the reading of $q$ along the future. Two of the four distinctions under the braiding $B(x, y) = (2x - y \bmod 4, x)$: the full twist $B^2$ descends to the nine rail counts, $B$ does not, and the coarsest consolidation closed under $B$ has thirteen classes. (For $n = 2, \dots, 7$ distinctions under the full twist of any pair the counts $9, 56, 233, 972, 3981, 16144$ are exact engine certificates.)

[Original theorem · line 254](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L254) · `Obelisk.Readings.Dynamics.Consolidation.steps_lt, Obelisk.Readings.Dynamics.Consolidation.closed_refines_orbit, Obelisk.Readings.Dynamics.Consolidation.refl, Obelisk.Readings.Dynamics.Consolidation.braid, Obelisk.Readings.Dynamics.Consolidation.mark0, Obelisk.Readings.D`

### BP-dynamics-27 · A holonomy kept by a gauge walk

On a triangle of edge signs every gauge move keeps the holonomy, and the gauge orbits are the two holonomy classes. The walk moving at a uniform vertex is stochastic, lumpable for the holonomy, and the identity on it: one bit kept at every step with no register.

[Original theorem · line 262](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L262) · `Obelisk.Readings.Dynamics.Consolidation.edgesAt, Obelisk.Readings.Dynamics.Consolidation.gauge, Obelisk.Readings.Dynamics.Consolidation.holonomy, Obelisk.Readings.Dynamics.Consolidation.gauge_lt, Obelisk.Readings.Dynamics.Consolidation.gauge_keeps, Obelisk.Readings.Dyna`

### BP-dynamics-28 · Agents coupled to an environment

Under a product step $A \otimes B$ the first part evolves by $A$ on its own: isolation is factorisation. A stateful environment can make an agent's own sequence no chain. Two agents that never read each other pass a bit through a shared environment in two steps. A chain read every $k$ steps is a semigroup; the reset to one state is idempotent and divisible and keeps nothing.

[Original theorem · line 270](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L270) · `Obelisk.Readings.Dynamics.Agents.sumTo_append, Obelisk.Readings.Dynamics.Agents.sumTo_pairs, Obelisk.Readings.Dynamics.Agents.pairT, Obelisk.Readings.Dynamics.Agents.first, Obelisk.Readings.Dynamics.Agents.isolated_blockMass, Obelisk.Readings.Dynamics.Agents.isolated_lu`

### BP-dynamics-29 · A merge is exact under every policy that reads only the merge

One table per action and a policy give one stochastic step, the same at every step; feedback read from the agent's own state is again a policy. A merge lumpable for every action is exact under every policy that reads only the merge, and then for every later input sequence. A policy that reads the merged-away distinction breaks it: two blocks, the actions stay and swap, and the policy that stays in state $0$ and swaps in $1$.

[Original theorem · line 278](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L278) · `Obelisk.Readings.Dynamics.Policy.sumTo_swap, Obelisk.Readings.Dynamics.Policy.sumTo_mul_left, Obelisk.Readings.Dynamics.Policy.policyT, Obelisk.Readings.Dynamics.Policy.IsPolicy, Obelisk.Readings.Dynamics.Policy.policyT_stochastic, Obelisk.Readings.Dynamics.Policy.feedb`

### BP-dynamics-30 · Two-state tables share one port

Every two-state stochastic table keeps the direction $(1, -1)$ and acts on the mass of reading $0$ as an affine map $x \mapsto r x + (1 - r) c$; every such contraction is a stochastic table. So hyperbolic maps of the line are two-state tables in one frame exactly when they share their repelling point. The two orders of two of them differ by $(1 - r_A)(1 - r_B)(c_B - c_A)$ on every input while having the same spectrum, and their commutator squares to zero. A two-state table with a stochastic inverse is a permutation.

[Original theorem · line 288](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L288) · `Obelisk.Readings.Dynamics.CommonPort.kernel_line, Obelisk.Readings.Dynamics.CommonPort.affine_form, Obelisk.Readings.Dynamics.CommonPort.affT, Obelisk.Readings.Dynamics.CommonPort.affT_stochastic, Obelisk.Readings.Dynamics.CommonPort.affT_acts, Obelisk.Readings.Dynamics`

### BP-dynamics-31 · Response sufficiency forces a scalar anticommutator

In a basis where the sharp reading $U$ is diagonal, in any dimension: if $V^2 = I$, $V$ is not scalar, and every state on either $U$ sector gives $V$ the same mean, then $UV + VU = 2\kappa_0 I$; conversely; and then the chance of $V = b$ after $U = a$ is $(1 + ab\kappa_0)/2$, symmetric in $a$ and $b$.

[Original theorem · line 296](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L296) · `Obelisk.Readings.Dynamics.Sufficiency.Signs, Obelisk.Readings.Dynamics.Sufficiency.diagT, Obelisk.Readings.Dynamics.Sufficiency.Scalar, Obelisk.Readings.Dynamics.Sufficiency.Sufficient, Obelisk.Readings.Dynamics.Sufficiency.anticomm_entry, Obelisk.Readings.Dynamics.Suff`

### BP-dynamics-32 · Polarity signs cost one bit per independent loop

Signs on the six links of four ports: reversing a port's polarity keeps the three independent loop products, the loop products are a complete invariant of the switching class, there are $2^{b_1} = 8$ classes, and a compaction that keeps every loop's product needs eight values. A count of ones over two agents is kept by exchanging them or toggling both, not by toggling one.

[Original theorem · line 304](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L304) · `Obelisk.Readings.Dynamics.Switching.linksAt, Obelisk.Readings.Dynamics.Switching.flipAt, Obelisk.Readings.Dynamics.Switching.flipSet, Obelisk.Readings.Dynamics.Switching.loops, Obelisk.Readings.Dynamics.Switching.flip_keeps, Obelisk.Readings.Dynamics.Switching.loopRep,`

### BP-dynamics-33 · A Markov whole whose memory is one bit no coalition sees

Three agents each multiply their own sign by their own input from a shared port with law $(1 + \lambda \prod s)/8$. The step is stochastic and local, the parity is lumpable, for $\lambda \ne 0$ the least deterministic predictive state is the parity, one bit, and the next value of any one or two agents is uniform and independent of the next parity. (For $n = 2, \dots, 6$ agents and every proper coalition this is an exact engine certificate.)

[Original theorem · line 312](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L312) · `Obelisk.Readings.Dynamics.ParityProcess.pbit, Obelisk.Readings.Dynamics.ParityProcess.par, Obelisk.Readings.Dynamics.ParityProcess.portLaw, Obelisk.Readings.Dynamics.ParityProcess.step, Obelisk.Readings.Dynamics.ParityProcess.pbit_xor, Obelisk.Readings.Dynamics.ParityPr`

### BP-dynamics-34 · When two-port transport is binary

Frame changes keeping two ports are $t \mapsto \pm t + s$ in the logarithmic chart. A recalibration cannot remove a translation round a loop, two reflections compose to a translation, and a family of loop frames recalibrates to signs alone exactly when its translations and its products of two reflections vanish.

[Original theorem · line 320](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L320) · `Obelisk.Readings.Dynamics.FrameHolonomy.Frame, Obelisk.Readings.Dynamics.FrameHolonomy.Frame.sign, Obelisk.Readings.Dynamics.FrameHolonomy.Frame.act, Obelisk.Readings.Dynamics.FrameHolonomy.Frame.comp, Obelisk.Readings.Dynamics.FrameHolonomy.comp_act, Obelisk.Readings.D`

### BP-dynamics-35 · Two cheap reflections cost the order of their product together

A stochastic table carrying a rotation of order $m$ on means not all zero needs at least $m$ states. Hence one classical model carrying the reflections across the $X$ axis and across the axis at $\pi/m$ has at least $m$ states; each reflection alone is a permutation of three states, and the regular $m$-gon carries both with exactly $m$.

[Original theorem · line 328](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L328) · `ObeliskV6.Analysis.Memory.ReflectionMemory.mixture_extreme, ObeliskV6.Analysis.Memory.ReflectionMemory.states_ge, ObeliskV6.Analysis.Memory.ReflectionMemory.refl_refl, ObeliskV6.Analysis.Memory.ReflectionMemory.carries_comp, ObeliskV6.Analysis.Memory.ReflectionMemory.tw`

### BP-dynamics-36 · Every word passes alone, the pair needs four

Every word in $A = a\,\mathrm{diag}(1,-1)$, $B = b\,\sigma_x$ is $a^i b^j$ times a symmetry of the square, and $AB$ is the quarter-turn of strength $ab$. No common three-state model exists where $a^{-2} + b^{-2} < 4$: everywhere on $ab = 1/\sqrt3$ with $a, b < 1$, and at $a = b = 3/4$.

[Original theorem · line 335](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L335) · `ObeliskV6.Analysis.Memory.PairNeedsFour.word_type, ObeliskV6.Analysis.Memory.PairNeedsFour.AB_turn, ObeliskV6.Analysis.Memory.PairNeedsFour.pair_needs_four, ObeliskV6.Analysis.Memory.PairNeedsFour.boundary_needs_four, ObeliskV6.Analysis.Memory.PairNeedsFour.three_quarte`

### BP-dynamics-37 · The exterior bank is a finite corner check

A fixed model whose error is at most $B$ at three corners of a rectangle of designs has error at most $B$ on the whole rectangle, and a finite list of such models covering the exterior of the product boundary gives the exterior bound of the design gap.

[Original theorem · line 342](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L342) · `ObeliskV6.Analysis.Memory.ExteriorCover.affine_abs, ObeliskV6.Analysis.Memory.ExteriorCover.err_rect, ObeliskV6.Analysis.Memory.ExteriorCover.dist_on_boundary, ObeliskV6.Analysis.Memory.ExteriorCover.exteriorBank_of_bank`

### BP-dynamics-38 · Exchanging preparations and readouts

With $\Pi = \mathrm{diag}\,\pi$ for a positive stationary law, $W^* = Q^T\Pi/\lambda$, $Q^* = \lambda\Pi^{-1}W^T$, $T^* = \Pi^{-1}T^T\Pi$ is an admissible model on the same states, its table on a word is the transpose of the original's on the reversed word, and the construction is an involution.

[Original theorem · line 349](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L349) · `ObeliskV6.Analysis.Memory.PrepReadoutDuality.dualT_stochastic, ObeliskV6.Analysis.Memory.PrepReadoutDuality.dualW_admissible, ObeliskV6.Analysis.Memory.PrepReadoutDuality.dualQ_admissible, ObeliskV6.Analysis.Memory.PrepReadoutDuality.prod_dualT, ObeliskV6.Analysis.Memor`

### BP-dynamics-39 · The quotient Gram matrix has an eigenvalue at most one half

For two gates with quotient coefficient vectors in the fixed triangle and any twists, the quotient Gram matrix $G$ has $\lambda_{\min}(G) \le 1/2$.

[Original theorem · line 356](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L356) · `ObeliskV6.Analysis.Memory.GramHalf.form_nonneg, ObeliskV6.Analysis.Memory.GramHalf.form_trace_det, ObeliskV6.Analysis.Memory.GramHalf.vertex_direction, ObeliskV6.Analysis.Memory.GramHalf.gram_half`

### BP-dynamics-40 · The witness table is at least $\lambda r_s/2$ from every three-state model

For $0 < s \le 1$ and $\lambda > 0$ every common three-state model misses some entry of the table of $I, sS_0, sS_1$ by at least $\lambda r_s/2$, $r_s = (4s + 1 - \sqrt{4s^2 + 8s + 7})/6$; at $s = 3/4$ this is $\lambda(8 - \sqrt{61})/24$.

[Original theorem · line 364](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L364) · `ObeliskV6.Analysis.Memory.OptimalWitness.gq_expand, ObeliskV6.Analysis.Memory.OptimalWitness.gram_stochastic, ObeliskV6.Analysis.Memory.OptimalWitness.prod_far, ObeliskV6.Analysis.Memory.OptimalWitness.prod_near, ObeliskV6.Analysis.Memory.OptimalWitness.det_bound, Obeli`

### BP-dynamics-41 · The exterior bank, checked in the kernel

BM-006's 576 exact rational models, each checked admissible and within $B$ at three corners of its rectangle by kernel evaluation in exact rational arithmetic, cover the exterior of the product boundary, so the exterior hypothesis of the design gap holds outright.

[Original theorem · line 372](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L372) · `ObeliskV6.Analysis.Memory.ExteriorCheck.pred_cast, ObeliskV6.Analysis.Memory.ExteriorCheck.target_cast, ObeliskV6.Analysis.Memory.ExteriorCheck.checkEntry_sound, ObeliskV6.Analysis.Memory.ExteriorCheck.chain_covers, ObeliskV6.Analysis.Memory.ExteriorCheck.serves_of_inte`

### BP-dynamics-42 · The witness distance is exact

BM-005's equal-error model is admissible and misses each of the 24 probabilities by exactly $r_s/4$ at $s = 3/4$, $\lambda = 1/2$; hence $\operatorname{dist}(3/4, 3/4, \lambda) = \lambda(8 - \sqrt{61})/24$ for $0 < \lambda \le 1/2$.

[Original theorem · line 381](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L381) · `ObeliskV6.Analysis.Memory.OptimalConstruction.witness, ObeliskV6.Analysis.Memory.OptimalConstruction.witness_admissible, ObeliskV6.Analysis.Memory.OptimalConstruction.witness_err, ObeliskV6.Analysis.Memory.OptimalConstruction.dist_eq`

### BP-dynamics-43 · A forced reversible gate architecture

Under BM-011's classification of the minimisers on the central slab, the two gates of every minimiser share a strictly positive stationary law, satisfy detailed balance with respect to it, and do not commute.

[Original theorem · line 390](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L390) · `ObeliskV6.Analysis.Memory.ReversibleArchitecture.tgate_detailed_balance, ObeliskV6.Analysis.Memory.ReversibleArchitecture.tgate_stationary, ObeliskV6.Analysis.Memory.ReversibleArchitecture.tgate_noncommute, ObeliskV6.Analysis.Memory.ReversibleArchitecture.minimisers_rev`

### BP-dynamics-44 · The classical cost of a continuous spiral

The regular $k$-gon cycle generator carries $v(t) = v(0)e^{-\gamma t}R(\omega t)$ with nonnegative rates exactly when $|\omega|/\gamma \le \cot(\pi/k)$, i.e. $k \ge \pi/\arctan(\gamma/|\omega|)$; given the stochastic sector inequality, no $k$-state generator with eigenvalue $-\gamma + i\omega$ has fewer states, so the cost is $\max\{3, \lceil \pi/\arctan(\gamma/|\omega|)\rceil\}$.

[Original theorem · line 398](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L398) · `ObeliskV6.Analysis.Memory.SpiralMemory.polygon_carries, ObeliskV6.Analysis.Memory.SpiralMemory.polygon_generator, ObeliskV6.Analysis.Memory.SpiralMemory.rates_nonneg_iff, ObeliskV6.Analysis.Memory.SpiralMemory.cot_iff, ObeliskV6.Analysis.Memory.SpiralMemory.least_count,`

### BP-dynamics-45 · An exactly reproduced response exponent is an eigenvalue

If $p T^n w = \lambda z^n$ for every $n$ with $\lambda \ne 0$, then $z$ is a root of the characteristic polynomial of $T$, so an eigenvalue of $T$.

[Original theorem · line 406](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L406) · `ObeliskV6.Analysis.Memory.SpectralInheritance.charpoly_root, ObeliskV6.Analysis.Memory.SpectralInheritance.eigen, ObeliskV6.Analysis.Memory.SpectralInheritance.eigen_real`

### BP-dynamics-46 · Contracted $k$-gon necessity, $k(9) = 11$, and compositional port-contract memory

For $k \ge 3$, separated unit-circle vertex caps force $a \cos(\max(\pi/m, \pi/k - \pi/m)) \le \cos(\pi/k)$ at step $2\pi/m$, and any unit-circle $k$-gon containing a radius-$a$ regular $m$-gon satisfies $a \cos(\pi/m) \le \cos(\pi/k)$. At nine full-contrast dualities, $10$ states fail and an explicit rational $11$-state model succeeds ($k(9) = 11$). Delayed Moore simulations compose without forming product spaces, deterministic contracts admit no classical stochastic compression, and the $6$-state approval contract has infinite Hankel rank at most $5$.

[Original theorem · line 413](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L413) · `ObeliskV6.Analysis.Memory.ContractedPolygon.triangle_pair, ObeliskV6.Analysis.Memory.ContractedPolygon.gram_triangle_bound, ObeliskV6.Analysis.Memory.ContractedKGon.kgon_cap_pair_disjunction, ObeliskV6.Analysis.Memory.ContractedKGon.kgon_angular_bound, ObeliskV6.Analysi`

### BP-dynamics-47 · Complex tunnelling $\mathbb{H}^3$ / $U(4)$ Halmos dilation, memory bisector/extremal, and Krylov PBH through $n = 6$

Self-dual complex transport preserves $Z_c$, pull-barrier $D_{\max}$ equals the Hilbert rapidity, and $3+1$ Hermitian forms realize $\mathbb{H}^3$ isometries, loxodromic screw motion, and $2$-channel $U(4)$ Halmos dilation. Memory bisector, shift, and extremal bounds are proved, and `Cone3D(n)` has zero blind space over time at $n = 5$ and $n = 6$.

[Original theorem · line 421](file:///Users/will/Developer/obelisk-v7/blueprint/src/dynamics.tex#L421) · `ObeliskV6.Analysis.TunnellingComplex.selfDual_keeps_Zc_lossless, ObeliskV6.Analysis.TunnellingHilbert.pullBarrier_hilbert, ObeliskV6.Analysis.HermitianHilbert.HForm.halmosDilation_unitary, ObeliskV6.Analysis.HermitianHilbert.HForm.halmosDilation_flux_balance, ObeliskV6.`

## Games · 47

### BP-games-1 · The cocycle criterion

A table is a gradient exactly when every triangle sum vanishes: the full simplex has no first cohomology. A zero-sum symmetric game has an exact potential exactly when its table is a gradient. Rock--paper--scissors has triangle sum $3$, so no rating decides it; on two strategies every zero-sum table is a gradient.

[Original theorem · line 15](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L15) · `Obelisk.Games.gradient_iff_cocycle, Obelisk.Games.cocycle_iff_coboundary, Obelisk.Games.potential_zeroSum_gradient, Obelisk.Games.rps_not_gradient, Obelisk.Games.two_strategies_gradient`

### BP-games-2 · The transitive and cyclic parts

Every zero-sum table on $n$ strategies is the gradient of its mean-payoff rating plus a cyclic part with zero row sums, the two orthogonal. Triangle sums see only the cyclic part, and the table minus its cyclic part is the coboundary of its rating on the boundary's intervals.

[Original theorem · line 28](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L28) · `Obelisk.Games.rating, Obelisk.Games.cyc, Obelisk.Games.cyc_row_zero, Obelisk.Games.split_orthogonal, Obelisk.Games.triangle_sees_cyc, Obelisk.Games.gradient_iff_cyc_zero, Obelisk.Games.flat_iff_cyc_zero, Obelisk.Games.sub_cyc_coboundary, Obelisk.Games.cyc_flat_iff_zero`

### BP-games-3 · Zero-sum is odd, common interest is even

Each field chooses a setpoint depth; the play is a point and the boundary is where the two choices agree. A payoff is zero-sum between the fields exactly when it is odd under the swap, of common interest exactly when even, and every payoff splits uniquely into the two. A zero-sum game is a draw on the boundary. A zero-sum table is fixed by its endpoint totals exactly when it is a gradient: the totals see the transitive part and lose the cyclic part.

[Original theorem · line 38](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L38) · `Obelisk.Games.zeroSum_iff_odd, Obelisk.Games.commonInterest_iff_even, Obelisk.Games.split_game, Obelisk.Games.split_unique, Obelisk.Games.zeroSum_draw_on_boundary, Obelisk.Games.odd_iff_zeroSum, Obelisk.Games.endpoint_sees_gradient`

### BP-games-4 · Measure or guess

Guessing pays $|D|$ and measuring pays the base norm $\max(|D|, k|v|)$, half the trace norm of a matrix with eigenvalues $D \pm kv$. The value of measuring is zero exactly on the convex cone and is the departure at an exterior site, so a population of measurers and guessers is at rest at a mixed share exactly on the boundary.

[Original theorem · line 48](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L48) · `Obelisk.Games.half_trace_norm, Obelisk.Games.value_zero_iff_inK, Obelisk.Games.value_exterior_eq_departure, Obelisk.Games.value_zero_iff_boundary, Obelisk.Games.step_rest_iff, Obelisk.Games.rest_iff_boundary`

### BP-games-5 · The zero-sum replicator conserves relative entropy (Mathlib)

In a zero-sum game the mean payoff is zero, and along the replicator flow the relative entropy of an interior rest point to the population is constant.

[Original theorem · line 57](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L57) · `ObeliskV6.Analysis.Games.quad_zero, ObeliskV6.Analysis.Games.rest_pairing_zero, ObeliskV6.Analysis.Games.potential_const, ObeliskV6.Analysis.Games.relEnt_const`

### BP-games-6 · The replicator step is Bayes' rule

One replicator step with a fitness that does not depend on the population is Bayes' rule; two steps are one step with the product fitness; an equal fitness leaves the population where it is.

[Original theorem · line 65](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L65) · `Obelisk.Games.repStep_eq_posterior, Obelisk.Games.repStep_sum, Obelisk.Games.repStep_comp, Obelisk.Games.repStep_const`

### BP-games-7 · Kelly growth is a channel rate (Mathlib)

Staking fractions $b$ grows slower than staking the law $p$ by exactly the relative entropy of $p$ to $b$. Seeing a side reading before betting raises the best growth by exactly the shared information of the outcome and the reading; the informed bettor stakes the posterior, a replicator step.

[Original theorem · line 72](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L72) · `ObeliskV6.Analysis.Games.growth_gap, ObeliskV6.Analysis.Games.kelly_optimal, ObeliskV6.Analysis.Games.kelly_unique, ObeliskV6.Analysis.Games.sideInfo_gain`

### BP-games-8 · The stable set follows the swap

A two-port game is a symmetric game on the two ports. Exchanging the ports sends the stable set to its image under $s \mapsto 1 - s$. In a game the exchange fixes, a unique stable share is $\tfrac12$; at every exterior cell the radial and vertical arms are equal, so the port-sharing game's stable set is exactly $\{\tfrac12\}$.

[Original theorem · line 82](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L82) · `Obelisk.Games.IsESS, Obelisk.Games.portSwap, Obelisk.Games.ess_portSwap, Obelisk.Games.unique_ess_half, Obelisk.Games.share_ess_iff, Obelisk.Games.cell_ess_iff`

### BP-games-9 · A population is a graph

An agent is an unordered pair of distinct directions; a population is a graph with ports as vertices and agents as edges. Two different agents share at most one port. An agent's two strategies are its two ports, and reading it the other way round is the exchange of ports.

[Original theorem · line 92](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L92) · `Obelisk.Games.Agent.same_iff, Obelisk.Games.Agent.two_shared_same, Obelisk.Games.Agent.shareOne_unique, Obelisk.Games.Agent.mixAt_flip, Obelisk.Games.flip_ess`

### BP-games-10 · Congestion on ports

An agent pays the number of agents on the port it uses. One agent's change of port changes $\sum_v \mathrm{load}(v)^2$ by twice its change of cost: an exact potential game. The half-and-half mix rests exactly when every agent joins two ports of equal degree, and along a cycle of agents the replicator field points away from it: a cycle settles on one of its two orientations.

[Original theorem · line 100](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L100) · `Obelisk.Games.rosenthal, Obelisk.Games.half_rest_iff, Obelisk.Games.half_breaks_along_cycles`

### BP-games-11 · The value of knowing which port is live (Mathlib, Kelly 1956)

If an agent learns which of its two ports is live (for example through a shared port, by the reading of the module), that knowledge is worth the entropy of its port law, one bit at the even mix (Kelly 1956); an independent reading is worth nothing.

[Original theorem · line 108](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L108) · `ObeliskV6.Analysis.Games.known_gain, ObeliskV6.Analysis.Games.shared_port_worth, ObeliskV6.Analysis.Games.shared_port_half, ObeliskV6.Analysis.Games.independent_worth_zero`

### BP-games-12 · What a second agent's reading is worth, derived from sharing a port (Mathlib)

Ports carry independent states with laws $\mu_v$. Agent $A$ bets on the state of its port $p$; agent $B$ reads the states of its own two ports. The joint law of $A$'s outcome and $B$'s reading is derived from the port states: if $B$ holds $p$ it is $[a = b_1]\,\mu_p(a)\,\mu_t(b_2)$, and if $B$ holds neither it is a product. Seeing $B$'s reading raises $A$'s Kelly growth by exactly $H(\mu_p)$ when they share the port bet on (one bit at the even law), and by nothing when they share no port.

[Original theorem · line 116](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L116) · `ObeliskV6.Analysis.Games.SharedPortKelly.ind_prod, ObeliskV6.Analysis.Games.SharedPortKelly.joint_factor, ObeliskV6.Analysis.Games.SharedPortKelly.sum_bool, ObeliskV6.Analysis.Games.SharedPortKelly.joint_shared, ObeliskV6.Analysis.Games.SharedPortKelly.joint_disjoint, O`

### BP-games-13 · Cross-ratio payoffs are projective invariants of common interest

A payoff that is a function of the cross-ratio of two agents' ports is unchanged by every projective change. Exchanging the agents leaves the cross-ratio unchanged, so such games are of common interest with no zero-sum and no cyclic part; reading one agent the other way round inverts the cross-ratio.

[Original theorem · line 126](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L126) · `ObeliskV6.Bridges.Games.CrossRatio.bracket_apply, ObeliskV6.Bridges.Games.CrossRatio.crossRatio_apply, ObeliskV6.Bridges.Games.CrossRatio.crossRatio_swap, ObeliskV6.Bridges.Games.CrossRatio.crossNum_flip, ObeliskV6.Bridges.Games.CrossRatio.crossTable_commonInterest, Obe`

### BP-games-14 · The harmonic case: each agent exchanges the other's ports

The agent with ports $c, d$ sends the port $a$ of another agent to its other port $b$ exactly when the cross-ratio is $-1$, and mutually. The agents of the harmonic quadruple are $-Z$ and $-2X$. Two agents with one port in common share exactly one port, so their commutator is a nonzero boundary element.

[Original theorem · line 134](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L134) · `ObeliskV6.Bridges.Games.CrossRatio.portElement_fixes, ObeliskV6.Bridges.Games.CrossRatio.portElement_sq, ObeliskV6.Bridges.Games.CrossRatio.harmonic_iff, ObeliskV6.Bridges.Games.CrossRatio.harmonic_mutual, ObeliskV6.Bridges.Games.CrossRatio.dualities_harmonic, ObeliskV6`

### BP-games-15 · The cyclic part of a three-agent game is the triangle term

The triple number $\operatorname{tr}(A[B,C])$ of three agents is zero on a star and $-8[a,b][b,c][c,a]$ on a triangle. On three strategies the cyclic part of every zero-sum table is its triangle sum over $3$ times rock--paper--scissors. The game in which each pair plays through the third is a coboundary exactly on a star.

[Original theorem · line 144](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L144) · `Obelisk.Games.triple_star, Obelisk.Games.triple_triangle, Obelisk.Games.cyc_three, Obelisk.Games.medium_gradient_iff, Obelisk.Games.star_gradient, Obelisk.Games.triangle_not_gradient`

### BP-games-16 · A population's game is a coboundary exactly when its graph has no triangle

For every finite simple graph of agents on ports in general position, let each pair of meeting agents play through every third agent meeting both. A third agent meeting two agents either shares their common port, contributing $0$, or closes a triangle with them, and in a simple graph at most one agent does; on a triangle the triangle sum is $3\omega \ne 0$. So the population's game is a coboundary exactly when the graph of agents has no triangle.

[Original theorem · line 152](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L152) · `Obelisk.Games.Population.agentEl_at, Obelisk.Games.Population.star_zero, Obelisk.Games.Population.shape_case, Obelisk.Games.Population.triangle_shape, Obelisk.Games.Population.triangle_ne, Obelisk.Games.Population.meet_symm, Obelisk.Games.Population.common_rot, Obelisk.`

### BP-games-17 · Shared, linked, unlinked

A game read from the contact of two agents is of common interest. Two agents coexist at half and half exactly when their contact pays more than sharing. A payoff that does not depend on which port an agent uses leaves the congestion field unchanged, so linking changes no rest.

[Original theorem · line 160](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L160) · `Obelisk.Games.contact_symm, Obelisk.Games.contactTable_commonInterest, Obelisk.Games.swapFixed_ess_iff, Obelisk.Games.pair_contact_ess_iff, Obelisk.Games.orientation_free_field`

### BP-games-18 · The triangle flow keeps relative entropy (Mathlib)

The triangle game is the triple number times the cyclic table; its replicator conserves the relative entropy of the even mix; on a star nothing moves.

[Original theorem · line 168](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L168) · `ObeliskV6.Analysis.Games.triangleTable_zeroSum, ObeliskV6.Analysis.Games.uniform_rest, ObeliskV6.Analysis.Games.triangle_relEnt_const, ObeliskV6.Analysis.Games.star_still`

### BP-games-19 · Only when a port's advantage ignores the population

Along $\dot A = [A, B]$ the square of $A$ and $\operatorname{tr}(AB)$ are constant and the ports move by $-B$. Some $B$ moves an agent's mix exactly as the two-port replicator does exactly when $a - b - c + d = 0$, and then $B$ commutes with the agent; with an interior rest point no $B$ does.

[Original theorem · line 178](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L178) · `ObeliskV6.Bridges.Games.Commutator.sq_rate, ObeliskV6.Bridges.Games.Commutator.fix_rate, ObeliskV6.Bridges.Games.Commutator.bracket_rate, ObeliskV6.Bridges.Games.Commutator.point_rate, ObeliskV6.Bridges.Games.Commutator.commutator_iff, ObeliskV6.Bridges.Games.Commutator`

### BP-games-20 · Two splits, and the population

Exchanging an agent's ports is conjugation by the exterior element $X$; zero-sum against common interest is the split by the interior element $J$. A population moving by the commutator with its sum keeps the sum, every $\operatorname{tr}(A_iA_j)$ and every triple number: commutator flows are symmetries of every port game.

[Original theorem · line 186](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L186) · `ObeliskV6.Bridges.Games.Commutator.portSwap_conj, ObeliskV6.Bridges.Games.Commutator.zeroSum_iff_J, ObeliskV6.Bridges.Games.Commutator.commonInterest_iff_J, ObeliskV6.Bridges.Games.Commutator.zeroSum_portSwap_odd, ObeliskV6.Bridges.Games.Commutator.commutant_split, Obel`

### BP-games-21 · Three rest points and a pole

The two-port replicator is $xy(px + qy)/(x + y)$ with $p = a - c$, $q = b - d$. Its discriminant is $(pq)^2$. The third rest point is a mix exactly when the agents $\{\text{ports}\}$ and $\{\text{rest point}, \text{pole}\}$ are linked. As forms all games with three distinct rest points are alike; with the pole the four points carry the cross-ratio $p/q$, so two-port games form a one-parameter family.

[Original theorem · line 196](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L196) · `Obelisk.Games.rest_cubic, Obelisk.Games.cubic_zero_iff, Obelisk.Games.disc_square, Obelisk.Games.third_cases, Obelisk.Games.interior_iff_linked, Obelisk.Games.forms_one_class, Obelisk.Games.game_cross_ratio, Obelisk.Games.cross_portSwap`

### BP-games-22 · Stability from the pole

The interior rest point is stable exactly when $\kappa = p - q$, the bracket of the third root with the pole, is negative. The zero-sum part never decides it; the Hessian is definite for every game and blind to the sign. The relative entropy to the rest point changes at $\kappa (s - s^*)^2$ (Mathlib).

[Original theorem · line 204](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L204) · `Obelisk.Games.kappa_bracket, Obelisk.Games.rate_at_rest, Obelisk.Games.kappa_parts, Obelisk.Games.hessian_disc, Obelisk.Games.hessian_scale, ObeliskV6.Analysis.Games.kl_rate`

### BP-games-23 · Seven rest points, five invariants

The rest points of a three-strategy game are the fixed points of the quadratic map $x \mapsto x \circ Ax$: three corners, one on each edge (that edge's cubic) and one inside. The pole is the line $x_1 + x_2 + x_3 = 0$. When the interior rest point is non-degenerate ($a_i \ne 0$), the three edge cross-ratios and the two coordinates of the interior rest point fix the game up to scale.

[Original theorem · line 214](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L214) · `ObeliskV6.Bridges.Games.ThreeStrategy.rest_iff, ObeliskV6.Bridges.Games.ThreeStrategy.corner_rest, ObeliskV6.Bridges.Games.ThreeStrategy.edge_cubic, ObeliskV6.Bridges.Games.ThreeStrategy.interior_rest, ObeliskV6.Bridges.Games.ThreeStrategy.shift_rest, ObeliskV6.Bridges.`

### BP-games-24 · Rock--paper--scissors in the $n = 3$ invariants

Rock--paper--scissors conserves $x_1x_2x_3 = m^3 - ms + d$, written in the invariants $s$ and $d$ of the population's traceless part, and is not a commutator flow of the rung $n = 3$. The interior rest point is inside the triangle exactly when it is linked on two edges.

[Original theorem · line 222](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L222) · `ObeliskV6.Bridges.Games.ThreeStrategy.rps_product_rate, ObeliskV6.Bridges.Games.ThreeStrategy.product_invariants, ObeliskV6.Bridges.Games.ThreeStrategy.not_commutator, ObeliskV6.Bridges.Games.ThreeStrategy.rps_moves, ObeliskV6.Bridges.Games.ThreeStrategy.inside_iff_link`

### BP-games-25 · What survives on the sphere, and what replaces linking

Over $\mathbb{Q}(i)$ a port is a point of the sphere. Everything that was a ring identity survives: agents as pairs and their graph, the projective invariance of the cross-ratio, and the triangle term. The real payoffs are the real functions of $\tau = ((\chi+1)/(\chi-1))^2$, all of common interest. Two pairs of points on a sphere do not separate; four points lie on one circle exactly when the cross-ratio is real, and on it the pairs separate exactly when it is negative. Reality alone is not enough; for real ports the statement is the real linking.

[Original theorem · line 232](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L232) · `ObeliskV6.Bridges.Games.ComplexPorts.sphere_two_shared_same, ObeliskV6.Bridges.Games.ComplexPorts.crossNumC_apply, ObeliskV6.Bridges.Games.ComplexPorts.crossC_swap, ObeliskV6.Bridges.Games.ComplexPorts.crossC_flip, ObeliskV6.Bridges.Games.ComplexPorts.tau_flip, ObeliskV`

### BP-games-26 · Agents wired to any number of ports

Three agents through one port and three agents sharing ports pairwise meet pairwise alike, and their triple numbers are $0$ and $-8[a,b][b,c][c,a]$: the triple number keeps what the pairwise graph of agents loses. The potential $\sum_v \mathrm{load}(v)^2$ survives on hypergraphs; the uniform mix rests exactly when the ports of every agent have the same weighted degree $\sum_{j \ni v} 1/k_j$.

[Original theorem · line 242](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L242) · `Obelisk.Games.config_one, Obelisk.Games.config_two, Obelisk.Games.config_both_meet, Obelisk.Games.hyper_rosenthal, Obelisk.Games.uniform_rest_iff`

### BP-games-27 · Composition, obstruction and gauge

Two moves done and undone give their commutator at second order; two exterior moves reach an interior direction. A rating is unique up to a constant (degree 0), consistent ratings exist exactly when triangle sums vanish (degree 1), and the two symmetries of a game commute on payoffs while their matrices anticommute (degree 2). The frame map of three ports sends a fourth to a point fixed by the cross-ratio alone: four ports agree up to a projective change exactly when their cross-ratios agree.

[Original theorem · line 250](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L250) · `ObeliskV6.Bridges.Games.Composition.group_commutator, ObeliskV6.Bridges.Games.Composition.exterior_compose_interior, ObeliskV6.Bridges.Games.Composition.rating_unique, ObeliskV6.Bridges.Games.Composition.symmetries_commute, ObeliskV6.Bridges.Games.Composition.lifts_anti`

### BP-games-28 · Credit (Mathlib)

Credit, growth over the agent that predicts nothing, is $D(p\,\|\,u) - D(p\,\|\,b)$. A prediction that says nothing earns nothing; no prediction earns more than the true law and only it earns that much; credit is positive exactly when the prediction is closer to the outcome than the even law.

[Original theorem · line 258](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L258) · `ObeliskV6.Analysis.Games.credit_eq, ObeliskV6.Analysis.Games.credit_uniform_zero, ObeliskV6.Analysis.Games.credit_le, ObeliskV6.Analysis.Games.credit_eq_max_iff, ObeliskV6.Analysis.Games.credit_pos_iff`

### BP-games-29 · Below one bit harmonic conjugation is the unique stable response

A responder is paid the weight of its answer in the environment's symmetric law. Below one bit of collision entropy, with leaving the probe not a majority, harmonic conjugation is stable against every other response and nothing is stable against it; at the sharp witness it is paid nothing and no response is strictly stable.

[Original theorem · line 268](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L268) · `ObeliskV6.Bridges.Games.ResponseGame.free_ess_iff, ObeliskV6.Bridges.Games.ResponseGame.harmonic_ess, ObeliskV6.Bridges.Games.ResponseGame.harmonic_unique, ObeliskV6.Bridges.Games.ResponseGame.sharp_not_ess, ObeliskV6.Bridges.Games.ResponseGame.sharp_no_strict`

### BP-games-30 · The barrier is a valley in collision, crossed by selection

A population of two responses has collision $\tfrac12 + 2(s - \tfrac12)^2$: every path from identity to harmonic crosses one bit. Each replicator step multiplies the odds by $a/b$, so selection crosses from every mixed start within a bounded number of steps but cannot leave the pure identity state. With a reward $\lambda$ for matching another responder, $\lambda^2(p+q)^2 = (2C-1)(p-q)^2$, and one bit is the harmonic point $\chi = -1$. A bettor on the majority earns $D((m,1-m)\,\|\,(\tfrac12,\tfrac12))$, nothing at one bit (Mathlib).

[Original theorem · line 276](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L276) · `ObeliskV6.Bridges.Games.ResponseGame.pop_collision, ObeliskV6.Bridges.Games.ResponseGame.path_crosses, ObeliskV6.Bridges.Games.ResponseGame.odds_step, ObeliskV6.Bridges.Games.ResponseGame.step_down, ObeliskV6.Bridges.Games.ResponseGame.crossing_time, ObeliskV6.Bridges.G`

### BP-games-31 · The relation no local game sees, correlation devices, and the coupling

$J \otimes J$ is invisible to every game played with real local readings, and a local $Y$ reading sees it in the $3{+}1$ case. Entangled devices reach correlated equilibria that product devices do not, but shared classical randomness reaches them too; entanglement beats it only with inputs (CHSH, $2\sqrt2$ already in the real slice). The coupling $cI + s(J \otimes X)$ turns $J \otimes J$ into a local bias $2cs$, worth exactly the shared information it creates, positive exactly when the coupling turns (Mathlib).

[Original theorem · line 286](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L286) · `ObeliskV6.Bridges.Games.TwoCells.tr_Q_kron, ObeliskV6.Bridges.Games.TwoCells.local_blind, ObeliskV6.Bridges.Games.TwoCells.complex_sees_Q, ObeliskV6.Bridges.Games.TwoCells.product_device, ObeliskV6.Bridges.Games.TwoCells.bell_coordination, ObeliskV6.Bridges.Games.TwoCel`

### BP-games-32 · The derivation's settings reach Tsirelson's bound

$C^2 = 4 - [A_0, A_1] \otimes [B_0, B_1]$: the commutator carries the whole excess. On the real Bell state every four real settings give $S^2 \le 8$, and equality forces each party's settings to anticommute: they are the two dualities of a cell up to rotation, Bob's at $\cos^2 = \tfrac12$ to Alice's. Over $\mathbb{R}$, at Alice $X, Z$ and Bob $(X \pm Z)/\sqrt2$ the value is $2\sqrt2$ (in the rational formalisation \texttt{CHSH.lean}, $S^2 = 8$ is verified symbolically via the squared bound while rational settings approach it), and the CHSH game is won with probability $(2 + \sqrt2)/4 = \cos^2(\pi/8)$ against the classical $3/4$; the optimal state lies in the entangled Lagrangian $\langle XX, ZZ\rangle$.

[Original theorem · line 296](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L296) · `ObeliskV6.Bridges.Games.CHSH.anticomm_iff, ObeliskV6.Bridges.Games.CHSH.comm_is_J, ObeliskV6.Bridges.Games.CHSH.bell_correlation, ObeliskV6.Bridges.Games.CHSH.chsh_square, ObeliskV6.Bridges.Games.CHSH.tsirelson_bell, ObeliskV6.Bridges.Games.CHSH.optimum_anticommute, Obe`

### BP-games-33 · A game with no classical strategy, in the real slice

The real words $XXX$, $XZZ$, $ZXZ$, $ZZX$ commute and $XZZ \cdot ZXZ \cdot ZZX = -XXX$; on their real joint fixed direction three players win Mermin's game with certainty, while no classical strategy wins more than three of four questions. A certain-win advantage needs three cells, not the third generator. The subgroup $\langle XXX, XZZ, ZXZ\rangle$ is a real Lagrangian of three cells, entangled across all three.

[Original theorem · line 304](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L304) · `ObeliskV6.Bridges.Games.GHZ.words_commute, ObeliskV6.Bridges.Games.GHZ.product_rule, ObeliskV6.Bridges.Games.GHZ.fixed_direction, ObeliskV6.Bridges.Games.GHZ.no_classical, ObeliskV6.Bridges.Games.GHZ.classical_three_of_four, ObeliskV6.Bridges.Games.GHZ.quantum_certain,`

### BP-games-34 · The magic square, and its corner

The square $XI\ IX\ XX / IZ\ ZI\ ZZ / XZ\ ZX\ J{\otimes}J$ commutes along rows and columns, with rows multiplying to $+I, +I, -I$ and columns to $+I$: it lives in the real slice. Classically at most $8$ of $9$ questions are won; on two real Bell states every question is. With $XZ$ and $ZX$ in the third row only $J \otimes J$ among the two-cell words closes it, and $J \otimes J$ is no multiple of a product of real symmetric one-cell readings. So in this square each party reads, on its own two rebits, the one two-rebit observable that real local tomography of those two rebits misses.

[Original theorem · line 312](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L312) · `ObeliskV6.Bridges.Games.MagicSquare.rows_commute, ObeliskV6.Bridges.Games.MagicSquare.cols_commute, ObeliskV6.Bridges.Games.MagicSquare.row_products, ObeliskV6.Bridges.Games.MagicSquare.col_products, ObeliskV6.Bridges.Games.MagicSquare.classical_eight_of_nine, ObeliskV6`

### BP-games-35 · A shared port makes the parity relation, and three cells realise it

For $n$ agents the law $P_\rho(s) = 2^{-n}(1 + \rho \prod s_i)$ has every proper marginal uniform: changing one answer flips the parity, so summing out any one agent removes $\rho$. A shared port generates it: $n-1$ agents get fair bits, the last gets the port's answer $e \oplus \mathrm{par}(u)$ with $e$ of mean $\rho$; each agent answers with what it is given and none reads another's state. Reading $X$ on each cell of the real direction of Mermin's game gives $P_1$, and mixing it with $Z_1\psi$ gives $P_\rho$: the port is the joint reading $XXX$ of the real Lagrangian $\langle XXX, XZZ, ZXZ\rangle$.

[Original theorem · line 322](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L322) · `ObeliskV6.Bridges.Games.SharedParity.par_flip, ObeliskV6.Bridges.Games.SharedParity.law_pair, ObeliskV6.Bridges.Games.SharedParity.law_nonneg, ObeliskV6.Bridges.Games.SharedParity.par_append, ObeliskV6.Bridges.Games.SharedParity.deliver_iff, ObeliskV6.Bridges.Games.Shar`

### BP-games-36 · Lower order sees only the uniform law; the gap is one bit

If a positive model $Q$ has $\log Q = \sum_k g_k$ with $g_k$ blind to answer $k$ (every interaction among fewer than all agents), then for every law whose one-answer flips pair to the uniform weight, $D(P\|Q) = D(P\|U) + D(U\|Q)$: the best model of lower order is the uniform law. For the parity law $H(P_\rho) = (n-1)\log 2 + h((1+\rho)/2)$ and the gap is $\log 2 - h((1+\rho)/2)$, exactly one bit at $|\rho| = 1$ (Mathlib).

[Original theorem · line 330](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L330) · `ObeliskV6.Analysis.Games.ParityFit.mean_of_pair, ObeliskV6.Analysis.Games.ParityFit.chi_flip, ObeliskV6.Analysis.Games.ParityFit.parity_pair, ObeliskV6.Analysis.Games.ParityFit.cross_eq, ObeliskV6.Analysis.Games.ParityFit.pythagoras, ObeliskV6.Analysis.Games.ParityFit.b`

### BP-games-37 · A quadratic boundary leaves a pairwise Ising law, and every pairing arises

Answers $\sigma \in \{\pm1\}^n$ coupled to a real boundary field $b$ with weight $\exp(-\tfrac12 b^{\mathsf T} C^{-1} b + b^{\mathsf T} W\sigma + h^{\mathsf T}\sigma)$: integrating $b$ out (translation by $CW\sigma$) leaves $\exp(\tfrac12 \sigma^{\mathsf T} J \sigma + h^{\mathsf T}\sigma)$ with $J = W^{\mathsf T} C W$, times a factor independent of $\sigma$. A diagonal matrix contributes only its trace on $\pm1$ answers, and $J + \lambda I$ is positive definite for $\lambda = 1 + \sum_{ij}|J_{ij}|$, so every pairwise Ising law is the marginal of a positive quadratic boundary. The parity relation is not of this kind (Mathlib).

[Original theorem · line 338](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L338) · `ObeliskV6.Analysis.Games.IsingBoundary.complete_square, ObeliskV6.Analysis.Games.IsingBoundary.integrate_out, ObeliskV6.Analysis.Games.IsingBoundary.diag_invisible, ObeliskV6.Analysis.Games.IsingBoundary.quad_bound, ObeliskV6.Analysis.Games.IsingBoundary.shift_posDef, O`

### BP-games-38 · Gluing along two ports creates one bit; duality exchanges series and parallel

Gluing two connected structures at $m$ ports adds $m-1$ cycles. A two-port structure has relative polarity of mean $c$: in series two such multiply, $c_Xc_Y$; in parallel they must agree, with probability $(1+c_Xc_Y)/2$, and then have mean $c_X \oplus c_Y = (c_X+c_Y)/(1+c_Xc_Y)$. $D(c) = (1-c)/(1+c)$ is an involution exchanging the two laws. The new cycle's holonomy law, derived from the gluing law, has $Q(0) = (1+c)/2$; its Fourier dual on $\mathbb Z/2$ gives $P(L^\perp) = 1/(1+c)$; for $0 \le c \le 1$ these are the largest weights and $Q(0) P(L^\perp) = 1/2$: $H_\infty(Q) + H_\infty(P) = \log 2$. Over $\mathbb R$, the two increments are equal, and $D(c) = c$, exactly at $c = \sqrt2 - 1$, where each is half a bit.

[Original theorem · line 346](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L346) · `ObeliskV6.Bridges.Games.TwoPortGluing.glue_rank, ObeliskV6.Bridges.Games.TwoPortGluing.law_mean, ObeliskV6.Bridges.Games.TwoPortGluing.series, ObeliskV6.Bridges.Games.TwoPortGluing.agree_prob, ObeliskV6.Bridges.Games.TwoPortGluing.ne_of_pos, ObeliskV6.Bridges.Games.TwoP`

### BP-games-39 · Communication bounds the dependence agents can create (Mathlib)

One message $m = f(a)$ from Alice raises the shared information of the two agents' views by exactly $H(M \mid B)$, at most $\log|M|$; the same holds for Bob's replies. So after $c$ one-bit messages, each computed from the sender's current view, the shared information has grown by at most $c\log 2$; the bound is attained by sending a fair bit.

[Original theorem · line 354](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L354) · `ObeliskV6.Analysis.Games.Communication.sum_send, ObeliskV6.Analysis.Games.Communication.rowTot_send, ObeliskV6.Analysis.Games.Communication.colTot_send, ObeliskV6.Analysis.Games.Communication.grand_send, ObeliskV6.Analysis.Games.Communication.sum_Q, ObeliskV6.Analysis.G`

### BP-games-40 · The common information of the noisy parity family (Mathlib)

Let $f(a) = \log 2 - h((1+a)/2)$ and $g_n(z) = n f(|z|^{1/n})$. Wyner's common information of $P_\lambda$ (the least $I(S;W)$ over finite shared sources $W$ given which the $n$ answers are independent) is $C_n(\lambda) = \hat G_n(\lambda) - f(\lambda)$, with $\hat G_n$ the lower convex envelope of $g_n$ on $[-1,1]$, for every $n$ and every $\lambda$. The converse is Jensen for the convex $v \mapsto f(e^v)$: for a fixed product of conditional means, equal magnitudes carry the least information. The optimum is attained by uniformly random sign patterns $R$ with $\prod R_i = \operatorname{sign} z$ and answers of means $|z|^{1/n} R_i$, mixed over points $z$; this reproduces $P_\lambda$ exactly, every proper marginal included. $C_n(\pm1) = (n-1)\log 2$. Affine minorants and chords of $g_n$ give matching lower and upper bounds; with the tangent point $a_n$ ($a f'(a) = n f(a)$) and $z_n = a_n^n$, $C_n(\lambda) = \kappa_n|\lambda| - f(\lambda)$ for $|\lambda| \le z_n$ and $C_n(\lambda) = g_n(\lambda) - f(\lambda)$ above. An exact rational certificate gives $\kappa_n$ to relative precision $10^{-10}$ for $n \le 6$.

[Original theorem · line 362](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L362) · `ObeliskV6.Analysis.Games.ParityWyner.binEnt_eq, ObeliskV6.Analysis.Games.ParityWyner.fN_neg, ObeliskV6.Analysis.Games.ParityWyner.fN_abs, ObeliskV6.Analysis.Games.ParityWyner.fN_nonneg, ObeliskV6.Analysis.Games.ParityWyner.fN_zero, ObeliskV6.Analysis.Games.ParityWyner.f`

### BP-games-41 · The records of permitted readings are blind to the protected state; the choice of port is not (Mathlib)

For ports $N$ (involutions) with projectors $P_N = (1+N)/2$: if $NM + MN = 2c$ then $P_N P_M P_N = \tfrac{1+c}{2} P_N$. So for a run of readings whose consecutive ports have scalar anticommutators $c_t$, $K^\dagger K = \prod_t \tfrac{1+c_t}{2}\, P_{N_1}$: the probability of every record depends on the preparation only through the first reading, and preparations in a known port sector give every record the same law. Admitting a decoder $D = I\otimes Z$ beside $U = Z \otimes I$ makes the positivity section $tI + xU + yD \succeq 0 \iff t \ge |x| + |y|$, not round. If a private state chooses the port and the response depends on it only through that choice, $I(M; J, B) = I(M; J)$. A $\pm1$ reading of mean $\kappa(e)$ has Fisher information $\kappa'^2/(1-\kappa^2)$.

[Original theorem · line 370](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L370) · `ObeliskV6.Analysis.Games.PortRecords.proj_idem, ObeliskV6.Analysis.Games.PortRecords.compress, ObeliskV6.Analysis.Games.PortRecords.kdk_eq_pal, ObeliskV6.Analysis.Games.PortRecords.pal_eq, ObeliskV6.Analysis.Games.PortRecords.blind, ObeliskV6.Analysis.Games.PortRecords.`

### BP-games-42 · The explicit form of the noisy parity common information, for every $n$ (Mathlib)

With $A = \operatorname{artanh} = f'$, $H(a) = a A(a) - n f(a)$ and $Q = H' = a/(1-a^2) - (n-1)A(a)$, $Q' = (n a^2 - (n-2))/(1-a^2)^2$ changes sign once, so the slope $r(a) = A(a)/a^{n-1}$ of $g_n$ falls and then rises. For every $b \in (0,1)$ with $H(b) \ge 0$ the tangent line of $g_n$ at $b^n$ lies below $g_n$ on $[0,1]$. For every $n \ge 3$ there is a tangent point $a_n > \sqrt{(n-2)/n}$ with $a_n f'(a_n) = n f(a_n)$, and with $z_n = a_n^n$, $\kappa_n = r(a_n) = n f(a_n)/a_n^n$: $C_n(\lambda) = \kappa_n|\lambda| - f(\lambda)$ for $|\lambda| \le z_n$ and $C_n(\lambda) = g_n(\lambda) - f(\lambda)$ for $z_n \le |\lambda| < 1$; for $n \le 2$ the curved form holds throughout. $f(\sqrt{(n-2)/n}) \le \kappa_n/n \le \log 2$, so $\kappa_n/n \to \log 2$: one bit per agent at $|\lambda| = 1$, $|\lambda|$ bits per agent in the linear regime.

[Original theorem · line 378](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L378) · `ObeliskV6.Analysis.Games.ParityWyner.hasDerivAt_fN, ObeliskV6.Analysis.Games.ParityWyner.hasDerivAt_A, ObeliskV6.Analysis.Games.ParityWyner.A_nonneg, ObeliskV6.Analysis.Games.ParityWyner.A_zero, ObeliskV6.Analysis.Games.ParityWyner.continuousOn_A, ObeliskV6.Analysis.Gam`

### BP-games-43 · The signed cycle as a game

The referee asks one edge of a signed cycle of $n$ ports; the answers win when their product is the edge's sign. The signed cycle sum is $2\cdot\mathrm{wins} - n$, so the value is $\tfrac12 + S/(2n)$. In the negative sign class every classical strategy loses an edge and some lose exactly one: classical value $(n-1)/n$, the frustration of the signed cycle. The triangle's bound $3/2$ is the value $3/4$; the square's $2\sqrt2$ is CHSH's $(2+\sqrt2)/4$, and CHSH is the negative square. The cycle, Mermin's game and the magic square share one obstruction: every variable in two constraints, required signs multiplying to $-1$.

[Original theorem · line 386](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L386) · `ObeliskV6.Bridges.Games.CycleGame.sgnAt_pm, ObeliskV6.Bridges.Games.CycleGame.term_pm, ObeliskV6.Bridges.Games.CycleGame.sum_pm, ObeliskV6.Bridges.Games.CycleGame.cycleSum_wins, ObeliskV6.Bridges.Games.CycleGame.classical_value, ObeliskV6.Bridges.Games.CycleGame.value_o`

### BP-games-44 · Rigidity: every optimal strategy is the derivation's (Mathlib)

For real symmetric involutions $U_1,\dots,U_4$ and any state, $L_1^2 + L_2^2 = 8 - \sqrt2\,S_A$ gives the signed square's bound $2\sqrt2$. On a faithful state $\operatorname{tr}(\rho L^2) = 0$ forces $L = 0$, so attaining the bound forces $\sqrt2 U_2 = U_1 + U_3$, $\sqrt2 U_4 = U_3 - U_1$ and $U_1U_3 + U_3U_1 = 0$: the optimal strategy is unique up to the choice of an anticommuting pair. On the maximally entangled real state the two-cell correlation is the sequential one on the faithful state $I/|\iota|$, so every real strategy reaching Tsirelson's bound has anticommuting settings. The triangle likewise forces the untested pair to $120^\circ$.

[Original theorem · line 394](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L394) · `ObeliskV6.Analysis.Games.Rigidity.trace_sq_nonneg, ObeliskV6.Analysis.Games.Rigidity.zero_of_trace, ObeliskV6.Analysis.Games.Rigidity.sqrt2_sq, ObeliskV6.Analysis.Games.Rigidity.square_sos, ObeliskV6.Analysis.Games.Rigidity.symm_L1, ObeliskV6.Analysis.Games.Rigidity.sym`

### BP-games-45 · The magic square is the gapped boundaries of two cells

With the topological spin $(-1)^{q}$ of $D(\mathbb Z/2)\boxtimes D(\mathbb Z/2)$ ($q$ the number of cells carrying $XZ$), the six bosonic Lagrangian subgroups of two cells, the gapped boundaries, are exactly the three rows and three columns of the magic square. Each of the nine bosons is condensed on exactly two of them and no fermion on any; on each boundary the three bosons multiply to $\pm I$, five to $+I$ and the row through $J\otimes J$ to $-I$. The six signs multiply to $-1$: the classical defect of the square ($8/9$) is the product of the signs carried by the gapped boundaries.

[Original theorem · line 404](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L404) · `ObeliskV6.Bridges.Games.LagrangianSquare.bosonic_are_lines, ObeliskV6.Bridges.Games.LagrangianSquare.bosons_twice, ObeliskV6.Bridges.Games.LagrangianSquare.boundary_signs, ObeliskV6.Bridges.Games.LagrangianSquare.sign_product, ObeliskV6.Bridges.Games.LagrangianSquare.ne`

### BP-games-46 · Which gapped boundaries of three cells defeat every classical strategy

Of the 30 gapped boundaries (bosonic Lagrangian subgroups) of $D(\mathbb Z/2)^{\boxtimes 3}$, each gives a game: the referee asks one of its seven words and the players' letters must multiply to the word's value on the boundary's stabilizer state, which wins every question. A perfect classical strategy exists exactly when the boundary condenses a boson on a single cell (20 boundaries); on the 10 entangled across all three cells every classical strategy loses exactly one question (value $6/7$). Mermin's game lives on one of these.

[Original theorem · line 412](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L412) · `ObeliskV6.Bridges.Games.ThreeCellBoundaries.valid, ObeliskV6.Bridges.Games.ThreeCellBoundaries.quantum_certain, ObeliskV6.Bridges.Games.ThreeCellBoundaries.defect_iff_entangled, ObeliskV6.Bridges.Games.ThreeCellBoundaries.counts, ObeliskV6.Bridges.Games.ThreeCellBoundar`

### BP-games-47 · The magic square's defect is a cohomology class, counted by discrete torsion

The two-cell words multiply by the 2-cocycle $\beta(v,w) = b_1(v)a_1(w) + b_2(v)a_2(w)$ on $(\mathbb Z/2)^4$, whose antisymmetrisation is the symplectic form and whose diagonal is the topological spin; $[\beta] \ne 0$. It splits exactly on the bosonic Lagrangian subgroups, the gapped boundaries. A boundary $\langle v, w\rangle$ carries $(-1)^{\beta(v,w)}$; every boson lies on two boundaries, so the six form a 2-cycle mod 2 and their sign product, the classical defect, is the pairing $\langle[\beta], z\rangle = -1$, unchanged by every re-signing of the words. The six boundaries realise Ostrik's six pairs $(H, \psi)$ of $D(\mathbb Z/2\times\mathbb Z/2)$, and a boundary carries $-I$ exactly when $\psi$ is the nontrivial class of $H^2(\mathbb Z/2\times\mathbb Z/2, U(1))$: the defect counts the boundaries with discrete torsion, and exactly one has it.

[Original theorem · line 420](file:///Users/will/Developer/obelisk-v7/blueprint/src/games.tex#L420) · `ObeliskV6.Bridges.Games.SquareCocycle.beta_cocycle, ObeliskV6.Bridges.Games.SquareCocycle.beta_antisym, ObeliskV6.Bridges.Games.SquareCocycle.beta_diag, ObeliskV6.Bridges.Games.SquareCocycle.beta_nontrivial, ObeliskV6.Bridges.Games.SquareCocycle.split_on_bosonic, Obelis`

## Emergence · 72

### BP-emergence-1 · The fourth distinction is forced

With is $= [0:1]$, is not $= [1:0]$, both $= [1:1]$ and neither $= [c:1]$: a projective map fixing is and is not and exchanging both with neither forces $c^2 = 1$, so $c = -1$. The four points have cross-ratio $-1$: a harmonic quadruple. The two swaps are then forced up to scale: $Z = \mathrm{diag}(1,-1)$, $x \mapsto -x$, and $X = \begin{pmatrix}0&1\\1&0\end{pmatrix}$, $x \mapsto 1/x$.

[Original theorem · line 11](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L11) · `ObeliskV6.Forms.HarmonicQuadruple.neither_forced, ObeliskV6.Forms.HarmonicQuadruple.cross_ratio, ObeliskV6.Forms.HarmonicQuadruple.first_swap_forced, ObeliskV6.Forms.HarmonicQuadruple.second_swap_forced`

### BP-emergence-2 · The same, in the invariants

The same four directions as ports of the exterior field: they are a harmonic quadruple, and neither is the only direction completing is, is not, both to one. Over $\mathbb{R}$ (Mathlib): on the pairing space of a line with two fusion channels, the channel sign of one pairing exchanges the other pairing's channels exactly when $d^2 = 2$.

[Original theorem · line 23](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L23) · `Obelisk.Distinctions.four_harmonic, Obelisk.Distinctions.harmonic_iff, Obelisk.Distinctions.exch_anticommute, Obelisk.Substrate.Harmonic.harmonic_forced, Obelisk.Substrate.Harmonic.ising_selects_harmonic`

### BP-emergence-3 · Commute as maps of the line, anticommute as matrices

$XZ$ and $ZX$ act alike on every point of the line, while $XZ = -ZX$ and $(XZ)^2 = -1$. The eight signed words $\pm X^i Z^j$ form the dihedral group of order 8.

[Original theorem · line 33](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L33) · `ObeliskV6.Forms.HarmonicQuadruple.swaps_commute_projectively, ObeliskV6.Forms.HarmonicQuadruple.lifts_anticommute, ObeliskV6.Forms.HarmonicQuadruple.XZ_sq, ObeliskV6.Forms.HarmonicQuadruple.word_group, ObeliskV6.Forms.HarmonicQuadruple.word_dihedral`

### BP-emergence-4 · The sign is a cocycle class, and $\pi$ is its cup product

The lift $W(a) = X^{a_2} Z^{a_1}$ of $\mathbb{Z}/2 \times \mathbb{Z}/2$ has $W(a)W(b) = (-1)^{\omega(a,b)} W(a+b)$ with $\omega(a,b) = a_1 b_2$, a 2-cocycle whose class over $\mathbb{Q}/\mathbb{Z}$ is not zero. The repository's 4-cocycle is $\pi = \omega \smile \sigma$, with $\sigma(c,d) = c_2 d_2$ the sign of the complex structure $XZ$. The Klein group of the two-category datum ($\pm 1, \pm Z$) is not the projective Klein group of the swaps.

[Original theorem · line 41](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L41) · `ObeliskV6.Bridges.SignedWords.lift_mul, ObeliskV6.Bridges.SignedWords.omega_cocycle, ObeliskV6.Bridges.SignedWords.omega_not_coboundary_Q, ObeliskV6.Bridges.SignedWords.pi_eq_cup, ObeliskV6.Bridges.SignedWords.datum_klein_not_projective`

### BP-emergence-5 · The ladder above the sign

A nonzero degree-5 class on $\mathbb{Z}/2$. On the junction labels of two gapped boundaries the bulk form is twice the commutator sign of $\omega$. For three traceless elements the triple product $\operatorname{tr}(A[B,C])$ is a determinant: zero on a star of shared ports, nonzero on a triangle.

[Original theorem · line 49](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L49) · `ObeliskV6.Cocycles.Ladder.pi5_not_coboundary_Q, ObeliskV6.Bridges.Ladder.junction_is_pauli, ObeliskV6.Bridges.Ladder.jacobi, ObeliskV6.Bridges.Ladder.triple_is_det, ObeliskV6.Bridges.Ladder.star_triple_zero, ObeliskV6.Bridges.Ladder.triangle`

### BP-emergence-6 · The invariant form is round

A symmetric form fixed by both swaps is a multiple of the identity. $(aX + bZ)^2 = (a^2+b^2)\cdot 1$. In the associative algebra with $XZ + ZX = 2c$, $(aX+bZ)^2 = (a^2 + 2cab + b^2)\cdot 1$, unchanged by the quarter turn exactly when $c = 0$.

[Original theorem · line 59](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L59) · `ObeliskV6.Forms.HarmonicQuadruple.invariant_form_iff, ObeliskV6.Forms.HarmonicQuadruple.square_round, ObeliskV6.Forms.HarmonicQuadruple.mulC_assoc, ObeliskV6.Forms.HarmonicQuadruple.square_c, ObeliskV6.Forms.HarmonicQuadruple.round_iff`

### BP-emergence-7 · The matched control: the commuting law

With $XZ = ZX$ the normalised probes are $\pm X, \pm Z$, the responses fill a square and the boundary is a square pyramid; the point $(3/5, 4/5, t = 1)$ is on the boundary of the anticommuting law and strictly inside the pyramid.

[Original theorem · line 67](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L67) · `ObeliskV6.Forms.HarmonicQuadruple.comm_probes, ObeliskV6.Forms.HarmonicQuadruple.comm_square_realised, ObeliskV6.Forms.HarmonicQuadruple.corner_not_state, ObeliskV6.Forms.HarmonicQuadruple.cone_not_pyramid`

### BP-emergence-8 · The channel signs obey the law

Mathlib. For a line with two fusion channels and quantum dimension $d$, the two channel signs obey $XZ + ZX = 2c$ with $c = 2/d^2 - 1$; $c = 0$ exactly when $d^2 = 2$.

[Original theorem · line 75](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L75) · `Obelisk.Substrate.cliffRep_mul, Obelisk.Substrate.twoChanC_zero_iff`

### BP-emergence-9 · The square law and the Killing form

$A^2 = (a^2 + bc)\cdot I$; with $a = x$, $b = z - t$, $c = z + t$ this is $(x^2 + z^2 - t^2)\cdot I$. The Killing form is $4\operatorname{tr}(AB)$, of signature $(2,1)$: it comes from the commutator alone. A fixed direction is an eigenvector. A square-zero $A$ has invertible flow $I + sA$.

[Original theorem · line 92](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L92) · `ObeliskV6.Forms.Traceless.mul_self, ObeliskV6.Forms.Traceless.killing_eq, ObeliskV6.Forms.Traceless.flow_invertible, ObeliskV6.Forms.Traceless.fixed_iff_eigen`

### BP-emergence-10 · One object stated twice

For a symmetric form $Q = tI + xX + zZ$, $JQ$ with $J = XZ$ is traceless, and every traceless matrix is one. The fixed-direction quadratic of $JQ$ is the value of $Q$: ports are roots. $\mathrm{sq}(JQ) = -\det Q$.

[Original theorem · line 100](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L100) · `ObeliskV6.Forms.Traceless.ofForm_matrix, ObeliskV6.Forms.Traceless.toForm_ofForm, ObeliskV6.Forms.Traceless.ofForm_toForm, ObeliskV6.Forms.Traceless.fixPoly_ofForm, ObeliskV6.Forms.Traceless.sq_ofForm`

### BP-emergence-11 · The four parts

Exterior ($\mathrm{sq} > 0$, $\det Q < 0$) with $\mathrm{sq}$ the square of a rational: two fixed directions (over $\mathbb{R}$ every exterior element has two); over $\mathbb{Q}$ an exterior element can have none: the cell $(r, h) = (1, \tfrac12)$ read with $(1, 0)$ has the port equation $u^2 + 4uw + w^2 = 0$, with no nonzero rational root. The boundary count is \texttt{rank\_one\_one\_root}. Boundary ($A \ne 0$, $A^2 = 0$, $\det Q = 0$): one, image equal to kernel. Interior ($\mathrm{sq} < 0$, definite $Q$): none. $A = 0$: every direction.

[Original theorem · line 108](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L108) · `ObeliskV6.Forms.BinaryForm.psd_iff, ObeliskV6.Forms.BinaryForm.posDef_iff, ObeliskV6.Forms.BinaryForm.indefinite_iff, ObeliskV6.Forms.BinaryForm.zero_iff, ObeliskV6.Forms.Traceless.exterior_two_ports, ObeliskV6.Forms.Traceless.boundary_square, ObeliskV6.Forms.Traceless.`

### BP-emergence-12 · Roots and factors

Boundary forms are exactly $\lambda \ell^2$. Exterior forms factor into two non-proportional linear forms; three distinct roots force the zero form. Two forms share a root exactly when they share a linear factor.

[Original theorem · line 116](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L116) · `ObeliskV6.Forms.BinaryForm.rank_one_is_square, ObeliskV6.Forms.BinaryForm.square_is_rank_one, ObeliskV6.Forms.BinaryForm.rank_one_one_root, ObeliskV6.Forms.BinaryForm.indefinite_two_roots, ObeliskV6.Forms.BinaryForm.three_roots_zero, ObeliskV6.Forms.BinaryForm.factor_of`

### BP-emergence-13 · The exterior field by ports, in the invariants

An excitation is two ports; its form is $[p\,w][q\,w]$ and $4ac - h^2 = -[p\,q]^2$, so an excitation is never in the interior field and is on the boundary exactly when its two ports coincide.

[Original theorem · line 124](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L124) · `Obelisk.ExteriorField.wired_iff, Obelisk.ExteriorField.norm_eq, Obelisk.ExteriorField.norm_eq_zero_iff, Obelisk.ExteriorField.interior_has_no_port`

### BP-emergence-14 · Harmonic's objects are the core ones

Mathlib. The real derivation of \texttt{Analysis.Substrate.Harmonic} reads the core objects over $\mathbb{R}$: $Z$, $X$, the port form and the determinant agree, and $d^2 = 2$ is $1/d^2 = 1/2$, the binary angle.

[Original theorem · line 131](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L131) · `ObeliskV6.Analysis.Substrate.HarmonicAgree.Z_agree, ObeliskV6.Analysis.Substrate.HarmonicAgree.X_agree, ObeliskV6.Analysis.Substrate.HarmonicAgree.portForm_agree, ObeliskV6.Analysis.Substrate.HarmonicAgree.det_agree, ObeliskV6.Analysis.Substrate.HarmonicAgree.fixPoly_ag`

### BP-emergence-15 · Two tangent contacts

Each root of an exterior form gives a rank-one form at the same trace with its double root there, tangent to the form ($\operatorname{tr}((Q - C)C) = 0$). Two distinct contacts satisfy $r^2(p_1 + p_2) = 2t^2 v$ and $r^2|p_1 - p_2|^2 = 4t^2(r^2 - t^2)$: they coalesce on the boundary.

[Original theorem · line 141](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L141) · `ObeliskV6.Forms.BinaryForm.contact_rank_one, ObeliskV6.Forms.BinaryForm.root_contact, ObeliskV6.Forms.BinaryForm.tangency, ObeliskV6.Forms.BinaryForm.tangency_trace, ObeliskV6.Forms.BinaryForm.contact_eq_iff, ObeliskV6.Forms.BinaryForm.contacts_sum, ObeliskV6.Forms.Bina`

### BP-emergence-16 · Shared ports are commutators of square zero

Two exterior elements share exactly one port if and only if their commutator is nonzero with square zero, and then the shared port is the kernel of the commutator. Every nonzero square-zero element is the commutator of two exterior elements of square $I$ sharing exactly one port. So the boundary has two equal descriptions.

[Original theorem · line 149](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L149) · `ObeliskV6.Forms.SharedPort.shares_one_iff, ObeliskV6.Forms.SharedPort.shared_port_is_kernel, ObeliskV6.Forms.SharedPort.boundary_is_commutator, ObeliskV6.Forms.SharedPort.boundary_iff_commutator`

### BP-emergence-17 · Up to scale, an exterior element is a pair of directions

The element with ports $[P], [Q]$ has exactly those ports and square $[P,Q]^2/4$; every exterior element with a rational port is of this form; two are proportional exactly when their unordered pairs agree; sharing a port is sharing a member. The known shape, not proved: the unordered pairs of points of a circle form a M\"obius band whose edge is the boundary.

[Original theorem · line 162](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L162) · `ObeliskV6.Forms.PortCrossRatio.ports_portElt, ObeliskV6.Forms.PortCrossRatio.sq_portElt, ObeliskV6.Forms.PortCrossRatio.exterior_is_portElt, ObeliskV6.Forms.PortCrossRatio.portElt_proportional_iff, ObeliskV6.Forms.PortCrossRatio.share_iff_member, Obelisk.Games.Agent.two`

### BP-emergence-18 · The four distinctions are the ports of the two dualities

$Z$ and $X$ are exterior; the ports of $Z$ are is and is not, of $X$ both and neither, with cross-ratio $-1$. They share no port and $[X,Z] = 2XZ$ is an interior element.

[Original theorem · line 170](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L170) · `ObeliskV6.Forms.PortCrossRatio.ports_Z, ObeliskV6.Forms.PortCrossRatio.ports_X, ObeliskV6.Forms.PortCrossRatio.distinctions_cross_ratio, ObeliskV6.Forms.PortCrossRatio.XZ_share_none, ObeliskV6.Forms.PortCrossRatio.comm_XZ`

### BP-emergence-19 · The cross-ratio of four ports, from the matrices

$\operatorname{tr}(AB)^2/(\operatorname{tr}(A^2)\operatorname{tr}(B^2)) = ((1+\chi)/(1-\chi))^2$ for the cross-ratio $\chi$ of the four ports; conjugation keeps $\chi$; $[A,B]^2 = (\operatorname{tr}(AB)^2 - \operatorname{tr}(A^2)\operatorname{tr}(B^2))\cdot I$, so the matrix expression is $1$ exactly when a port is shared.

[Original theorem · line 178](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L178) · `ObeliskV6.Forms.PortCrossRatio.crossInv_eq, ObeliskV6.Forms.PortCrossRatio.crossRatio_map, ObeliskV6.Forms.PortCrossRatio.sq_comm, ObeliskV6.Forms.PortCrossRatio.crossInv_one_iff, ObeliskV6.Bridges.Games.CrossRatio.payoff_invariant`

### BP-emergence-20 · Shared, linked, neither

An excitation is the element with its two ports, and the cross of two excitations is $-2$ times their commutator. The square of the commutator is the resultant: the commutator is on the boundary when a port is shared, interior when the two are linked, exterior otherwise. With no shared port, linked is a negative cross-ratio, and on the affine line that is the two pairs interleaving. The two pairs of distinctions are linked.

[Original theorem · line 186](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L186) · `Obelisk.SharedPorts.cross_boundary_iff, Obelisk.SharedPorts.cross_interior_iff, Obelisk.SharedPorts.cross_exterior_iff, Obelisk.SharedPorts.distinctions_linked, ObeliskV6.Bridges.ExcitationJoin.form_agree, ObeliskV6.Bridges.ExcitationJoin.cross_agree, ObeliskV6.Bridges.`

### BP-emergence-21 · Games on ports

A reading that adds payoffs. Two agents are shared, linked or unlinked, and a game read from the contact is common-interest. For three agents the triple product is zero on a star and nonzero on a triangle; a shared port is worth one bit to a Kelly bettor at the even mix, and the triangle flow keeps relative entropy.

[Original theorem · line 194](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L194) · `Obelisk.Games.contact_linked_iff, Obelisk.Games.pair_contact_ess_iff, Obelisk.Games.triple_star, Obelisk.Games.triple_triangle, ObeliskV6.Analysis.Games.shared_port_worth, ObeliskV6.Analysis.Games.triangle_relEnt_const`

### BP-emergence-22 · The invariants are the signatures of one remainder

The stated normalisation: a point is read with $(x,z)$, $r^2 = x^2 + z^2$, and its remainder $D = \rho - h\omega$ has $4\det D = (1-h)^2 - x^2 - z^2$. The point $A$ is the zero remainder, $\Gamma_0$ the rank-one one, the interior field the positive definite one, the exterior sites those with $\det D \le 0$, the closed region $C$ the positive semidefinite one, and a cell is an exterior site whose $\rho$ is a state. Under this chart ($h$ enters linearly as the weight of $\omega$, and $r$ is the length of $(x, z)$), the boundary $r = 1 - h$ is the rank-one locus of the remainder, and each invariant is equivalent, under the chart, to a signature condition on one form; the locked predicates remain definitions.

[Original theorem · line 204](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L204) · `ObeliskV6.Forms.BinaryForm.four_det_remainder, ObeliskV6.Bridges.FormBoundary.pointA_iff, ObeliskV6.Bridges.FormBoundary.interior_iff, ObeliskV6.Bridges.FormBoundary.interface_iff, ObeliskV6.Bridges.FormBoundary.exterior_iff, ObeliskV6.Bridges.FormBoundary.inCone_iff, O`

### BP-emergence-23 · Setpoints and contacts

The vertical setpoint is the comparison at $h_{\max} = 1 - r$, the largest removable share of $\omega$. The radial setpoint is the boundary at the cell's level and meridian. The two contacts lie on $\Gamma_0$ at the cell's height, straddle the radial setpoint and never lie in the cell's meridian; the four points coincide exactly on $\Gamma_0$. A cell's setpoints are not its contacts (witness $(x,z) = (1,0)$, $h = 1/5$).

[Original theorem · line 212](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L212) · `ObeliskV6.Forms.BinaryForm.remainder_psd_iff, ObeliskV6.Forms.BinaryForm.remainder_at_max, ObeliskV6.Forms.BinaryForm.decomposition, ObeliskV6.Bridges.FormBoundary.vertical_is_hmax, ObeliskV6.Bridges.FormBoundary.radial_is_level_boundary, ObeliskV6.Bridges.FormBoundary.`

### BP-emergence-24 · Two derivations, one boundary

Rescaling about $A$ scales the remainder, so its zero set is the ray $\varphi(d) = d$, the rescaling-invariant boundary of the scale-gauge derivation.

[Original theorem · line 220](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L220) · `ObeliskV6.Bridges.FormBoundary.det_contract, ObeliskV6.Bridges.FormBoundary.boundary_is_ray, Obelisk.ScaleGauge.contraction_invariant_is_cone`

### BP-emergence-25 · Entropies mark the boundary

Mathlib. Every spectral quantity of a two-state law is a function of its determinant; $\Gamma_0$ is where the state's entropy equals the reference's, for every strictly decreasing entropy of the magnitude. Under equal Fisher weights $\cos^2 = 1/2$, and the boundary's curvature is half the base's. The fold's cost is a function of $h_{\max}$ alone.

[Original theorem · line 228](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L228) · `ObeliskV6.Analysis.Information.FormEntropy.spectral_function_of_det, ObeliskV6.Analysis.Information.FormEntropy.point_on_boundary_iff_entropy, ObeliskV6.Analysis.Information.FormEntropy.entropies_mark_boundary, ObeliskV6.Analysis.Information.FormEntropy.fortyfive_iff_eq`

### BP-emergence-26 · The plane is the line of $\mathrm{Rep}(D_4)$

The signed words are the reflection group of the meridian acting by their matrices, and their trace and sign characters fuse as $\mathrm{Rep}(D_4)$: $m \otimes m = 1 + a + b + ab$.

[Original theorem · line 238](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L238) · `ObeliskV6.Bridges.SignedWords.toSym_mul, ObeliskV6.Bridges.SignedWords.act_matrix, ObeliskV6.Bridges.SignedWords.characters_fuse`

### BP-emergence-27 · The angle is the dimension

In the trace pairing a form has $\cos^2 = 1/2$ against the identity exactly on the boundary; in dimension $n$ a rank-one form has $\cos^2 = 1/n$, the number $1/d_m^2$ of $\mathrm{TY}(\mathbb{Z}/n)$. The two pairs of distinctions are unbiased bases.

[Original theorem · line 246](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L246) · `ObeliskV6.Bridges.SignedWords.boundary_angle_iff, ObeliskV6.Bridges.SignedWords.rank_one_angle, ObeliskV6.Bridges.SignedWords.distinctions_unbiased, ObeliskV6.Bridges.SignedWords.angle_matches_ty_number`

### BP-emergence-28 · The junction labels are the two dualities

Stated choice: the junction labels $0011$, $0202$ of two gapped boundaries of $(\mathbb{Z}/4)^4$ are realised by $X$ and $Z$. Their phase is the anticommutation; each boundary carries one duality, and the four distinctions are the junction's ports.

[Original theorem · line 254](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L254) · `ObeliskV6.Bridges.JunctionPair.junction_phase, ObeliskV6.Bridges.JunctionPair.junction_ports`

### BP-emergence-29 · Invertible above, a relation below

Stated choice: the angle label is kept where the radius is zero. The swap of the two magnitudes is an involution there; on the cylinder it is a relation $R$ with $R^3 = R$ and $R^2 \ne 1$ ($R^2$ identifies the angles on the face $t = 0$), and on a finite model the swap is not lumpable, so no table on the cylinder carries it.

[Original theorem · line 265](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L265) · `ObeliskV6.Bridges.SwapShadow.sigma_invol, ObeliskV6.Bridges.SwapShadow.R_two_iff, ObeliskV6.Bridges.SwapShadow.R_three, ObeliskV6.Bridges.SwapShadow.R_two_not_id, ObeliskV6.Bridges.SwapShadow.R_not_function, ObeliskV6.Bridges.SwapShadow.swap_not_lumpable, ObeliskV6.Brid`

### BP-emergence-30 · Changes of a three-dimensional space

For traceless $A$, $A^3 = sA + dI$ with $s = \operatorname{tr}(A^2)/2$, $d = \det A$; the discriminant $4s^3 - 27d^2$ is the squared product of root differences. The $n = 2$ elements embed with discriminant $4\,\mathrm{sq}^3$, an interior one gaining exactly one port. Every real change in odd dimension fixes a direction (Mathlib): no port-free interior. The repeated-eigenvalue boundary is strictly larger than the nilpotent elements, which split into $N^2 = 0$ and $N^3 = 0 \ne N^2$.

[Original theorem · line 275](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L275) · `ObeliskV6.Forms.TracelessThree.cayley_hamilton, ObeliskV6.Forms.TracelessThree.disc_roots, ObeliskV6.Forms.TracelessThree.embed_invariants, ObeliskV6.Forms.TracelessThree.embed_interior_one_port, ObeliskV6.Forms.TracelessThree.jordan_two_ports, ObeliskV6.Forms.Traceless`

### BP-emergence-31 · Shared ports at $n = 3$

Sharing one port makes the commutator singular, sharing two makes it square to zero; sharing one does not make it nilpotent, and a singular commutator can come from two elements with no shared port.

[Original theorem · line 283](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L283) · `ObeliskV6.Forms.TracelessThree.share_one_kills, ObeliskV6.Forms.TracelessThree.share_two_square_zero, ObeliskV6.Forms.TracelessThree.share_one_not_nilpotent, ObeliskV6.Forms.TracelessThree.diag_ports, ObeliskV6.Forms.TracelessThree.singular_without_share`

### BP-emergence-32 · The Pauli algebra and the Hermitian forms

Over the Gaussian rationals, with $Y = iXZ$: $X, Y, Z$ square to $I$, pairwise anticommute and $XYZ = iI$; the sixteen words are the Pauli group, with the four phases as its center and the Klein group as quotient. The Hermitian forms are exactly $tI + xX + yY + zZ$, with $\det = t^2 - x^2 - y^2 - z^2$. The slice $y = 0$ is the symmetric forms, and it is exactly what conjugation fixes.

[Original theorem · line 293](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L293) · `ObeliskV6.Forms.Gauss.GQ.instField, ObeliskV6.Forms.Hermitian.pauli_relations, ObeliskV6.Forms.Hermitian.pauliWord_mul, ObeliskV6.Forms.Hermitian.pauli_center, ObeliskV6.Forms.Hermitian.herm_iff, ObeliskV6.Forms.Hermitian.det_herm, ObeliskV6.Forms.Hermitian.herm_slice,`

### BP-emergence-33 · The parts in three and one

Positive semidefinite exactly for $t \ge 0$, $\det \ge 0$; $\det < 0$ takes both signs. Rank-one forms are $w w^\dagger$ up to scale, so the boundary rays are the directions of $\mathbb{C}^2$. $\cos^2 = 1/2$ against $I$ exactly on the boundary. An exterior form has a circle of isotropic directions ($Z$: $|w| = 1$), of which the real slice keeps two.

[Original theorem · line 301](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L301) · `ObeliskV6.Forms.Hermitian.psd_iff, ObeliskV6.Forms.Hermitian.indefinite_of_det_neg, ObeliskV6.Forms.Hermitian.outer_rank_one, ObeliskV6.Forms.Hermitian.rank_one_outer, ObeliskV6.Forms.Hermitian.boundary_angle_iff, ObeliskV6.Forms.Hermitian.Z_isotropic_circle, ObeliskV6.`

### BP-emergence-34 · Fixed directions over $\mathbb{C}$

A traceless complex change with $A^2 = sI$ has two fixed directions when $s \ne 0$, one when $s = 0 \ne A$, all when $A = 0$: over $\mathbb{C}$ there is no interior. In the real slice the exterior has two real ports, each fixed by conjugation, and the interior has two conjugate ports, exchanged by it; $J$ has the ports $[1:i]$, $[1:-i]$. The ports of $Z$, $X$, $Y$ are three mutually harmonic pairs: the six vertices of an octahedron.

[Original theorem · line 309](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L309) · `ObeliskV6.Forms.ComplexChange.eigen_vecs, ObeliskV6.Forms.ComplexChange.two_ports, ObeliskV6.Forms.ComplexChange.two_ports_distinct, ObeliskV6.Forms.ComplexChange.one_port, ObeliskV6.Forms.ComplexChange.conj_port, ObeliskV6.Forms.ComplexChange.real_exterior_ports_real,`

### BP-emergence-35 · The shared-port theorem over $\mathbb{C}$

Verbatim, with exterior read as $s \ne 0$: two elements share exactly one port if and only if their commutator is nonzero with square zero, and the shared port is its kernel.

[Original theorem · line 317](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L317) · `ObeliskV6.Forms.ComplexChange.shares_one_iff, ObeliskV6.Forms.ComplexChange.shared_port_kernel, ObeliskV6.Forms.ComplexChange.second_port`

### BP-emergence-36 · The invariants as a cone over a sphere

Stated choice: a point is read with $(x, y, z)$, $r^2 = x^2 + y^2 + z^2$. The remainder has $4\det = (1-h)^2 - r^2$, and the invariants are its signatures as before, now a cone over a sphere; cells are exterior sites whose state lies in the Bloch ball. Under the chart, the interior is the positive definite Hermitian remainders, $\Gamma_0$ the rank-one ones ($ww^\dagger$ up to a factor), the exterior sites those with $\det D \le 0$, strictly indefinite off $\Gamma_0$. The real slice is the earlier join; the two contacts become a circle.

[Original theorem · line 325](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L325) · `ObeliskV6.Bridges.HermitianBoundary.four_det, ObeliskV6.Bridges.HermitianBoundary.four_det_eq_detAt, ObeliskV6.Bridges.HermitianBoundary.interior_iff, ObeliskV6.Bridges.HermitianBoundary.boundary_iff, ObeliskV6.Bridges.HermitianBoundary.exterior_iff, ObeliskV6.Bridges.H`

### BP-emergence-37 · The Lorentz action on the Hermitian forms

$Q \mapsto g Q g^\dagger$ keeps Hermitian forms and multiplies $\det$ by $|\det g|^2$, so $\det g = 1$ keeps $\det$; $g$ and $-g$ act alike, and a $g$ with $\det g = 1$ fixing $I$, $Z$, $X$ is $\pm I$. Real $g$ keep the real slice: $SL(2, \mathbb{R})$ on the $2 + 1$ cone.

[Original theorem · line 335](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L335) · `ObeliskV6.Bridges.LorentzCone.lorentz_herm, ObeliskV6.Bridges.LorentzCone.lorentz_det, ObeliskV6.Bridges.LorentzCone.lorentz_det_one, ObeliskV6.Bridges.LorentzCone.lorentz_neg, ObeliskV6.Bridges.LorentzCone.lorentz_kernel, ObeliskV6.Bridges.LorentzCone.real_slice`

### BP-emergence-38 · The strata are the causal classes

The interior is the future timelike cone ($t > 0$, $\det > 0$, positive definite), the exterior is the spacelike region ($\det < 0$), the boundary is the future light cone and the point $A$ is the origin. A future null form is $c\,w w^\dagger$ for a positive scalar $c$ (required over $\mathbb{Q}(i)$, where e.g.\ $1/3$ is not a sum of two rational squares), and the spinor $w$ is unique up to scale and phase.

[Original theorem · line 343](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L343) · `ObeliskV6.Bridges.LorentzCone.future_causal_iff, ObeliskV6.Bridges.LorentzCone.timelike_iff_posDef, ObeliskV6.Bridges.LorentzCone.spacelike_iff, ObeliskV6.Bridges.LorentzCone.null_is_square, ObeliskV6.Bridges.LorentzCone.spinor_unique`

### BP-emergence-39 · The derivation's cone is the duality response's light cone

$S_i = e_{0i} + i e_{jk}$ span the self-dual 2-forms of $J_-$, with $S_i \wedge S_j = 2i\delta_{ij}$; $\sum z_i S_i \mapsto \sum z_i \sigma_i$ carries the wedge to $2i$ times the square of the traceless matrix, which conjugation by $\det g = 1$ keeps ($SO(3, \mathbb{C})$; equivariance cited from Penrose--Rindler). The Hodge star of $\mathrm{diag}(-1,1,1,1)$, and of $\mathrm{diag}(1,-1,-1,-1)$, is exactly $J_-$; the Euclidean star is $J_+$. So the Hodge star of the metric of $\det Q$ (and of its negative) is $J_-$; a diagonal metric whose star is $J_-$ is a multiple of $\mathrm{diag}(-1,1,1,1)$, and, assuming the classical fact that a Hodge star on 2-forms in four dimensions determines its conformal class (cited, Rubilar), the light cone of the response $J_-$ is $\det Q = 0$ under the stated identification $v \mapsto tI + xX + yY + zZ$.

[Original theorem · line 351](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L351) · `ObeliskV6.Bridges.LorentzCone.selfdual_basis, ObeliskV6.Bridges.LorentzCone.selfdual_wedge, ObeliskV6.Bridges.LorentzCone.sigma_sq, ObeliskV6.Bridges.LorentzCone.conj_keeps_sq, ObeliskV6.Bridges.LorentzCone.hodge_of_det, ObeliskV6.Bridges.LorentzCone.hodge_euclid, Obeli`

### BP-emergence-40 · The spinor form of the 2-forms

For Hermitian forms $P = \mathrm{herm}(v)$, $Q = \mathrm{herm}(w)$: $P\,\mathrm{adj}\,Q - Q\,\mathrm{adj}\,P = -2\sum(p_i + i q_i)\sigma_i$ and $\mathrm{adj}\,P\,Q - \mathrm{adj}\,Q\,P = 2\sum(p_i - i q_i)\sigma_i$, with $(p, q)$ the components of $v \wedge w$. Under $Q \mapsto g Q g^\dagger$ the first is conjugated by $g$ and the second by $(g^\dagger)^{-1}$, times $\overline{\det g}$ and $\det g$. So the $-i$ half of $J_-$ carries $A \mapsto g A g^{-1}$ and the $+i$ half carries $A \mapsto (g^\dagger)^{-1} A g^\dagger$: the step cited from Penrose--Rindler is a theorem.

[Original theorem · line 359](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L359) · `ObeliskV6.Bridges.SpinorTwoForms.pair_coords, ObeliskV6.Bridges.SpinorTwoForms.dual_coords, ObeliskV6.Bridges.SpinorTwoForms.pair_lorentz, ObeliskV6.Bridges.SpinorTwoForms.dual_lorentz, ObeliskV6.Bridges.SpinorTwoForms.adj_inv, ObeliskV6.Bridges.SpinorTwoForms.penrose_r`

### BP-emergence-41 · What the 2-form data fixes

The square of the traceless matrices is $B(F, G) = -(F \wedge J_- G) - i (F \wedge G)$, built from the wedge and $J_-$ alone; its null elements are the nilpotent matrices $A$, and $A A^\dagger$ is a future null form. A linear map with $L v \wedge L w = v \wedge w$ for all $v, w$ (i.e.\ $\Lambda^2 L = I$) is $\pm 1$; a matrix commuting with $X$ and $Z$ is scalar and acts as a positive scale; space inversion $\mathrm{adj}$ exchanges the two halves. Fixing the induced exterior-square action $\Lambda^2 L = I$ (not merely preserving the wedge pairing, which every $L \in \mathrm{SL}(4)$ preserves) fixes a map of 4-vectors up to sign, and the centraliser of $X$, $Z$ is the scalars, acting by a positive scale. That the remaining freedom is exactly Lorentz $\times$ positive scale $\times$ orientation is the classical stabiliser of the Hodge star, not proved here.

[Original theorem · line 367](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L367) · `ObeliskV6.Bridges.SpinorTwoForms.phiPlus_anticomm, ObeliskV6.Bridges.SpinorTwoForms.nilpotent_null, ObeliskV6.Bridges.SpinorTwoForms.lambda_two_id, ObeliskV6.Bridges.SpinorTwoForms.center, ObeliskV6.Bridges.SpinorTwoForms.lorentz_scalar, ObeliskV6.Bridges.SpinorTwoForms`

### BP-emergence-42 · Neither handedness fixes the orientation

The response equation $b\kappa^2 + 2a\kappa - c = 0$ has two roots, with opposite complex structures $\pm J$. For $XZ$ these are $\pm J_-$, both Lagrangian, and space inversion conjugates one to the other: the orientation is the choice of root. The equation is the same for $A$ and $-A$, and $S^{-1} = -S$, so the duality's handedness does not choose the root; on the graph $S$ acts as $+i$ on one half and $-i$ on the other, and changing $S$ or the root exchanges them. $S$ and $S^{-1}$ are not conjugate in $SL(2, \mathbb{Z})$, and $(ST)^3 = S^2$ ties $S$'s handedness to $T$'s. The toric braiding is its own mirror: its spins and linking equal their negatives, its Gauss sum is $2$, and modulo $2$ we have $S \equiv S^{-1}$, $T \equiv T^{-1}$. So neither the duality nor the braiding on the unit fixes the orientation. The scale is the same gap as the vacuum condition for Unruh's $2\pi$.

[Original theorem · line 375](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L375) · `ObeliskV6.Bridges.DualityOrientation.other_root, ObeliskV6.Bridges.DualityOrientation.generator_even, ObeliskV6.Bridges.DualityOrientation.both_roots, ObeliskV6.Bridges.DualityOrientation.parity_flips_star, ObeliskV6.Bridges.DualityOrientation.S_sq, ObeliskV6.Bridges.Du`

### BP-emergence-43 · Positive energy fixes the orientation

With $F = E \wedge d\sigma + B$ and $H = -\mathcal{H} \wedge d\sigma + D$, the energy density $\tfrac12(E \wedge D + B \wedge \mathcal{H})$ of the response $\alpha I + \lambda J_-$ is $\tfrac12 \lambda \sum_k F_k^2$: positive on every nonzero 2-form exactly when $\lambda > 0$, and $\alpha$ carries none. Of the two roots $\pm J_-$ only $J_-$ has positive energy, and space inversion negates the energy form. The spatial orientation is the sign in $XYZ = \pm iI$, and the time orientation is fixed by the interior being the positive definite forms. Under the cited sign of the electromagnetic energy (Itin--Hehl), the identification is fixed up to a proper orthochronous Lorentz transformation and a positive scale. The scale is the same gap as the vacuum condition for Unruh's $2\pi$.

[Original theorem · line 383](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L383) · `ObeliskV6.Bridges.EnergyOrientation.jm_matrix, ObeliskV6.Bridges.EnergyOrientation.energy_resp, ObeliskV6.Bridges.EnergyOrientation.positive_iff, ObeliskV6.Bridges.EnergyOrientation.negative_iff, ObeliskV6.Bridges.EnergyOrientation.root_selected, ObeliskV6.Bridges.Energ`

### BP-emergence-44 · One positivity along the boost axis

The boost along $z$ commutes with $J_-$. In the frame boosted by $a$ the energy of $\alpha I + \lambda J_-$ is $\tfrac12 \lambda (a^2 P_+ + a^{-2} P_- + 2P_0)$, where $P_\pm$ are sums of squares: the generators of translations along the null directions $t \pm z$. The boost scales them, $P_\pm \mapsto a^{\pm 2} P_\pm$. Positive energy ($\lambda > 0$) makes both nonnegative, and the root $-J_-$ makes $P_+$ negative. So the positivity that fixes the orientation is, along the boost axis, the classical form of the spectrum condition. Positive-frequency quantization and the restriction of the field's vacuum to the cell separate it from the quantum spectrum condition that the Information lane needs for $2\pi$.

[Original theorem · line 391](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L391) · `ObeliskV6.Bridges.NullEnergy.boost_commutes_J, ObeliskV6.Bridges.NullEnergy.boosted_energy, ObeliskV6.Bridges.NullEnergy.plus_boost, ObeliskV6.Bridges.NullEnergy.minus_boost, ObeliskV6.Bridges.NullEnergy.null_nonneg_iff, ObeliskV6.Bridges.NullEnergy.one_sign, ObeliskV6.`

### BP-emergence-45 · The spin factor and its positive cone

On $V_n = \alpha\cdot 1 \oplus \alpha^n$ over an ordered field, the symmetrised product $(s,u)\circ(t,v) = (st + u\cdot v,\ sv + tu)$ is commutative with unit $1$; the generators $\gamma_i$ satisfy $\gamma_i \circ \gamma_i = 1$ and $\gamma_i \circ \gamma_j = 0$ for $i \neq j$. Every element satisfies $a \circ a - 2t\,a + N(a)\,1 = 0$ with the Jordan norm $N(t, v) = t^2 - v \cdot v$. The cone $t \ge 0$, $N \ge 0$ is exactly the dual of the squares: $\langle a, b \circ b\rangle \ge 0$ for every $b$. The signed matrices of the cube realise $V_n$: $(x\cdot\gamma)(y\cdot\gamma) + (y\cdot\gamma)(x\cdot\gamma) = 2(x\cdot y)$, and $a \mapsto t + x\cdot\gamma$ is a Jordan map.

[Original theorem · line 401](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L401) · `ObeliskV6.Bridges.SpinFactor.jmul_comm, ObeliskV6.Bridges.SpinFactor.one_jmul, ObeliskV6.Bridges.SpinFactor.gamma_sq, ObeliskV6.Bridges.SpinFactor.gamma_anti, ObeliskV6.Bridges.SpinFactor.jmul_self, ObeliskV6.Bridges.SpinFactor.norm_one, ObeliskV6.Bridges.SpinFactor.nor`

### BP-emergence-46 · The invariants are the strata of the spin factor, for every $n$

Read a point $p = (r, \theta, h)$ with $x \in \alpha^n$, $r \ge 0$, $r^2 = x \cdot x$, and let $D = \rho - h\omega$ with $\rho = c(1 + x\cdot\gamma)$, $\omega = c\cdot 1$, $c > 0$. Then $N(D) = c^2((1-h)^2 - r^2)$, and: $p$ is the point $A$ iff $D = 0$; $p$ is on $\Gamma_0$ iff $0 \le h \le 1$, $N(D) = 0$, $D \ne 0$; $p$ is interior iff $h \ge 0$ and $D$ is positive definite; $p$ is an exterior site iff $0 \le h < 1$ and $N(D) \le 0$ (strictly off $\Gamma_0$ iff $N(D) < 0$); $p \in C$ iff $0 \le h \le 1$ and $D$ is positive semidefinite; $p$ is a cell iff it is exterior and $\rho$ is positive semidefinite. At $n = 2$ and $n = 3$, $c = \tfrac12$, these are the binary and the Hermitian forms.

[Original theorem · line 409](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L409) · `ObeliskV6.Bridges.SpinFactor.norm_remainder, ObeliskV6.Bridges.SpinFactor.norm_remainder_one, ObeliskV6.Bridges.SpinFactor.pointA_iff, ObeliskV6.Bridges.SpinFactor.interface_iff, ObeliskV6.Bridges.SpinFactor.interior_iff, ObeliskV6.Bridges.SpinFactor.exterior_iff, Obeli`

### BP-emergence-47 · Reflections and boosts keep the strata

The reflection of $\alpha^n$ along any $u$ with $u \cdot u \neq 0$ and the boost $(t, v_i) \mapsto (Ct + Sv_i, St + Cv_i)$ with $C^2 - S^2 = 1$, $C > 0$ keep $N$ and the positive cones, so they keep every stratum; each is invertible within its family.

[Original theorem · line 417](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L417) · `ObeliskV6.Bridges.SpinFactor.norm_refl, ObeliskV6.Bridges.SpinFactor.psd_refl, ObeliskV6.Bridges.SpinFactor.posDef_refl, ObeliskV6.Bridges.SpinFactor.refl_refl, ObeliskV6.Bridges.SpinFactor.norm_boost, ObeliskV6.Bridges.SpinFactor.psd_boost, ObeliskV6.Bridges.SpinFactor`

### BP-emergence-48 · What changes with $n$: a sphere of isotropic null rays

A null ray $(1, u)$, $u \cdot u = 1$, is isotropic for $D = (\tau, x)$, $x \cdot x \neq 0$, exactly when $x \cdot u = -\tau$ and $|u - c|^2 = -N(D)/(x\cdot x)$, $c = -(\tau/(x\cdot x))\,x$: a sphere $S^{n-2}$ in a hyperplane for an exterior element, the single ray $c$ for a boundary element, none for an interior element. The value $w^\dagger Q w$ of a Hermitian form is its pairing with the null element of $w$, so the circle of isotropic directions of $Z$ is this sphere at $n = 3$.

[Original theorem · line 425](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L425) · `ObeliskV6.Bridges.SpinFactor.ray_null, ObeliskV6.Bridges.SpinFactor.center_in_plane, ObeliskV6.Bridges.SpinFactor.isotropic_sphere, ObeliskV6.Bridges.SpinFactor.isotropic_interior, ObeliskV6.Bridges.SpinFactor.isotropic_boundary, ObeliskV6.Bridges.SpinFactor.bloch_null,`

### BP-emergence-49 · Of the spin factors, local tomography picks $n = 3$

In the family of $V_n$ ($2\times2$ Hermitian matrices over an algebra of dimension $k = n - 1$, dimension $N + kN(N-1)/2$ at size $N$), the formula $\dim = (n+1)^2$ for two copies holds exactly when $n = 1$ or $n = 3$, a fact about a quadratic in $k$ that describes a composite only at $k = 0, 1, 2, 4$. For the Kronecker composite the counts are exact: real $10$ against $9$ local products, complex $16 = 16$, quaternionic $136$ against $36$, missing $1, 0, 100$. Under the theorem of Barnum and Wilce (cited) a qubit of a locally tomographic Jordan theory is $V_3$, whose strata are $3+1$ Minkowski space.

[Original theorem · line 433](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L433) · `ObeliskV6.Bridges.LocalTomography.family_iff, ObeliskV6.Bridges.LocalTomography.spin_family_iff, ObeliskV6.Bridges.LocalTomography.spin_family_iff_two, ObeliskV6.Bridges.LocalTomography.excess, ObeliskV6.Bridges.LocalTomography.real_counts, ObeliskV6.Bridges.LocalTomogr`

### BP-emergence-50 · Sufficiency forces the anticommutator

In any ring, with $U = P - Q$ for complementary idempotents and $V^2 = 1$: the compressions $PVP$, $QVQ$ are scalar (every internal state of an outcome gives the same next probabilities) exactly when $UV + VU = 2\kappa$, and then $P(b \mid a) = (1 + ab\kappa)/2$. The square of $\sum x_i U_i$ is $x^\top G x$; three ports satisfy $1 + 2G_{12}G_{23}G_{31} - \sum G^2 \ge 0$, and three valid kernels at $-9/10$ violate it. Two spectral values in the $m^2$ directions $A_i$, $A_i \pm A_j$ make the span a spin factor; the differences are needed. Without sufficiency the parallelogram defect is $4\Delta$, zero exactly under sufficiency.

[Original theorem · line 441](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L441) · `ObeliskV6.Forms.ResponseSufficiency.off_block, ObeliskV6.Forms.ResponseSufficiency.anticomm_blocks, ObeliskV6.Forms.ResponseSufficiency.sufficiency_forces, ObeliskV6.Forms.ResponseSufficiency.scalar_forces_sufficiency, ObeliskV6.Forms.ResponseSufficiency.compressed_effe`

### BP-emergence-51 · A signed cycle derives the angle

In any ring, for involutions $U_i$: $(U_1 - U_2 + U_3)^2 = 3 - 2S_3$, and with a central $s$, $s^2 = 2$, $L_1^2 + L_2^2 = 2\sqrt2\,(2\sqrt2 - S_4)$. Saturation forces the untested pairs ($C_{13} = -\tfrac12$ at $n = 3$; $C_{13} = C_{24} = 0$ at $n = 4$, step $\pi/4$) and the round cone. The sign class $\prod \varepsilon_i$ is invariant under relabelling, and commuting ports reach only $n - 2$ in the negative class.

[Original theorem · line 448](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L448) · `ObeliskV6.Forms.SignedCycle.triangle_sos, ObeliskV6.Forms.SignedCycle.triangle_saturated, ObeliskV6.Forms.SignedCycle.square_sos, ObeliskV6.Forms.SignedCycle.square_saturated, ObeliskV6.Forms.SignedCycle.sign_class_invariant, ObeliskV6.Forms.SignedCycle.frustration`

### BP-emergence-52 · Sparse data and the Gram completion

With certified $c_{12} = a$, $c_{23} = b$: $\det G = (1 - a^2)(1 - b^2) - (c - ab)^2$, and the untested $c_{13}$ is fixed exactly when $(1 - a^2)(1 - b^2) = 0$; then $U_1 = aU_2$ and the untested anticommutator is $2ab$. Fair relations alone leave it free: $Z \otimes I$, $X \otimes I$, $Z \otimes Z$.

[Original theorem · line 456](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L456) · `ObeliskV6.Forms.GramCompletion.det_completion, ObeliskV6.Forms.GramCompletion.valid_c_le, ObeliskV6.Forms.GramCompletion.unique_iff, ObeliskV6.Forms.GramCompletion.forced_scalar, ObeliskV6.Forms.GramCompletion.fair_not_enough`

### BP-emergence-53 · Four ports on one qubit

Four Bloch vectors in $\mathbb{Q}^3$ are dependent, while a unit-diagonal $4 \times 4$ Gram matrix with every $|g| < 1/3$ is positive definite; so on one qubit some pair of four ports has $|\{U_i, U_j\}| \ge 2/3$. The regular tetrahedron attains it.

[Original theorem · line 464](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L464) · `ObeliskV6.Forms.QubitPortBound.pair_bound, ObeliskV6.Forms.QubitPortBound.dominance, ObeliskV6.Forms.QubitPortBound.posdef, ObeliskV6.Forms.QubitPortBound.tetrahedron, ObeliskV6.Forms.QubitPortBound.tetrahedron_psd, ObeliskV6.Forms.QubitPortBound.gram_is_norm, ObeliskV6`

### BP-emergence-54 · The chart is forced

A reading of the invariants as remainders that is linear (compatible with mixtures), respects the predicates, commutes with the swap of the two fields and reads the axis as a multiple of $\omega$ is the stated chart up to a positive scale. Without the comparison with $\omega$ the boosts qualify; without mixtures the curved reading $(d^2, r^2)/(r + d)$ does.

[Original theorem · line 472](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L472) · `ObeliskV6.Bridges.ChartForced.chart_forced, ObeliskV6.Bridges.ChartForced.chart_works, ObeliskV6.Bridges.ChartForced.boost_witness, ObeliskV6.Bridges.ChartForced.curved_witness`

### BP-emergence-55 · The gate-pencil invariant

$\mathcal I(A, B) = \operatorname{tr}([A,B]^2)/(2\det(B - A))$ is invariant under simultaneous similarity, transposition and the choice of gates on the pencil, and scales by $l^2$ under lazification. For rank-one endpoint defects $\mathcal I = \operatorname{tr}(R_0R_1)$. For the reversible three-state path $\mathcal I = s^2$; $\mathcal I \le 1$ is not universal ($81/25$); the reconstructed zero-holding family has $\mathcal I = 1$.

[Original theorem · line 480](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L480) · `ObeliskV6.Forms.PencilInvariant.inv_conj, ObeliskV6.Forms.PencilInvariant.inv_tp, ObeliskV6.Forms.PencilInvariant.inv_pencil, ObeliskV6.Forms.PencilInvariant.inv_lazy, ObeliskV6.Forms.PencilInvariant.inv_free, ObeliskV6.Forms.PencilInvariant.rank_one_overlap, ObeliskV6.`

### BP-emergence-56 · Two-step contrasts from one-step contrasts

For a three-state model whose preparation differences sum to zero and whose gates have rows of one common sum, $\det C_0 \cdot C_{UV} = C_U \operatorname{adj}(C_0) C_V$; hence $C_{UV} = C_U C_0^{-1} C_V$ when $C_0$ is invertible.

[Original theorem · line 487](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L487) · `ObeliskV6.Forms.ContrastComposition.contrast_one, ObeliskV6.Forms.ContrastComposition.contrast_factor, ObeliskV6.Forms.ContrastComposition.blk_mul, ObeliskV6.Forms.ContrastComposition.composition, ObeliskV6.Forms.ContrastComposition.composition_inv`

### BP-emergence-57 · The path trace identity

For two gates with a common hub of escape $s$: $\tfrac12\operatorname{tr}[U,V]^2 = s^2\delta + \kappa(\kappa + sT)$, $\kappa$ the return asymmetry. So $\mathcal I = s^2 + \kappa(\kappa + sT)/\delta$, equal to $s^2$ exactly when $\kappa = 0$ or $\kappa = -sT$; common stationarity gives $\kappa = 0$, not conversely; for $\delta < 0$, $\mathcal I \le s^2(1 + T^2/(4|\delta|))$, attained.

[Original theorem · line 495](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L495) · `ObeliskV6.Forms.PathTrace.path_trace, ObeliskV6.Forms.PathTrace.kappa_eq, ObeliskV6.Forms.PathTrace.stationary_kappa, ObeliskV6.Forms.PathTrace.scalar_form, ObeliskV6.Forms.PathTrace.ceiling, ObeliskV6.Forms.PathTrace.witnesses, ObeliskV6.Forms.PathTrace.no_common_row`

### BP-emergence-58 · The three-state hub threshold with return asymmetry

In the hub class with escape $s \le 1$ and $\delta < 0$, $\mathcal I \le 1 + T^2/(4|\delta|)$, and $\mathcal I \le 1$ when $\kappa(\kappa + sT) \ge 0$. At $m = 4$ with equal damping $\mathcal I(aS_0, aS_1) = 2a^2$; over $\mathbb Q$, $s^2 = 2a^2$ forces $a = s = 0$ since $2$ is not a rational square, while for unequal Pythagorean damping $a^2 + b^2 = c^2$ with $\kappa = 0$, the threshold $a^2 + b^2 \le 1$ is equivalent to $s \le 1$ (witnessed at $a = 3/10, b = 4/10, c = 5/10, s = 12/25$). Hub pairs with $\kappa \ne 0$ reach $9/8$, so the bound at $m = 4$ comes from the preparations.

[Original theorem · line 503](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L503) · `ObeliskV6.Bridges.HubThreshold.hub_sq_le_one, ObeliskV6.Bridges.HubThreshold.m4_equal, ObeliskV6.Bridges.HubThreshold.m4_kappa_zero_rat_obstruction, ObeliskV6.Bridges.HubThreshold.m4_kappa_zero_pythagorean, ObeliskV6.Bridges.HubThreshold.m4_kappa_zero_witness, ObeliskV6`

### BP-emergence-59 · The intrinsic triangle and its capacity

At the Gram floor with $\mathcal I = 1$: the path $T(c_g)$ acts on the intrinsic triangle as $L_g$; barycentric preparations make $q(L_A), q(L_B) \le 1$ and $\Xi \le 1$ sufficient; $\Xi$ is scale and sign invariant; a sheared pair with the same Gram, $\mathcal I$ and spectra has $\Xi = (1 + 2\sqrt3)/4 > 1$; at symmetric saturation $d_{\max} \in [1, 8 - 4\sqrt3]$, both ends attained.

[Original theorem · line 511](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L511) · `ObeliskV6.Forms.TriangleCapacity.sq_rows, ObeliskV6.Forms.TriangleCapacity.anticomm_rows, ObeliskV6.Forms.TriangleCapacity.eigenrows, ObeliskV6.Forms.TriangleCapacity.vertex_action, ObeliskV6.Forms.TriangleCapacity.barycentric, ObeliskV6.Forms.TriangleCapacity.scale_inv`

### BP-emergence-60 · Saturation forces the common path

On a common face, $\mathcal I$ is four times the pencil minimum of $q$; cancelling the tangent gives $\mathcal I \le 1$, and $\mathcal I = 1$ forces zero off-face mass: the path support with zero hub holding.

[Original theorem · line 519](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L519) · `ObeliskV6.Forms.SaturationFace.pencil_min, ObeliskV6.Forms.SaturationFace.det_le, ObeliskV6.Forms.SaturationFace.tangent_cancel, ObeliskV6.Forms.SaturationFace.saturation`

### BP-emergence-61 · The two fields fold into the cone

$\det(uv^\top + vu^\top) = -[u\,v]^2$ and $2\,u \otimes v = S + [u\,v]\,\varepsilon$. Real pairs land in the exterior or on the boundary; a conjugate pair $u, \bar u$ has norm $4m^2$, $m = \operatorname{Im}(u_1 \bar u_2)$, and lands in the interior when $m \ne 0$.

[Original theorem · line 527](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L527) · `ObeliskV6.Bridges.FoldCone.fold_det, ObeliskV6.Bridges.FoldCone.tensor_split, ObeliskV6.Bridges.FoldCone.real_never_interior, ObeliskV6.Bridges.FoldCone.conj_real, ObeliskV6.Bridges.FoldCone.conj_norm, ObeliskV6.Bridges.FoldCone.real_norm, ObeliskV6.Bridges.FoldCone.con`

### BP-emergence-62 · Finster's causal Lagrangian as a commutator norm

At spin dimension one over $\mathbb{R}^2$, $F$ is the exterior and boundary of the cone. For exterior $X$, $Y$ and $A = JX$, $B = JY$: $L(\operatorname{adj} X, Y) = \tfrac12 \max(0, q([A, B]))$, timelike exactly when $q([A,B]) > 0$; for involutions $L = 2\max(0, g^2 - 1)$, positive exactly for separated port pairs. $L/W^2 = 2^{-H_2} - 1/2$. On four ports the summed action is least exactly at the harmonic quadruple. There are no lightlike pairs; Finster's causal border is the shared-port relation, not the cone's boundary.

[Original theorem · line 535](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L535) · `ObeliskV6.Bridges.CausalCommutator.in_F_iff, ObeliskV6.Bridges.CausalCommutator.lagrangian_one, ObeliskV6.Bridges.CausalCommutator.bridge, ObeliskV6.Bridges.CausalCommutator.lagrangian_same_sign, ObeliskV6.Bridges.CausalCommutator.lagrangian_conjugate, ObeliskV6.Bridges`

### BP-emergence-63 · The words on $n$ cells and their form

On $n$ cells the one-cell sign applies cell by cell; the sign by which two words fail to commute is $\sum_i (a_i b'_i + b_i a'_i)$, alternating and nondegenerate, for every $n$. For two cells the Kronecker products obey the rule exactly, and a word squares to $(-1)^{\sum a_i b_i}$.

[Original theorem · line 545](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L545) · `ObeliskV6.Bridges.ManyCells.commSign_eq_symp, ObeliskV6.Bridges.ManyCells.symp_self, ObeliskV6.Bridges.ManyCells.symp_comm, ObeliskV6.Bridges.ManyCells.symp_nondegenerate, ObeliskV6.Bridges.ManyCells.kron_rule, ObeliskV6.Bridges.ManyCells.sq_sign`

### BP-emergence-64 · The maximal commuting sets are the Lagrangian subgroups

For two cells the maximal sets of words that commute pairwise are exactly the 15 Lagrangian subgroups, 6 bosonic and 9 fermionic. For one cell they are the three lines $\langle X\rangle$, $\langle Z\rangle$, $\langle XZ\rangle$: the hyperbolic $L_1$, $L_2$ and the spin Lagrangian, the three boundaries of the degree-5 ladder and the three pairs of the octahedron.

[Original theorem · line 553](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L553) · `ObeliskV6.Bridges.ManyCells.lagrangian_count, ObeliskV6.Bridges.ManyCells.no_isotropic_eight, ObeliskV6.Bridges.ManyCells.isotropic_extends, ObeliskV6.Bridges.ManyCells.bosonic_count, ObeliskV6.Bridges.ManyCells.one_cell, ObeliskV6.Bridges.ManyCells.one_cell_hyperbolic`

### BP-emergence-65 · Joint fixed directions and entanglement

Each Lagrangian subgroup and choice of signs has exactly one joint fixed direction. Two of them overlap in $0$ or $|L \cap L'|/4$, so different boundaries share no joint fixed direction and meet as much as their common words. A vector of two cells is a product exactly when its coefficient determinant vanishes, a quantity local changes only rescale; the joint fixed directions are products for the 9 product subgroups and entangled for the other 6.

[Original theorem · line 561](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L561) · `ObeliskV6.Bridges.ManyCells.stabiliser_rank_one, ObeliskV6.Bridges.ManyCells.overlap_rule, ObeliskV6.Bridges.ManyCells.product_det_zero, ObeliskV6.Bridges.ManyCells.det_zero_product, ObeliskV6.Bridges.ManyCells.det_local, ObeliskV6.Bridges.ManyCells.product_lagrangians`

### BP-emergence-66 · The one relation no local probe sees

On two cells in the real slice the local products are 9 of the 10 real symmetric directions; the missing one is $Q = J \otimes J = -Y \otimes Y$, the interior element on each cell, unchanged up to sign by local changes. A coupling keeps the local description closed exactly when it sends $Q$ to $\pm Q$; otherwise one extra coordinate is necessary and sufficient. The flows that reach $Q$ are those of the two-cell words pairing an interior element with an exterior one; signed words, single-cell flows and the swaps do not reach it, so the relational coordinate is allowed by the derivation, not forced. On three cells the reachable strings are the even-$Y$ ones (36); with a directed coupling they are 35. $Q$ splits the real Bell states into two mixtures with equal local statistics.

[Original theorem · line 569](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L569) · `ObeliskV6.Bridges.RelationalCoordinate.strings_9_10, ObeliskV6.Bridges.RelationalCoordinate.trace_orthogonal, ObeliskV6.Bridges.RelationalCoordinate.Q_twice_interior, ObeliskV6.Bridges.RelationalCoordinate.congruence_det, ObeliskV6.Bridges.RelationalCoordinate.completio`

### BP-emergence-67 · Every exterior element is a harmonic conjugation, and only it

An element acts on directions by $[v] \mapsto [Av]$, an involution whose fixed directions are its ports; for an exterior element it sends each direction to its harmonic conjugate with respect to the two ports. A response rule that depends only on lines, is symmetric in the ports, equivariant under every invertible rational matrix and not the identity at one frame is harmonic conjugation. The group is $\mathrm{PGL}(2, \mathbb{Q})$ with both signs of determinant: the map exchanging the two ports and fixing the probe has negative determinant, and the positive part fixes the frame only trivially.

[Original theorem · line 579](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L579) · `ObeliskV6.Forms.HarmonicResponse.response_involution, ObeliskV6.Forms.HarmonicResponse.response_fixed_iff_port, ObeliskV6.Forms.HarmonicResponse.portElt_eigen, ObeliskV6.Forms.HarmonicResponse.harmonic_response, ObeliskV6.Forms.HarmonicResponse.respond_split, ObeliskV6.`

### BP-emergence-68 · Von Staudt over the rationals

A map of rational directions that respects lines, is injective and onto, and keeps harmonic quadruples is given by an invertible rational matrix. Normalising $0, \infty, 1$, the harmonic quadruple $(\infty, a; x, 2a - x)$ makes the affine coordinate additive, and additivity with $1 \mapsto 1$ fixes every rational. Incidence of shared ports alone is not enough: exchanging two directions keeps every incidence and breaks a harmonic quadruple.

[Original theorem · line 587](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L587) · `ObeliskV6.Forms.VonStaudt.H_map, ObeliskV6.Forms.VonStaudt.H_replace, ObeliskV6.Forms.VonStaudt.midpoint, ObeliskV6.Forms.VonStaudt.additive, ObeliskV6.Forms.VonStaudt.fixes_rationals, ObeliskV6.Forms.VonStaudt.von_staudt, ObeliskV6.Forms.VonStaudt.incidence_not_enough`

### BP-emergence-69 · The boundary: responses, envelope, modular generators

At a boundary element the dilations stabilise the input, so a covariant response is the probe or the merged port. The forms wired to one port make a plane that meets no interior form and touches the boundary along one ray, and every boundary form lies in the plane of its port: the boundary is their envelope. The boundary flows $T = I + N_1$, $U = I + N_2$ satisfy the relations of $\mathrm{SL}(2, \mathbb{Z})$, and harmonic reflections from $\{0, 1, \infty\}$ give $-1, 2, 1/2$.

[Original theorem · line 595](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L595) · `ObeliskV6.Forms.BoundaryResponse.dilation_stabilises, ObeliskV6.Forms.BoundaryResponse.dilation_fixed, ObeliskV6.Forms.BoundaryResponse.boundary_response, ObeliskV6.Forms.BoundaryResponse.wired_outside, ObeliskV6.Forms.BoundaryResponse.wired_contains_square, ObeliskV6.F`

### BP-emergence-70 · The majority theorem

In a response system below one bit (every law symmetric under $u \mapsto u^{-1}$, collision probability above $\tfrac12$, leaving the probe not a majority) the majority response of every pair and probe is the harmonic conjugate, the response of the exterior element with those ports. A bijection of directions carrying the majority responses of one such system to those of another is projective, with a matrix of either sign of determinant: the group is $\mathrm{PGL}(2, \mathbb{Q})$ with orientation reversal, which the symmetry of each law already uses.

[Original theorem · line 603](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L603) · `ObeliskV6.Bridges.Majority.minus_one_is_respond, ObeliskV6.Bridges.Majority.majority_is_harmonic, ObeliskV6.Bridges.Majority.harmonic_unique, ObeliskV6.Bridges.Majority.keeps_of_conjugates, ObeliskV6.Bridges.Majority.majority_theorem`

### BP-emergence-71 · One bit from the two lifts; the modular group from two boundary flows

An exterior element and its negative have the same ports in opposite order and the same response; an even choice between them has collision probability exactly $\tfrac12$, the one-bit threshold, and the label exchange fixes exactly the multipliers $\pm 1$, the harmonic one being $-1$. Every integer matrix of determinant $1$ is a product of the boundary flows $T = I + N_1$, $U = I + N_2$ and their inverses, and $S = T U^{-1} T$ is the inverse of the interior generator $XZ$ of the duality response.

[Original theorem · line 611](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L611) · `ObeliskV6.Bridges.ModularCover.lifts_same_ports, ObeliskV6.Bridges.ModularCover.lifts_order_ports, ObeliskV6.Bridges.ModularCover.lifts_same_response, ObeliskV6.Bridges.ModularCover.lift_law_one_bit, ObeliskV6.Bridges.ModularCover.exchange_fixes_harmonic, ObeliskV6.Brid`

### BP-emergence-72 · Two-rung square foundation and setpoint valuation signatures

Over any commutative ring or field, in every characteristic, a point has a meridian port iff $\Delta = (1-h)^2 - r^2$ is a square; the $\mathbb{Z}/2$ nappe grading is invisible at Rung~0 and separated by any order at Rung~1, while no order exists when $-1$ is a square. Off $\Gamma_0$, $(J D(p))^2$ lies in the rational square class of the setpoint ratio $(r + (1-h))/(r - (1-h))$, whose $p$-adic valuation parity at $n$ inert primes XORs under depth composition, forces $2^n$ compatibility-memory states, and admits no one-dimensional semialgebraic sign formula.

[Original theorem · line 619](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L619) · `Obelisk.SquareFoundation.hasMeridianPort_iff_isSquare, Obelisk.SquareFoundation.nappe_invisible_rung0, Obelisk.SquareFoundation.isCell_iff_disc_nonneg, Obelisk.SquareFoundation.order_separates_nappes, Obelisk.SquareFoundation.no_order_when_neg_one_square, Obelisk.Square`

## Sandwich · 26

### BP-sandwich-1 · The mirror is the dimension-2 line of $\mathrm{Rep}(D_4)$

On functions of the signed meridian even under the half-turn, the mirror $L f = f \circ s_1 + f \circ (s_1 s_y)$ satisfies $L^2 = 2(1 + T_{s_x})$, and $1, T_{s_x}, T_{s_y}, T_c, L$ represent the fusion ring of $\mathrm{Rep}(D_4)$, $m \otimes m = 1 + a + b + ab$. Off the axis exactly one branch of $L$ lies below $A$.

[Original theorem · line 8](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L8) · `ObeliskV6.Bridges.MirrorFusion.mirror_square, ObeliskV6.Bridges.MirrorFusion.mirror_absorbs, ObeliskV6.Bridges.MirrorFusion.rep_D4, ObeliskV6.Bridges.MirrorFusion.rho_even, ObeliskV6.Bridges.MirrorFusion.mirror_not_invertible, ObeliskV6.Bridges.MirrorFusion.one_branch_b`

### BP-sandwich-2 · The boundary's intervals form a cochain complex

A table on the boundary's points has every triangle sum zero exactly when it is a gradient, for rationals and for bits, the bit potential unique up to the global flip. The flat Shadow landing is a running total of divergence and misses exactly the circulations; with the two-points landing it misses exactly the unit squares of the endpoint kernel.

[Original theorem · line 16](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L16) · `Obelisk.IntervalCochains.gradient_iff_triangles, Obelisk.IntervalCochains.flat_iff_coboundary, Obelisk.IntervalCochains.bit_flat_iff_coboundary, Obelisk.IntervalCochains.bit_potential_unique, Obelisk.IntervalCochains.shadow_running, Obelisk.IntervalCochains.shadow_kerne`

### BP-sandwich-3 · The prefix transform is Kramers--Wannier on the seams

The seam bits are the coboundary of their prefix, an interval's \texttt{xor} is that of its endpoints, and the defect satisfies $X_j D = D Z_j Z_{j+1}$ on 3 and 4 sites.

[Original theorem · line 23](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L23) · `ObeliskV6.Bridges.KramersWannierSeams.seam_is_coboundary, ObeliskV6.Bridges.KramersWannierSeams.interval_endpoints, ObeliskV6.Bridges.KramersWannierSeams.interval_field_coboundary, ObeliskV6.Bridges.KramersWannierSeams.prefix_injective, ObeliskV6.Bridges.KramersWannierS`

### BP-sandwich-4 · One interface for fusion rings

A fusion ring is a table whose unit, duality, based, associativity and Frobenius checks hold; $\mathrm{Vec}(\mathbb{Z}/n)$, $\mathrm{TY}(\mathbb{Z}/n)$, Ising, Fibonacci, $\mathrm{Rep}(S_3)$ and $\mathrm{Rep}(D_4)$ are fusion rings. The three encodings of Ising are one ring, and the two notions of an invertible label agree.

[Original theorem · line 33](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L33) · `ObeliskV6.Fusion.FusionRing, ObeliskV6.Fusion.FusionRing.invertible_iff, ObeliskV6.Fusion.ty_line_not_invertible, ObeliskV6.Fusion.tyKlein_line, ObeliskV6.Fusion.fib_tau_not_invertible, ObeliskV6.Fusion.repS3_std_not_invertible, ObeliskV6.Fusion.ising_eq_ty, ObeliskV6.F`

### BP-sandwich-5 · Quantum dimensions, exactly

The dimension characters in $\mathbb{Z}[\sqrt2]$, $\mathbb{Z}[\phi]$, $\mathbb{Z}[\sqrt n]$: Ising $(1,1,\sqrt2)$, Fibonacci $(1,\phi)$, $\mathrm{Rep}(S_3)$ $(1,1,2)$, $\mathrm{Rep}(D_4)$ $(1,1,1,1,2)$, $\mathrm{TY}(\mathbb{Z}/n)$ $(1,\dots,1,\sqrt n)$. The two pairings of $m,m,m,m$ in $\mathrm{TY}(\mathbb{Z}/n)$ have squared overlap $1/d_m^2 = 1/n$.

[Original theorem · line 40](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L40) · `ObeliskV6.Fusion.ising_dim, ObeliskV6.Fusion.fib_dim, ObeliskV6.Fusion.fib_tau_sq, ObeliskV6.Fusion.repS3_dim, ObeliskV6.Fusion.tyKlein_dim, ObeliskV6.Fusion.ty_dim, ObeliskV6.Fusion.ty_line_sq, ObeliskV6.Fusion.ty_unbiased`

### BP-sandwich-6 · Spin structures on a path and on a ring

A path carries one spin structure, a ring two, told apart by the holonomy; summing over them does not depend on the reference.

[Original theorem · line 48](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L48) · `ObeliskV6.Cocycles.SpinRing.path_one, ObeliskV6.Cocycles.SpinRing.ring_coboundary_iff, ObeliskV6.Cocycles.SpinRing.ring_same_iff, ObeliskV6.Cocycles.SpinRing.ring_two, ObeliskV6.Cocycles.SpinRing.sum_over_structures`

### BP-sandwich-7 · A Theorem A datum from the meridian

Cited (Décoppet et al., arXiv:2411.05907, Theorem A, Example 1.6, Corollary E). Take $G$ the Klein group of the meridian, $H = \langle s_y\rangle$ and $\pi = a_1b_2c_2d_2/2$, whose class is nonzero. $\pi$ vanishes whenever its first argument is in $H$, so $\pi|_H = 0$ on the nose. With $A = \mathrm{Vect}$, trivial $\rho$ and the zero 3-cochain as homotopy (one of the two choices, $H^3(\mathbb{Z}/2, \mathbb{C}^\times) \cong \mathbb{Z}/2$), this is a Theorem A datum of the group-theoretical kind. By Corollary E, the fusion 2-category it names has $|H\backslash G/H| = 2$ components; $\langle s_y\rangle \hookrightarrow D_4$ has three. Lean checks $\pi|_H = 0$, the nonzero class and the double-coset count, computed from the group; the 2-category is not built.

[Original theorem · line 57](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L57) · `ObeliskV6.Cited.FusionTwo.klein_nontrivial, ObeliskV6.Bridges.TwoCategory.double_coset_count, ObeliskV6.Bridges.TwoCategory.meridian_components, ObeliskV6.Bridges.TwoCategoryDatum.toSym_mul, ObeliskV6.Bridges.TwoCategoryDatum.pi_vanishes_on_H, ObeliskV6.Bridges.TwoCateg`

### BP-sandwich-8 · Two boundaries, the annulus and the Ramond sign

GTVW and an Enriques code are self-dual spin boundaries of $(\mathbb{Z}/4)^4$ meeting in 8 words, with anticommuting junction labels. From the Enriques code, GTVW and a third boundary both meet it in 8 words, with Ramond overlaps $+8$ and $-8$. Exact certificates in \texttt{engine/sandwich}: 67 two-block codes, annulus counts $432/720/612/216/45$, residual fusion the toric code's anyons for all 45 odd codes, the Ramond sign rule on all 2025 pairs; four blocks: 382{,}185 odd codes, and 935 orbits by Burnside over $G_4$.

[Original theorem · line 67](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L67) · `ObeliskV6.Forms.CodePair.gtvw_self_dual, ObeliskV6.Forms.CodePair.enriques_self_dual, ObeliskV6.Forms.CodePair.annulus_eight, ObeliskV6.Forms.CodePair.labels_anticommute, ObeliskV6.Forms.RamondSign.counts_tie, ObeliskV6.Forms.RamondSign.signs_differ`

### BP-sandwich-9 · The swap with Hadamard is electric--magnetic duality

On the distance-3 planar code the swap carries every $X$ check onto a $Z$ check and $\bar Z$ onto $\bar X$; with transversal Hadamard it is a symmetry acting as $e \leftrightarrow m$; alone it is not.

[Original theorem · line 74](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L74) · `ObeliskV6.Bridges.PlanarCode.css, ObeliskV6.Bridges.PlanarCode.phi_X_to_Z, ObeliskV6.Bridges.PlanarCode.phi_Z_to_X, ObeliskV6.Bridges.PlanarCode.phi_logicals, ObeliskV6.Bridges.PlanarCode.phi_alone_not_symmetry`

### BP-sandwich-10 · The rungs and the Cartan form

Ising's $N$ realises rung 2, $\mathrm{TY}(\mathbb{Z}/3)$ rung 3, $\mathrm{Rep}(D_4)$ and $\mathrm{TY}(\mathbb{Z}/4)$ rung 4, $\mathrm{TY}(\mathbb{Z}/5)$ rung 5; Fibonacci and $\mathrm{Rep}(S_3)$ none. Jacobi is an identity; the Cartan form $\operatorname{tr}(A[B,C])$ is zero on a star of shared ports and $-8$ on a triangle.

[Original theorem · line 83](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L83) · `ObeliskV6.Bridges.Ladder.rung_rings, ObeliskV6.Bridges.Ladder.jacobi, ObeliskV6.Bridges.Ladder.triple_is_det, ObeliskV6.Bridges.Ladder.star_triple_zero, ObeliskV6.Bridges.Ladder.triangle`

### BP-sandwich-11 · Degree 5 from the sign

From $\omega$ and $\sigma$ by cup products and $\mathrm{Sq}^1$ there is exactly one nonzero degree-5 class, $c_1/2 = (\omega \smile \mathrm{Sq}^1\omega)/2$, detected by a 44-term 6-cycle; it vanishes on every $\mathbb{Z}/2$ subgroup. The Cartan triple on the signed words is four times the triple product of $\omega$'s commutator sign, not a group cocycle.

[Original theorem · line 91](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L91) · `ObeliskV6.Bridges.LadderFive.c1_cocycle, ObeliskV6.Bridges.LadderFive.c1_restrictions_vanish, ObeliskV6.Bridges.LadderFive.c2_trivial, ObeliskV6.Bridges.LadderFive.c1_not_coboundary_Q, ObeliskV6.Bridges.LadderFive.cartan_support, ObeliskV6.Bridges.LadderFive.cartan_not_`

### BP-sandwich-12 · Carried by the pair, trivial on each duality

$c_1/2$ is nonzero on $\mathbb{Z}/2 \times \mathbb{Z}/2$ and zero on $\langle X\rangle, \langle Z\rangle, \langle XZ\rangle$; so is $\pi$. Pulled back to the eight signed words it is a coboundary, because $\omega$ is their extension class; in the commuting law it is zero.

[Original theorem · line 99](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L99) · `ObeliskV6.Bridges.LadderBoundaries.carried_by_pair, ObeliskV6.Bridges.LadderBoundaries.pi_on_subgroups, ObeliskV6.Bridges.LadderBoundaries.omega_is_delta_eta, ObeliskV6.Bridges.LadderBoundaries.dihedral_pullback_trivial, ObeliskV6.Bridges.LadderBoundaries.comm_class_zer`

### BP-sandwich-13 · Non-invertible objects over the degree-5 datum

Cited (Bhardwaj--Tachikawa \S5.6; Shao eq.~(6.8); Roumpedakis--Seifnashri--Shao). One level down $\omega$'s commutator sign is the bicharacter $\mathrm{TY}(\mathbb{Z}/2^2, \chi_\omega, \pm\tfrac12)$ needs. One level up, as a 0-form symmetry in $3{+}1$ dimensions, the datum has no duality object. The subgroups on which $c_1/2$ vanishes, and which can therefore be gauged on all of spacetime, are exactly $\langle X\rangle$, $\langle Z\rangle$, $\langle XZ\rangle$; the whole group cannot be gauged. The swap, shear and 3-cycle generators of $GL(2,\mathbb{F}_2)$ preserve $c_1/2$. The mirror swaps $\langle X\rangle, \langle Z\rangle$ and fixes $\langle XZ\rangle$.

[Original theorem · line 107](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L107) · `ObeliskV6.Bridges.LadderSurface.chi_nondegenerate, ObeliskV6.Bridges.LadderSurface.ty_exists, ObeliskV6.Bridges.LadderSurface.swap_preserves, ObeliskV6.Bridges.LadderSurface.shear_preserves, ObeliskV6.Bridges.LadderSurface.cycle_preserves, ObeliskV6.Bridges.LadderSurfac`

### BP-sandwich-14 · The mirror extends the degree-5 class

On $D_8 = (\mathbb{Z}/2)^2 \rtimes \mathbb{Z}/2$, the mirror acting by the swap, the 2-cocycle $w$ restricts to $\omega$ and $\tilde c = w \smile \mathrm{Sq}^1 w$ is a 5-cocycle mod 2 that restricts to $c_1$ as a cochain. So $c_1/2$ is a restriction: every obstruction to extending it along the mirror vanishes, and $\tilde c/2$ is not a coboundary. It vanishes on $\langle X\rangle$ and $\langle Z\rangle$. This gives the pointed $3\mathrm{Vec}^{\tilde c/2}_{D_8}$, in which the mirror is invertible.

[Original theorem · line 115](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L115) · `ObeliskV6.Bridges.MirrorExtension.mirror_conj, ObeliskV6.Bridges.MirrorExtension.w_cocycle, ObeliskV6.Bridges.MirrorExtension.w_restricts, ObeliskV6.Bridges.MirrorExtension.sq1w_cocycle, ObeliskV6.Bridges.MirrorExtension.leibniz, ObeliskV6.Bridges.MirrorExtension.ct_coc`

### BP-sandwich-15 · The mirror in a fusion 2-category

Cited (Johnson-Freyd--Yu Theorem A; Décoppet--Yu Props.~5.3.4, 5.3.7). Over $A = \mathrm{Vect}$ every simple object is invertible, so the Klein datum takes no non-invertible $D$. The mirror does not preserve $\pi$: $(\mathrm{swap}^*\pi - \pi)/2$ is not a coboundary. The symmetric class $\pi_s = \pi + \mathrm{swap}^*\pi$ is nonzero and extends to $D_8$ as $w \smile x \smile x$. Gauging $\langle X\rangle$ in $2\mathrm{Vec}^{\tilde\pi}_{D_8}$: Lean computes the conditions of Décoppet--Yu's Prop.~5.3.4 from the group data and checks them; the defect and its fusion below are conditional on that proposition and on Prop.~5.3.7. The defect $D$ has $D \Box D = V_{[e]} \boxplus V_{[Z]}$: the mirror squared lands on the unit and on the boundary $\langle Z\rangle$ it exchanges with $\langle X\rangle$.

[Original theorem · line 123](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L123) · `ObeliskV6.Bridges.MirrorTwoCategory.d8X_conditions, ObeliskV6.Bridges.MirrorTwoCategory.d8X_cocycle, ObeliskV6.Bridges.MirrorTwoCategory.mirror_moves_pi, ObeliskV6.Bridges.MirrorTwoCategory.piS_swap, ObeliskV6.Bridges.MirrorTwoCategory.piS_not_coboundary_Q, ObeliskV6.Br`

### BP-sandwich-16 · Linking, refinement and the three boundaries

Stated choice: the words are the surfaces of a $\mathbb{Z}/2$ 1-form symmetry's sandwich, $X$ electric and $Z$ magnetic. $\omega$ gives the linking $\chi$ and its refinement $q(a) = \omega(a,a)$. $\langle X\rangle, \langle Z\rangle, \langle XZ\rangle$ are Lagrangian for $\chi$; only $\langle X\rangle, \langle Z\rangle$ for $q$, $\langle XZ\rangle$ the spin one. The mirror preserves both (the duality), the 3-cycle only $\chi$ (the triality). Cited: Aharony--Seiberg--Tachikawa; Choi--C\'ordova--Hsin--Lam--Shao; Kaidi--Ohmori--Zheng.

[Original theorem · line 133](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L133) · `ObeliskV6.Bridges.OneFormSandwich.q_refines, ObeliskV6.Bridges.OneFormSandwich.chi_lagrangians, ObeliskV6.Bridges.OneFormSandwich.quadratic_lagrangians, ObeliskV6.Bridges.OneFormSandwich.matches_forms, ObeliskV6.Bridges.OneFormSandwich.swap_preserves_both, ObeliskV6.Bri`

### BP-sandwich-17 · The spin boundary is the interior duality

$W(a)^2 = (-1)^{2q(a)}$: $X, Z$ are exterior ($A^2 = +1$), $XZ$ interior ($A^2 = -1$). On the octahedron of ports the duality is real and swaps the $X$, $Z$ pairs; the triality cycles $X \to Z \to Y$ and leaves the real slice. The $3{+}1$ duality surface has no manifold-independent dimension.

[Original theorem · line 141](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L141) · `ObeliskV6.Bridges.SpinBoundary.word_square, ObeliskV6.Bridges.SpinBoundary.traceless_sign, ObeliskV6.Bridges.SpinBoundary.surface_ratio, ObeliskV6.Bridges.SpinBoundary.duality_on_ports, ObeliskV6.Bridges.SpinBoundary.triality_on_ports, ObeliskV6.Bridges.SpinBoundary.tri`

### BP-sandwich-18 · An interior generator and a Lagrangian boundary give a light cone

A traceless generator preserves $H = \kappa F$ exactly when $b\kappa^2 + 2a\kappa - c = 0$, and then $(b\kappa + a)^2 = a^2 + bc$: an interior generator gives $J^2 = -1$. The wedge pairing on 2-forms has signature $(3,3)$ and a Lagrangian response is wedge-self-adjoint. Cited (Rubilar; Itin--Hehl): the interior case gives a Lorentzian conformal structure; the conformal factor is not fixed. $XZ$ is $S$ in $\mathrm{SL}(2,\mathbb{Z})$, the mirror mod 2.

[Original theorem · line 151](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L151) · `ObeliskV6.Bridges.DualityResponse.invariance_iff, ObeliskV6.Bridges.DualityResponse.completion, ObeliskV6.Bridges.DualityResponse.generators_2x2, ObeliskV6.Bridges.DualityResponse.exterior_no_J, ObeliskV6.Bridges.DualityResponse.wedge_signature, ObeliskV6.Bridges.Dualit`

### BP-sandwich-19 · No equivariant merge, a Yang--Baxter map, the braiding $R_4$

Stated choice: the four distinctions as two rails. No commutative merge respects both dualities; meet and join form a Yang--Baxter map losing one distinction; the dihedral quandle braiding is of order 4 with inner group the Klein four of the dualities. Only \emph{is} $\leftrightarrow$ \emph{is not} is a toric fusion symmetry; holonomy round a ring is gauge-invariant.

[Original theorem · line 161](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L161) · `ObeliskV6.Bridges.FourStates.no_equivariant_merge, ObeliskV6.Bridges.FourStates.R_yang_baxter, ObeliskV6.Bridges.FourStates.R_loses_one, ObeliskV6.Bridges.FourStates.B_braid, ObeliskV6.Bridges.FourStates.B_order, ObeliskV6.Bridges.FourStates.hopf_colourings, ObeliskV6.B`

### BP-sandwich-20 · The four states carry the $e$--$m$ linking; the toric code on the unit

The double braiding of the four states is trivial exactly when $\chi = 0$. $q$ is the hyperbolic form with the toric code's spins; the datum takes it as $A$. The mirror acts as $e \leftrightarrow m$, preserving $q$; the twisted $H^3$ and $H^2$ vanish. Cited (Barkeshli--Bonderson--Cheng--Wang; Drinfeld--Gelaki--Nikshych--Ostrik Prop.~2.41): the action fractionalizes uniquely and the metric group is the toric code's.

[Original theorem · line 171](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L171) · `ObeliskV6.Bridges.ToricDatum.monodromy_is_linking, ObeliskV6.Bridges.ToricDatum.toric_metric, ObeliskV6.Bridges.ToricDatum.toricDatum_spec, ObeliskV6.Bridges.ToricAction.rho_preserves_q, ObeliskV6.Bridges.ToricAction.rho_hom, ObeliskV6.Bridges.ToricAction.kernel_eq_imag`

### BP-sandwich-21 · The mirror's two twist defects map onto the Ising duality line

Classical (Bombin 2010; Barkeshli--Jian--Qi 2013); the table is checked against Bombin's eq.~(6). The twisted sector of $e \leftrightarrow m$ has two defects $\sigma_\pm$, $\sigma_\pm^2 = 1 + f$, $\sigma_\pm\sigma_\mp = e + m$; as fusion rings, the six labels form $\mathrm{Ising} \boxtimes \mathrm{Vec}(\mathbb{Z}/2)$, $d_\sigma = \sqrt2$. Forgetting the $\mathbb{Z}/2$ label is a fusion-ring map onto Ising sending $\sigma_\pm$ to the duality line, so $\cos^2 = 1/2 = 1/d_\sigma^2$ is on the Kramers--Wannier line. Cited (Barkeshli--Bonderson--Cheng--Wang \S XI.I.2): gauging the mirror gives $\mathrm{Ising} \boxtimes \overline{\mathrm{Ising}}$ for one sign of the defects' Frobenius--Schur indicator and $SU(2)_2 \boxtimes \overline{SU(2)_2}$ for the other.

[Original theorem · line 179](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L179) · `ObeliskV6.Bridges.TwistDefects.twist_is_bombin, ObeliskV6.Bridges.TwistDefects.twist_is_ising_times_vec2, ObeliskV6.Bridges.TwistDefects.four_classes_split, ObeliskV6.Bridges.TwistDefects.twist_dim, ObeliskV6.Bridges.TwistDefects.twist_rung, ObeliskV6.Bridges.TwistIsing`

### BP-sandwich-22 · Brown's degree-4 comparison theorem and unconditional $H^4(Q_8 \times \mathbb{Z}/2; \mathbb{Q}/\mathbb{Z})$

For every finite group, a bar $4$-cocycle over $\mathbb{Q}/\mathbb{Z}$ whose pullback along a chain map from a free resolution is a coboundary is a coboundary on the bar complex (proved via explicit inverse chain map $\psi$ and contracting homotopy $h$, with no citation). On $G = Q_8 \times \mathbb{Z}/2$, kernel-checking the explicit free resolution proves unconditionally that $H^4(G; \mathbb{Q}/\mathbb{Z})$ is spanned by $\omega$, $[x \smile a^3]/2$, and $[y \smile a^3]/2$, that every class trivial on $\langle i\rangle \times \mathbb{Z}/2$ and $\langle j\rangle \times \mathbb{Z}/2$ is $0$ or $\omega$, and that the wall-slant pairing forces $\omega$ or $0$.

[Original theorem · line 189](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L189) · `ObeliskV6.Bridges.ComparisonTheorem.comparisonH4, ObeliskV6.Bridges.ComparisonTheorem.spanned_by_three, ObeliskV6.Bridges.ComparisonTheorem.only_blind, ObeliskV6.Bridges.ComparisonTheorem.forced_twist, ObeliskV6.Bridges.ComparisonTheorem.forced_zero`

### BP-sandwich-23 · Exact degree-3 abelian-blind cohomology $\amalg^3(Q_8 \times \mathbb{Z}/2) = (\mathbb{Z}/2)^3$

Unconditionally (proving the degree-3 comparison theorem directly from $\psi$ and $h$), a $3$-cocycle on $Q_8 \times \mathbb{Z}/2$ over $\mathbb{Q}/\mathbb{Z}$ is a coboundary on every abelian subgroup if and only if it is trivial on $\langle i\rangle \times \mathbb{Z}/2$, if and only if it lies in the $(\mathbb{Z}/2)^3$ span of $[xxy]/2$, $[xaa]/2$, and $[yaa]/2$.

[Original theorem · line 197](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L197) · `ObeliskV6.Bridges.QuaternionShaExact.comparison_three, ObeliskV6.Bridges.QuaternionShaExact.sha_three_exact`

### BP-sandwich-24 · Explicit degree-6 essential cocycle at $n = 3$

On $K = (\mathbb{Z}/2)^3$, the explicit $6$-cochain $\tilde y / 2$ built from $y = \det[x; x^2; x^3] \pmod 2$ is a $\mathbb{Q}/\mathbb{Z}$ $6$-cocycle, is not a coboundary (witnessed by a $351$-tuple mod-$2$ $7$-cycle), and restricts to a coboundary on every proper subgroup of $K$.

[Original theorem · line 205](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L205) · `ObeliskV6.Bridges.LadderSix.cocycle, ObeliskV6.Bridges.LadderSix.not_coboundary, ObeliskV6.Bridges.LadderSix.vanishes_on_proper`

### BP-sandwich-25 · Swap-extended partition sum, $4+1\mathrm{D}$ abelian-blind twist, and forced sandwich labellings

On $G_t = (Q_8 \times \mathbb{Z}/2) \rtimes \langle s\rangle$, the closed-manifold partition sum on $(S^3/Q_8 \# S^3/Q_8) \times S^1$ drops from $52$ untwisted to $19$ across all eight extensions of $\omega$, with $37$ unobstructed and $17$ obstructed subgroups among all $54$. On $Q_8 \times \mathbb{Z}/8$, $\omega_5$ pairs to $1/2$ on the $\mathrm{Tor}_1$ $5$-cycle while vanishing on every abelian subgroup. Every finite surface, defect, quandle, series--parallel Kramers--Wannier, and shared-seed join labelling in the audit is uniquely forced up to its stated finite symmetry.

[Original theorem · line 213](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L213) · `ObeliskV6.Bridges.SwapPartition.thirtytwoZ_split, ObeliskV6.Bridges.SwapPartition.partition_Gt, ObeliskV6.Bridges.SwapGappedBoundaries.classification, ObeliskV6.Bridges.SwapGappedBoundaries.six_classes, ObeliskV6.Bridges.QuaternionFiveClass.om5_nonzero, ObeliskV6.Bridge`

### BP-sandwich-26 · All-size Ising pairing, $D_8$ gapped boundaries, $\mathbb{F}_{11}(t)$ dictionary, and $2^n - 2$ ladder

Across every endpoint count $2m$, the Ising pairing realization has Gram rank $2^{m-1}$, planar completeness modulo $f_3$, four-cell selection $1 < d < \varphi$ excluding $d = 3/2$, positive-definite real $\sqrt{2}$ interval Grams, and an all-size adaptive operational representation. On $(D_8, \tilde\pi)$, all $14$ minimal $(H,\psi)$ gapped boundaries join to Majorana transport and Klein flux probes, $2\cdot 4^2 \equiv -1 \pmod{11}$ fires `same_auto` on $\mathbb{F}_{11}(t)$, and the $2^n - 2$ ladder tower closes unconditionally via Bockstein, Quillen, and $\mathrm{Sq}^1$.

[Original theorem · line 221](file:///Users/will/Developer/obelisk-v7/blueprint/src/sandwich.tex#L221) · `ObeliskV6.Bridges.PairingIsingGram.pairingGram_eq_loop_power, ObeliskV6.Bridges.PairingIsingRank.gramEquivalent_iff_realize_eq, ObeliskV6.Bridges.PairingPlanarCompleteness.kernel_iff_planar_ideal, ObeliskV6.Bridges.PairingIsingBraid.local_f3_zero, ObeliskV6.Bridges.Pair`

