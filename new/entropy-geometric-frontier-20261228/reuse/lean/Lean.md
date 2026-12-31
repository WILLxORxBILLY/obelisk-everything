# The formal receipt theorem

[Lean source](Receipt.lean) · [Replay](replay.sh) · [Axiom report](lean.log) · [Shared statement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72909559/new/joint-acquisition-frontier/Receipt.md)

## 1. The comparison checked by Lean

Use finite input labels $i$, record names $c=r(i)$ and orthogonal outcome sectors $j$. Each $u_{ci}$ is nonnegative, vanishes outside cell $c$ and sums to one within that cell. A response table $z_{iaj}$ is the apparatus vector at live output $a$ and reported outcome $j$ on input $i$. Its measured mass is $p_{ij}=\sum_a\|z_{iaj}\|^2$. For binary answers $s_i$, `Response` requires nonnegative normalized rows and $p_{i,s_i}\ge1-\epsilon$ for **every** input. The lower bound needs no independence and even allows tables without orthogonal columns.

The inaccessible matching copy keeps index $i$. On matched input coefficients $b_c$, projection onto the old matched row of cell $c$ in sector $j$ returns
$$
 \sum_i \sqrt{u_{ci}}\ b_{r(i)}\sqrt{u_{r(i)i}}\ z_{iij}
 = b_c\sum_i u_{ci}z_{iij}.
$$
This is `matched_diag`. Only the terms with $a=i$ survive the specified projection. Subtract the summed square norms from $\sum_c|b_c|^2$ to define $L_z(b)$. The result is diagonal by `block_loss`. With $T$ the sign operation $(-1)$ on false and $1$ on true, `sign_loss` derives
$$
 L_T(b)=\sum_c |b_c|^2\left(1-\left(\sum_i u_{ci}\,\operatorname{sign}(s_i)\right)^2\right).
$$
For $0\le\epsilon\le1/2$, `comparison` proves
$$
 L_z(b)\ \ge\ \tfrac12(1-2\sqrt{\epsilon(1-\epsilon)}) L_T(b).
$$
The theorem `attainable` constructs **one** response which satisfies the error contract, preserves the norm for every live input, and attains equality for every matched coefficient vector simultaneously. Its entry at $a=i$ is a fixed unit direction times $\sqrt{1-\epsilon}$ in the correct sector and $\sqrt\epsilon$ in the other, with zero entries elsewhere. Distinct live labels keep the columns orthogonal. Existence assumes a nonzero apparatus direction. No physical operation is issued by a proof of this existential statement.

## 2. A whole transcript in the same calculation

For arbitrary finite outcome laws the affinity is $A(p,q)=\sum_j\sqrt{p_jq_j}$. Theorems `operator_panel` and `operator_panel_sharp` give the exact minimum
$$
 \sum_c |b_c|^2\left(1-\sum_{i,h}u_{ci}u_{ch} A(p_i,p_h)\right).
$$
The triangle inequality in each sector suffices, since $\|z_{iij}\|^2\le p_{ij}$. Aligned square-root columns simultaneously attain the bound for any prescribed normalized rows, as checked by `clean_mass`, `clean_isometry` and `aligned`. For a later conditional outcome, `affinity_chain` proves
$$
 A(p_j f_{jk},q_j g_{jk})=\sum_j\sqrt{p_jq_j}\,A(f_j,g_j).
$$
This covers a specified joint transcript. Its factorization prices visibility even when a later reply depends on the first. The formula grants no right to realize the complete transcript coherently through a more restrictive sequential mechanism.

For the binary bound, write $p,q$ for the plus probabilities of two inputs with opposite signs. With plus first, $p-q\ge1-2\epsilon$. The algebraic identity `gap` is
$$
 A^2+(p-q)^2+\left(\sqrt{p(1-p)}-\sqrt{q(1-q)}\right)^2=1.
$$
Thus $A\le 2\sqrt{\epsilon(1-\epsilon)}$. Same-sign pairs have $A\le1$. Weighting these pair inequalities gives exactly the operator comparison above. Both endpoints are included.

## 3. Scope and reproduction

The quantifier over $b$ is the quadratic-form meaning of the operator order. The proofs use finite arrays, arbitrary normed apparatus directions, real weights and compatible scalar actions, including real and complex Hilbert spaces. Orthogonal direct sums and projection are represented by their explicit coordinate formulas. A physical tensor realization, any dilation of a measurement into these sectors and the authentication of the original input all precede this model. In particular an altered reference would change the first displayed equation.

Run `bash replay.sh` with `MATHLIB` pointing at the pinned prepared checkout and Lean 4.36.0 on the path. The script compiles in scratch with warnings as errors and checks the theorem dependencies for admissions. The stored transcript records the source digest, compiler revision and the ordinary dependencies on propositional extensionality, classical choice and quotient soundness.
