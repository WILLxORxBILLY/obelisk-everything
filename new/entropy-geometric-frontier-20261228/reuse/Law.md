# What one apparatus can answer

[Packet theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72909559/new/joint-acquisition-frontier/Receipt.md) · [Lean scope](lean/Lean.md) · [Operational inputs](Access.md) · [Exact checks](panel.py)

## 1. The audit and equality law

On a record cell let $u_i$ be positive conditional probabilities. The old matched row is $\sum_i\sqrt{u_i}|i,i\rangle$. Index two is an inaccessible orthogonal reference. A fixed live-only isometry produces a returned live label and an apparatus with measured sectors $y$. Keep all registers in the comparison. A finite POVM can be modeled by appending the sector index with amplitudes given by square roots of the effects. This preserves all inner products, and requires no native assertion that the dilation can be built.

Let $p_{iy}$ be the measured channel and $e_{iy}$ the apparatus vector for sector $y$ **and** successful basis return to $i$. The protected index makes the matched compression diagonal on the old record cells. The entry for survival is $F=\sum_y\|\sum_i u_i e_{iy}\|^2$. Set $a_{iy}=\sqrt{p_{iy}}$ and $v_{iy}=e_{iy}/a_{iy}$ on positive entries, zero otherwise. Then
$$
 F\le F_*=\sum_y\left(\sum_i u_i a_{iy}\right)^2.
$$
In each sector, with $w_i=u_i a_{iy}$, the exact shortfall is
$$
   (\sum_i w_i)\sum_i w_i(1-\|v_{iy}\|^2)
       +\tfrac12\sum_{i,j}w_iw_j\|v_{iy}-v_{jy}\|^2 .
$$
Expansion proves the identity. Equality means perfect live return and a common normalized direction, phase included, within each occupied cell-sector. These directions can differ between cells. The single map $|i\rangle\mapsto|i\rangle\sum_y a_{iy}|y\rangle$ attains the bound everywhere. For uniform $N$ labels substitute the posterior $\mu_y$ to obtain $NF_*=E_Y(\sum_i\sqrt{\mu_Y(i)})^2$. Extra information in an apparatus can strictly reduce the return even when the published accuracy is unchanged.

For a binary truth $s_i$ and worst-input error $e\in[0,1/2]$, the overlap of the two square-root rows is at most $\alpha=2\sqrt{e(1-e)}$ on opposite truths and one otherwise. Write each row as a unit vector in the first quadrant. The closest allowed angles on opposite sides occur at the two error limits. Thus with $T$ the true sign, $P$ the record projection, the least leakage is
$$
      (1-\alpha)\,PT(I-P)TP/2 .
$$
This verifies the shared proof. On a mixed cell, equality forces the two boundary rows and the sector equality above. On a pure cell identical rows consistent with the accuracy suffice. A branchwise or average correctness promise cannot silently replace the per-input constraint. The apparatus must report the sign. A tag that can be read only by consulting the original label falls outside this theorem.

## 2. One unknown choice versus a reusable answer

Consider $N=2^k$ uniform labels, one matched cell. Define
$$
  R_N(d)=\frac{(\sqrt{1-d}+\sqrt{(N-1)d})^2}{N},
      \qquad d_P=2(1-1/N)e .
$$
The sharp survival curves below hold in the unrestricted isometric response model. Leakage is one minus survival.

* **One choice after acquisition.** The decoder receives only the apparatus. Require any one binary predicate on demand, worst-input error $e$. Allow a different measurement for each question. The maximum is $R_N(d_P)$.
* **One jointly legal answer.** The receipt must provide one estimated label on which every predicate can be evaluated consistently. Demand the same error for each predicate. The maximum is $R_N(e)$. Merely requiring a complete estimate with probability of any error at most $e$ gives the same curve.
* **Only the parity family** on these labels, including every nonzero linear function. Both requirements give $R_N(d_P)$. Asking for exact simultaneous correctness of the whole family with probability $1-e$ instead gives $R_N(e)$.

For $N>2$ and $0<e\le1/2$ the first and second curves are strictly separated. At $e=1/2$ a fair bit can serve any separate question, while an arbitrary answer table consistent with a label must sometimes name the right one. The hypothesis about legal outputs matters. The decoder is allowed no new source call or alternative address marking.

**Joint proof.** Singleton tests at the true input force estimate error at most $e$. For only parities, averaging all nonconstant parities gives $d_P$ since each wrong estimate fails exactly $N/2$ tests. Given any error bound $d\le1-1/N$, apply the posterior inequality of §1 with just the guessed label visible. At each output with conditional error $q$, Cauchy on its $N-1$ rivals gives $F\le E R_N(q)$. Concavity and monotonicity up to $1-1/N$ give $R_N(d)$. Equality is attained by reporting the true label with probability $1-d$ and each rival with probability $d/(N-1)$, using square-root amplitudes. This common transcript can subsequently answer any number of questions about its estimate.

## 3. Even incompatible measurements cannot improve the parity curve

For each input, align the returned live basis by a permutation placing that label in slot zero, leaving the apparatus alone. Call the resulting unit vector $v_i$. This is an analytic identification only. Then $F\le\|\sum_i v_i/N\|^2$. The apparatus decoder for parity $a$ is a Hermitian contraction $A_a$ with pointwise signed expectation at least $1-2e$. Set
$$
      w_b=N^{-1}\sum_i(-1)^{b\cdot i}v_i,\qquad t_b=\|w_b\|.
$$
Parseval gives $\sum t_b^2=1$. Averaging the signed expectation yields
$$
  1-2e\le\sum_b\operatorname{Re}\langle w_b,A_a w_{a+b}\rangle
       \le\sum_b t_b t_{a+b}.
$$
In fact this gives an exact finite optimization for **any subset of parity requests with individual error budgets**. Maximize $t_0^2$ with the stated inequalities, $t\ge0$ and unit length. To attain it append $\sum_b(-1)^{b\cdot i}t_b|b\rangle$ on input $i$. One Walsh readout guesses a label. Its parity statistics are precisely the autocorrelations by character orthogonality. All parities can be read together. For the full family use the joint proof to obtain the claimed bound.

**All predicates, one later choice.** Use the symmetric square-root vectors of §2 at $d=d_P$. They have common off-diagonal inner product $c$. For a predicate with nonempty parts of sizes $a,b$, take the two class averages. Their squared norms are $\gamma_j=c+(1-c)/j$, $j=a,b$, and their mutual dot is $c$. Centered deviations in each class are orthogonal to both means and to the opposite deviations. Read these deviation subspaces correctly. In the remaining plane realize the two means as
$$
     (\sqrt{\gamma_a-s},\sqrt s),\qquad
     (\sqrt s,\sqrt{\gamma_b-s}).
$$
There is a common $0\le s\le e$ giving dot $c$. In fact $c\ge e$ since writing the large amplitude as $A$ and small one as $B=\sqrt{2e/N}$ gives $c=2AB+(N-2)B^2\ge NB^2$. At $s=0$ the dot is zero. At $s=e$ it is minimized for $a=b$ by convexity in $j$ of $\sqrt{c-e+(1-c)/j}$ (differentiate twice). In that balanced case direct substitution gives $c$. Continuity proves existence. Consequently the means admit the displayed isometric placement and coordinate measurement makes error exactly $s$ on each member. Use continuity or a fair coin at the degenerate endpoint. This proves optimality even for all Boolean predicates. The measurement plane can depend on the requested split. Nothing guarantees a common record of all their answers.

At interior joint equality every posterior has one large and $N-1$ equal small probabilities by strict concavity and Cauchy. Uniform input then forces uniform outputs. The square-root rows span $N$ dimensions. For a common estimate with error at most $d$, its mutual information is at least $\log_2N-h_2(d)-d\log_2(N-1)$ by conditioning on the error indicator. Equality holds for this channel. This information, the rank of the pure apparatus, and the $\log_2 N$ classical bits needed to name its estimate are different quantities.
