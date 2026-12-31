# 03 · Exact reversible memory for a noisy receipt with a later genuine reply

## A common executable language

Use a certified stable source of a sign $s\in\{+,-\}$. There are $m$ possible historical commands $j$ independent of this sign in the sense of **full Cartesian support**. No prior is needed for correctness. A protected first service delivers a letter $(s,j)$ on a genuine execution. The controller does not know $s$ before this service. Then $L\ge1$ later opportunities each execute the same physical comparison, with the same source, yielding $s$ alone. Commands are fixed after capture and never re-supply $j$. A common loss may replace any letter, followed by arbitrary junk. At the deadline reject every failed run, otherwise recover $(s,j)$ sharply and return the independent $b$-dimensional payload intact, with arbitrary reference. Repeated sign copies therefore suffice for exact chronological reconstruction on success.

At each of the $L$ intermediate cuts after first capture and before the last reply, allow a **terminal** sign test with worst error $e\in[0,1/2]$ for every sign, command and payload state. The same test works at all these cuts. No announcement that a different receiver should be loaded, no intermediate release on the continuing branch and no repeated measurement of one unknown state. The question at the end is a separate declared terminal test. The controller has one map per physical letter, no supplied date. Report clocking burden through the common loss requirement. Under this convention repeated comparisons really cost opportunities. When repeats are optional, the minimum for borrowing is one later opportunity. With none, full retention is forced.

For a concrete implementation take either twin in Chapter 01. Set $m=2$. For the first command choose the echo with middle and launch $(16,32)$ or $(32,16)$ and use reader 1 at rank six or 64 at rank eight. Both produce the **same** frame bit on each honest bank. Bind the issued order to this reply at the actual receipt input. Each later call uses $(16,32)$ on the same installed frame. Native tests verify these orders and the differences after restoration. One such service consumes $(1+L)3r$ turn positions before any separate inverse work, plus the launches, cancellations, XORs, reader, initial order binding and the failure monitor. Calibration is separately charged in Chapter 01. General $m$ is the abstract common-response experiment, requiring $m$ actually allowed historical names.

This interface distinguishes command identity, source and payment. If a successful-looking bypass can deliver the same first letter and later replies, it defeats sharp authentication. If the source can change after capture to yield a common continuation for both signs for every command, the price of each intermediate layer rises to at least $2mb$ by that suffix. The validity monitor, stability and opportunities are explicit. A value-only copy that returns the expected bit does not prove them. A successful call need not test physical identity again unless that is required in the legal protocol.

## Theorem 18.3 · All sign errors and payload sizes

The minimum closed dimension in either model has the form
$$
                         D=b+L d+2mb .
$$
Initial payload, intermediate widths and terminal cost follow by the common loss argument of [02](02-borrow.md). For one sign every pair of historical names must be orthogonal by the common remaining replies. Thus at an intermediate layer two lists of $m$ orthogonal $b$-spaces must admit a single sign test. A mixed seed of rank at least two costs at least $2mb$ already on one list, by common continuation and distinguishability of a payload basis. In the classical case nontrivial randomization in the initial ancillary state similarly costs support. Here the blank is a clean unknown payload with independent fixed ancilla, reversible dynamics and no fresh coins on the continuing path.

**Classical.** For $e<1/2$ the minimum is $d=2mb$. Distinct signs cannot share a point and still meet the two worst-case inequalities for a deterministic blank. For $e=1/2$, $d=mb$ by ignoring the sign until the final reply. A final coin is allowed. A permanently stored random selector is counted.

**Quantum.** Define $N=2m$. For $1\le h\le mb$ let
$$
 A(N,b,h)=\max\lambda_{\min}\left(\sum_{i=1}^N P_i\right)
$$
over orthogonal projections on $\mathbb C^h$ of ranks at most $b$ (different $P_i$ need not be mutually orthogonal). Then
$$
 d=2mb-\max\big(\{0\}\cup\{h\le mb:e A(N,b,h)\ge1\}\big).
$$
The following **rational terminating recurrence** removes the matrix optimization. If $h\le b$ return $N$. Otherwise put $c=h-b$ and $k=Nc$.
$$
 A(N,b,h)=
 \begin{cases}
 N-1& k\le h,\\
 N-\dfrac{a}{a-1},\quad a=A(N,c,k-h)&h<k<2h,\\
 Nb/h& k\ge2h .
 \end{cases}
$$
All variables are integers except the resulting scalar. The middle case strictly reduces $h$. In particular for $b=1$ the answer is $d=\lceil 2m(1-e)\rceil$. For arbitrary $b$ the trace bound alone can fail. For example $m=2,b=3,e=1/6$ gives $d=12$, while trace alone allows ten. Every positive saving needs $e\ge1/(2m)$, at which point an entire payload can be saved.

### Proof of the projection reduction

Let $H_+,H_-$ denote the two $mb$-spaces, each with a decomposition by command. Saving $h$ requires a common $h$-space. On that common space the two wrong effects sum to identity. Write their eigenvalues in the same order of eigenvectors as $\lambda_i,1-\lambda_i$. For each side the compression of its wrong effect on the full $mb$-space has diagonal command blocks at most $eI$. Its ordered eigenvalues dominate those of its common compression by the min-max principle. Keep only its first $h$ eigenvectors, decreasing their eigenvalues to exactly those of the common compression. This can only decrease every command block. Permute the second list back to the same joint coordinate order. We obtain two isometries $U_\pm:\mathbb C^h\to\mathbb C^{mb}$ and diagonal $Q_++Q_-=I_h$ with
$$
       (U_s Q_s U_s^*)_{jj}\le e I_b .
$$
This truncation is essential. Simply pinching onto the common space need not decrease errors on the command blocks.

Let $R_{sj}$ be column block $j$ of $Q_s^{1/2}U_s^*$. Then $X_{sj}=R_{sj}R_{sj}^*$ have rank at most $b$, norm at most $e$, and sum to identity. Their support projections give the stated necessity. Conversely for projections with $S=\sum P_i\ge I/e$, use $X_i=S^{-1/2}P_iS^{-1/2}$. These sum to identity and have the required rank and norm. Factor each as $R_i R_i^*$ with $b$ columns and concatenate in two equal groups. Their positive row Grams are $Q_s$ summing to identity. Polar decomposition and completion on the zero directions give $R_s=Q_s^{1/2}U_s^*$. Identify precisely the two copies $U_s\mathbb C^h$ in one ambient space, making their complements orthogonal. On the common space use $Q_s$ for the wrong effects, which are complementary. On each exclusive space recognize that sign sharply. Each command error is at most $e$ on the full payload.

Repeat that same encoding in each live layer. Each initial receipt gate sends the blank payload to its specified isometric image. On each intermediate reply map the **entire one-sign list** forward into its next copy. On the last reply that same gate sends its list to the corresponding orthogonal final blocks by the inverse payload identifications. The same-letter construction of Chapter 02 combines these rules into one unitary per symbol. The terminal decoder is exact on all payload matrix units. Failure uses identity. Thus the dimensions are simultaneous and no flag has been supplied. Different sign replies may send a shared vector to distinct final states precisely because the later input is physically different.

A POVM suffices for the interrupt. Even a projective test on the whole charged register is possible when the same effect is needed at each intermediate layer separately. Diagonalize that effect in the repeated encoding. For each eigenvalue $p$ use the $L$ copies of its eigenvector and one spare direction in the terminal layer ($2mb\ge d$). Choose a projection with diagonal $p$ on those $L$ directions. Explicitly give $\lfloor Lp\rfloor$ Fourier modes eigenvalue one and mix the next mode with the spare direction by squared amplitude $Lp-\lfloor Lp\rfloor$ when nonzero. Fourier flatness gives the required diagonal. Different modes here refer to the copy index at a fixed eigenvector. This changes no continuing state before an interrupt. A permanently exported outcome that must also survive would be a new obligation.

### Proof of the recurrence

For $h>b$ enlarge every projection to rank $b$ and take complements. We must minimize the norm $\gamma$ of the sum of $N$ rank-$c$ projections in dimension $h$. If $Nc\le h$ disjoint ranges give the optimum one. If $Nc>h$, concatenate their orthonormal column frames into $Y$ of size $h\times k$. Then $\gamma=\|Y^*Y\|$.

For $h<k<2h$ take a $(k-h)$-space in $\ker Y$ with projection $J$. Since $I-J\ge Y^*Y/\gamma$, every diagonal $c$-block of $J$ is bounded by $(1-1/\gamma)I$. Conversely, given such a projection $J$, project each coordinate block onto $I-J$. Its Gram is at least $I/\gamma$. Normalize the projected columns separately within each block. The resulting sum of range projections is at most $\gamma I$ on the $h$-space, since the unnormalized column outer products sum to identity there. Existence of $J$ with this diagonal bound is exactly the positive decomposition used above, now with $N$ blocks of $c$ columns in dimension $k-h$. Hence $1-1/\gamma\ge1/a$, with equality attainable. Here $a>1$ since the trial frames exist with finite norm. Also $k-h<Nc/2$, so recursive arguments stay in the stated range.

For $k\ge2h$ write $\beta=k/h$. We have $2\le\beta\le N-2$ by $h\le mb$. The trace bound $\gamma\ge\beta$ is sharp. Here is a constructive frame argument. Fill rows in order to squared mass $\beta$ using unit columns on single rows. For remaining fraction $0<x<1$ use two columns with entries $\sqrt{x/2},\pm\sqrt{1-x/2}$ on this row and the next. The next row can absorb $2-x$, and the last row needs no spill since total mass is integral. Rows are orthogonal. Each touches consecutive columns, at most $N$ of them. Without a previous spill this is at most $\lfloor\beta\rfloor+2$. With one, it is at most $2+\lfloor\beta\rfloor-1+2$, sufficient since nonintegral $\beta<N-2$. Integral $\beta$ needs no spills. Color columns cyclically by $N$ colors. Each color has exactly $c$ disjointly supported unit columns. The resulting projections sum to $\beta I$. This proves the rational recurrence without a convergence hypothesis. The construction is a direct use of the two-row unit-norm frame method often called spectral tetris.

[Exact implementation](price.py) checks the recursion, rational diagonal constraints, recursive constructions and explicit small witnesses. This is a receiver and interaction price, not an identification of gate count with Hilbert dimension. The nonsharp reader and coherent controlled preparations are additional operations beyond native binary comparison.
