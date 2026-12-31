# 01 · The noisy common receipt is cheaper than a sharp one

**Theorem 16.1.** Keep [15 §§15.2–3](../report-15/03-joint.md). The minimum quantum dimension is in
$$
                 \{6r:174\le r\le182,\ r\text{ integral}\}.
$$
This removes both endpoints of the former 720–1,152 interval. In particular the sharp-site optimum 1,152 fails as a converse even at joint error $2/11$. The classical price remains 2,688. The exact quantum integer remains unresolved.

Start in a known phase with a single possibly mixed blank. The receipt alphabet is off and 63 sites. Every binding is possible at entry, followed by identical genuine unmarked advances. A single nonzero mark may instead arrive during service, at most one in total. The step gives no age or phase. Require phase without error forever, and one simultaneous verdict for site-or-off and completion at any stop through 36 with success at least $9/11$. Completion starts on step six. No intermediate read or external branch, no input history to the decoder. The gate for each actual letter is a fixed unitary. A final POVM is permitted.

The sharp phase splits the reachable spans into six orthogonal spaces. Common unmarked advance sends each into the next, hence onto by the dimension cycle. Unreachable vectors can be removed, extending restrictions of other legal letters by isometries on their required domains. On phase zero write $U$ for the return, $\rho_j=U^j\rho_0 U^{-j}$ for $j=0,\ldots,6$, fixing one delivered word per receipt at entry. Let $A,B$ be that receipt's unfinished and finished effects. We use only
$$
 A,B\ge0,\quad A+B\le I,\qquad
 \operatorname{tr} A\rho_0\ge9/11,\quad
 \operatorname{tr} B\rho_j\ge9/11\quad(1\le j\le6).
$$
There is no assumption that different receipts have orthogonal supports. The sum of these effect pairs over all receipts is identity in the return sector.

## Construction in 182 dimensions per phase

Identify the labels with six-bit strings, off with zero. On the three frequency spaces keep respectively the first $m=(64,64,54)$ Walsh characters $\chi_r(i)=(-1)^{r\cdot i}$. Let $v=(-6468,-6120,4207)$, $N=\sum_l64v_l^2/m_l$. At entry off, every retained component $(l,r)$ has amplitude $8v_l/(m_l\sqrt N)$. Bind label $i$ by multiplying by $\chi_r(i)$. Advance the phase and only on wrap multiply component $l$ by
$$
 z_l=\frac{10000+i h_l}{10000-i h_l},\qquad h=(0,3562,-13013)
$$
where $i$ in this expression is the imaginary unit. The two actions commute. Use the same rule on a late mark and do nothing on a blank tap. There is no first-arrival detector.

For the single terminal read use the isometry into three coordinates per candidate label given by the retained columns of the normalized Walsh transform. The amplitude at XOR offset $u$ from the truth, after $j$ wraps, is
$$
 y_l(u,j)=\frac{v_l z_l^j}{m_l\sqrt N}\sum_{r<m_l}\chi_r(u).
$$
In that triple use the row $w=(5007+2771i,1699+5140i,-5046-3690i)$ normalized by its Euclidean norm for unfinished. The orthogonal complement reports finished. Equivalently pull these projections back through the isometry to a single POVM on 182 dimensions. The read adds no persistent flag. It does not release the intermediate candidate.

Correct probability is $|w y(0,0)|^2/\|w\|^2$ before a lap and $\|y(0,j)\|^2-|w y(0,j)|^2/\|w\|^2$ thereafter. The seven floors in billionths are
$$
819507874,\ 819497894,\ 819499628,\ 819478055,\ 819572727,\ 819526823,\ 819604548.
$$
[Exact fractions](certificates/clock.json) cover every offset, including errors, at every wrap. [clock.py](clock.py) checks normalization, orthogonality and all inequalities. These rational parameters came from varying the frequencies, the initial amplitudes, the terminal row and the retained character counts. Optimality of that search is unnecessary. Ten missing characters from **one** frequency permit a saving unavailable from treating every frequency as a separate copy of the whole label.

## Converse by traces through degree four

We prove $\operatorname{tr}(A+B)>173/64$ for every label. If smaller, append fresh zero-weight coordinates and positive diagonal effects to reach equality for the purpose of this one-label test. This relaxes the experiment. Put $a=\operatorname{tr}A$, $b=173/64-a$. Both lie between $9/11$ and $173/64-9/11<2$. Every letter in
$$ X=(\rho_0,\ldots,\rho_6,A,B) $$
is a positive contraction of trace below two. For every word use the real part of its trace, denoted $[\,\cdot\,]$. Each unknown is bounded in absolute value by two by the trace-norm inequality. Cyclic permutations and reversal agree. Up through length three all permutations agree. Words of states can be shifted together in time by conjugation, when all times stay in range. [cones.py](cones.py) imposes that last simplification only through degree three.

Here is the dictionary for checking every sign in the certificate. For a trace interval write $l_i,u_i$ for the lower and upper bounds for $[X_i]$, equal to one for states. Indices inside brackets stand for letters.

* Pair moments are nonnegative. $[iA]+[iB]\le u_i$. The scores give the seven constraints above. For $j>0$, trace distance between $\rho_0,\rho_j$ is at least $7/11$ by the unfinished test. Thus $[0j]\le 1-(7/11)^2$ by the trace-distance/fidelity inequality and the Hilbert–Schmidt norm bound by trace norm.
* $[ii]\le\lfloor u_i\rfloor+(u_i-\lfloor u_i\rfloor)^2$ by filling eigenvalues to one. Also $0\le[ij]-[ijj]\le u_j-[jj]$ since $0\le X_i\le I$.
* The trace of the antisymmetrizer on three tensor factors against $X_i\otimes X_j\otimes X_k$ is nonnegative. Multiply by six. Its identity term is the product of traces, the three transpositions subtract products of one trace and one pair moment, and the cycles give $2[ijk]$. Replacing the positive product by the upper product and the three negative coefficients by lower bounds weakens the inequality. For repeated $h=A,B$ and a state $j$ this gives $2[hhj]-2l_h[hj]+u_h^2-[hh]\ge0$. For three copies it gives $2[hhh]-3l_h[hh]+u_h^3\ge0$.
* The real Gram matrix $([ij])$ is positive. For $V$ a real linear combination of the nine letters, $[X_k V^2]\ge0$ even allowing an identity term in $V$. The upper bound $u_k$ can replace the constant entry. Without an identity term the same positivity applies to $I-X_k$, $I-A-B$ and, when used, $u_A I-A$.
* For positive $D,E$, $[VDVE]=\|D^{1/2}VE^{1/2}\|_2^2\ge0$. The fourth-order tests take $D=X_k,E=A$ or $B$ including the identity term in $V$. Without it they also use $D=I-X_k$ or $E=I-A-B$ with the other factor positive. Finally take the ordinary real Gram of the nine letters and their eighteen right products by $A,B$, with adjoints reversing words. None of these arguments commutes the factors.

**Exact infeasibility test.** The [compressed certificate](certificates/dual.json.gz) covers the possible $a$ by 45 contiguous rational intervals, with $b$ bounded in reverse order. In each interval add scalar inequalities with nonnegative weights and pair each required positive matrix with a supplied matrix $CC^\top$ by trace. Weights and factors are integers in units of $10^{-9}$. The result $c+\sum_w d_w[w]$ would have to be nonnegative. In every interval
$$
                    c+2\sum_w |d_w|<0 .
$$
Even the least negative of these exact upper bounds is below $-2161/10^9$. Thus no trace realization in any finite dimension can satisfy the supposed bound. This uses the small nonzero residual coefficients explicitly. It needs no flat-extension assumption, numerical sign test or solver trust. Run [the checker](cones.py) directly with Python. [finddual.py](finddual.py) is optional search code using Clarabel with argument 173/64.

Summing the strict inequalities over the 64 labels forces return dimension at least 174. Multiplication by six here is a consequence of the exact phase requirement. The trace constraints treated the labels separately for a lower bound and therefore lost simultaneous inter-label relations. Failure of this relaxation to decide another integer would not prove an attainable carrier. The reported upper bound explicitly solves the simultaneous transport problem.
