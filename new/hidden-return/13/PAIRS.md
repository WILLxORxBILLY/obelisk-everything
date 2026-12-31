# Appendix B · All the extra step readings

## B1 · The exact observable region

Use [§1](REPORT-13.md)'s coordinates. Supply $k,c,d,a,f,g,j$, optionally any of $b,e,i$. Put
$$
 s=1+(a-d+f-j)/2,\quad \delta=s-k,\quad
 t=\delta/2+(c-g)/4.
$$
**Theorem 13.4.** Assume $0<t<1/4$ and $\delta=2t^2$. The following tests decide finite realization. Require $p=1/t$ integral, $s=t$, and put
$$
 b_0=(f+j)/2,\quad u=2t(1-t),\quad v=a-2t+1,\quad
 n=\lfloor(p-1)/2\rfloor,\quad m=p-1-n .
$$
Require $|b_0|\le (p\bmod 2)t^2$ and all specified entries to agree with
$$
\begin{aligned}
 k&=t-2t^2,& b&=b_0,& c&=(p-2)b_0+u,\\
 d&=(1-2t)^2-v,& a&=2t-1+v,& e&=1-4t+4h,\\
 f&=b_0-u-v,& g&=(p-2)b_0-u,& j&=b_0+u+v,\\
 i&=(p-2)b_0+2t(1-3t)+4h .
\end{aligned}
$$
Either $e$ or $i$ fixes $h$. Use zero if both are absent. The final two tests are
$$
 0\le h\le t^2,\qquad
 0\le v\le v_*-2(p-3)h,\qquad v_*=1-3t+2t^2-2nm t^2 .
$$
The **minimum wait order** on success is $p$ for odd $p$ with $h=0$, and $2p$ otherwise. This includes every combination of the two added readings on the equality surface of [Report 12](../12/RECIPROCAL.md). [Constructor](pairs.py).

<!-- page -->

## B2 · What is already forced

Write $b=b_0$. Use uniform phase, and orient each word to make C's mean nonnegative. Define
$$
 D_i=(1-C_i)/2,\quad N_i=(A_i+A_{i+1})/2,\quad
 \ell_i=N_i+(B_{i+1}-B_i)/2.
$$
Here D marks a slot, unrelated to the operator in Appendix C. The signed count $N_i$ may be negative. We use [12 B1–4](../12/RECIPROCAL.md). For clarity the key equality is obtained by putting $x=\bar D$ on a word. The contribution to $\delta-4t\,E[(\ell^2-\ell C)/2]+2t^2$ is the mean of
$$
 (1-2t)\ell^2-(1-2x)\ell+2t\ell C+2t^2 .
$$
Indeed $E\ell^2=s$ and $E[\bar\ell\bar C]=k$. Minimizing the five integer choices separately in the two columns gives at least $2(x-t)^2$ for $x<2t$ and at least $2t^2$ otherwise. At equality every word has $x=t$, $\ell=D$, $\bar A=t$. The all-date equation gives $E A_iD_j=t^2$ and hence $E N_iD_j=t^2$ for every pair.

The two consecutive window inequality of 12 B3 gives $(lt-1)((l+1)t-1)\ge0$ for every integer $l\ge1$. Taking $l=\lfloor1/t\rfloor$ proves integrality. Each length is a multiple of $p$, and the parity of its A sum forces a multiple of $2p$ for even $p$. The even window inequality of B4 gives $|b|\le(lt-1)^2$ for even $l$. Use the nearest even $l$ to $p$. Expansion against the two A endpoints gives $f,j,d$ of B1. Since $E|N|\ge E N=t$, we have $v\ge0$.

<!-- page -->

## B3 · Measuring an adjacent pair

Put $d_j=E D_iD_{i+j}$, $w_j=E B_{i+j}D_i$ and $h=d_1$. Multiplying $\ell=D$ by the B endpoints and using B2 gives
$$
 w_0=b-u/2,\quad w_1=b+u/2,\quad
 w_{j+1}-w_j=2d_j-2t^2.
$$
The differences are even in $j$, so $w_j+w_{1-j}=2b$. Averaging over one common period yields $E B=pb$. Thus $c,g$ are forced. Since $w_{-1}=w_0-2h+2t^2$ and $E[BC']=E B-2w_{-1}$ we get the row $i$. The row $e$ follows by expanding $CC'$. Moreover
$$
 2t(1-t)=w_1-w_0=E[B_i(D_{i-1}-D_i)]
 \le E|D_{i-1}-D_i|=2(t-h).
$$
This proves the entire horizontal bound.

**A compulsory pair of runs.** Let $U,V$ sum D and N over any $p$ consecutive edges starting at $l$. They are integers with $U-V=(B_{l+p}-B_l)/2$. Therefore $(U-1)(V-1)\ge0$. Its expectation is $p^2 t^2-2pt+1=0$. Every supported window has $U=1$ or $V=1$.

Take $D_0=D_1=1$. In every such window containing both marks we must have $U=2,V=1$. Consequently
$$ B_{2-p},\ldots,B_0=-1,\qquad B_2,\ldots,B_p=+1.$$
No other mark occurs between $2-p$ and $p-1$ inclusive. The next pair starts at least $2p-1$ later because its negative band cannot intersect the positive one. Apply this on the periodically extended word, including to the next copy of the pair. Thus positive $h$ requires some length at least $2p$, by divisibility.

<!-- page -->

## B4 · The amount left after cancellation

Write $X=AB$ and $G_i=(A_i+B_i-A_{i+1}+B_{i+1})/4$. On a marked edge the spin X stays fixed and $|G|=1/2$. Else it flips. For a negative spin start on an unmarked edge the two A signs are opposite and $G=0$. For a positive start on that edge $G=(B_i+B_{i+1})/2$. These alternatives follow by splitting $\ell=(A-B)/2+(A'+B')/2$ into its two terms. Counting B repeats as in [12 B9](../12/RECIPROCAL.md) gives
$$
 1-2t+2t^2-v/2=t^2+(1-t)/2+E(1-D)|G|.
$$
For counts $P,F$ of marks in the preceding $n$ and following $m$ slots excluding the current one, the nonnegative remainder from 12 B10 is
$$
 S_{n,m}=(1-D)|G|+\binom P2+\binom F2+D(P+F)/2-G(P-F).
$$
At a marked edge use $|G|=1/2$. At other edges use the integer inequality $P\le1+\binom P2$ or its future counterpart. To see the exact cancellation, for $j>0$
$$
 E[G_iD_{i-j}]=(t+b-2jt^2)/2+
                   \sum_{l=1}^{j-1}d_l+d_j/2 .
$$
Use B3 and $E A_iD_j=t^2$. The future version with $-G$ replaces $b$ by $-b$. Summing cancels both binomial terms and the marked correction. Because $n=m$ or $b=0$,
$$
 E S_{n,m}= E S_{m,n}=E(1-D)|G|-nm t^2 .
$$
The previous bound used nonnegativity alone. Adjacent marks prevent this remainder from vanishing.

<!-- page -->

## B5 · A sharp charge per pair

Around the marked edges $0,1$ consider the $2(p-2)$ unmarked edges
$$ i=1+r,\ -r,\qquad 1\le r\le p-2.$$
Different pairs use disjoint edges by B3. On the right $G=g$ is zero or one, and on the left $G=-(1-g)$. Indeed B is constant positive or negative on the respective two endpoints. The spins on the two sides are opposite, since from the pair they have flipped $r-1$ and $r$ times.

On the right the past count is $2,1,0$ as $r<n,r=n,r>n$. Dropping terms involving the future count gives a lower bound since $G\ge0$. The resulting expression is
$$
 T_n(r,g)=
 \begin{cases}
 1-g&r<n,\\
 0&r=n,\\
 g&r>n .
 \end{cases}
$$
The left edge analogously gives $T_m(r,1-g)$. Average over the two choices of widths $(n,m),(m,n)$. Since
$$
 T_l(r,g)+T_l(r,1-g)=1_{\{r\ne l\}},
$$
the sum over $r$ is at least $p-3$ per adjacent pair. No uncharged remainder can be negative. Counting cyclically, B4 now yields
$$ E(1-D)|G|\ \ge\ nm t^2+(p-3)h .$$
Substitution proves the sloped bound in B1. [Lean](proof/Budget.lean) checks the integer window implication, separation of opposite bands, local terms and rational rearrangements. [Rust](checks/audit.rs) independently calculates the doubled slack on every admissible short table through length ten for $5\le p\le L$.

It remains to show that all moments, including every lag, can meet the bound at once. Merely filling the local slots could give the wrong joint law.

<!-- page -->

## B6 · The lower corner at maximum adjacency

At $h=0$ use [12 B5–6 and B11](../12/RECIPROCAL.md). At $h=t^2$ use $p$ units of equal mass, each of length $2p$. First attain $v=0$ and $b=(p\bmod2)t^2$. In this table D and N specify the sets where their value is one. Elsewhere they are zero.

| Parity | Type | D | N | $X_0$ | Units |
|---|---|---|---|---|---|
| Odd | Pair | $0,1$ | $1,p+1$ | $+$ | 2 |
| Odd | Regular | $0,p$ | $j,p+j$ | $(-1)^{j+1}$ | one per $j$ |
| Even | Pair | $0,1$ | $1,p$ | $+$ | 1 |
| Even | Pair | $0,1$ | $0,p+1$ | $-$ | 1 |
| Even | Regular | $0,p$ | $j,p+l$ | $+$ | one per $(l,j)$ |

For odd $p$ take $2\le j\le p-1$. For even $p$ take $l=2,4,\ldots,p-2$ with $j=l-1,l+1$ in that order. Set $A_0=+1$ if $0\in N$ and $-X_0$ otherwise. Flip A except at N, flip X except at D and put $B=AX$, $C=1-2D$.

Both sign recursions close. Each repeat has positive A by the indicated parity of the first repeat and the odd separation of repeats. B starts negative on every row, and rises at D alone, falls at N alone, otherwise holds. This follows from the interleaving of the two lists after deleting common entries. Thus $\ell=D$ and $v=0$. Two units contain one adjacent pair each, so $h=t^2$. The pair rows have staggered spin sums $+2$ or $-2$ according to initial spin. Even regular sums vanish. Odd regular sums are twice the initial spin and cancel in total. Hence $E X=b$.

<!-- page -->

## B7 · All lags, including the alternating mode

In B6 count differences from each D mark to each N mark modulo $2p$ with multiplicity. Every residue occurs twice.

* In odd length parameter $p$, each paired unit contributes $0,1,p,p+1$ and each regular unit contributes $j,p+j$ twice.
* For even $p$ the two paired units together contribute $0,p$ twice and $\pm1,p\pm1$ once. The regular units contribute $j,p+j,l,p+l$ each. Each even $l$ occurs twice. The odd $j$ occur twice except at the two ends, which occur once.

Consequently $E[N_{i+r}D_i]=2/(2p^2)=t^2$ for all $r$. It follows that $z_r=E[A_{i+r}D_i]-t^2$ satisfies $z_{r+1}=-z_r$. This alone leaves an alternating solution at even length.

The alternating sum of $E[A_{i+r}D_i]$ in $r$ is the weighted sum of products of alternating A and D sums divided by $2p$, by cyclic expansion. In the odd case A is $p$-periodic, so its alternating sum vanishes. For even $p$ each paired D sum vanishes. Every regular D alternating sum is two. Its A alternating sum is $2(l-j)$, since the initial A is negative and its alternating correction changes sign immediately after each repeat. The two choices of $j$ cancel. This kills $z$ and verifies the entire cross tail. All remaining coordinates follow by B2–3.

For the upper corner keep paired units unchanged. On a regular row an unmarked edge with negative starting spin takes an opposite pair of A signs. These tiles are disjoint. Group regular units by $X_0$, keeping the order of B6. At tile starts with residue $r=i\bmod p$ satisfying $\lfloor r/2\rfloor$ odd, replace both A entries by those at that tile from the row of reversed rank within the group. Recompute B from X and A.

<!-- page -->

## B8 · Why reversal attains the upper corner

The tile change preserves each group's column distributions, D and X. The split of $\ell$ in B4 still gives D. Thus all AC lags survive. At a regular unmarked positive-spin edge of residue $r$, before replacement $G$ is the sign of $J-r$ with zero at equality. Here $J=j$ in the first half and the odd case, $J=l$ in the second even half. Indeed B is positive from just after the defect through the repeat, then negative. The ordered list of $J$ in each group is nondecreasing and symmetric around $(p+1)/2$ for odd $p$ and $p/2$ for even $p$.

After replacement the group mean of G is unchanged. Its two strict signs cannot coexist there. If the adjoining tile starts carry signs $S,T$, then $G=-(S+T)/2$. Each start is positive on an initial segment of ranks before reversal, by the repeat threshold. Their residues differ by two so exactly one segment is reversed. Two segments facing from opposite ends can overlap or leave a gap, never both. An uncovered fixed slot also precludes both signs. Therefore G has the weak sign of the group mean. For past width $n$ this is nonnegative at $r\le n$ and nonpositive afterwards. The middle even residue has mean zero and G vanishes there. The swapped widths work too. Exactly one mark lies in the two windows at each unmarked regular edge, so all regular remainders vanish.

On paired rows $G_0=-1/2,G_1=1/2$, contributing zero remainder. In the charged ranges the opposite window sees no extra marks. At the two remaining edges $p,p+1$ G vanishes by the table. Thus B5 is exact.

Finally $A^*_i=A_{-i}, C^*_i=C_{-i-1}, B^*_i=-B_{-i}$ preserves the hypotheses, $v,h$ and reverses $b$. Mix the two skew endpoints, then the two heights in each column and the two columns using the same fractional height. This fills the trapezoid, including a collapsed side, with order dividing $2p$. With $h=0$ use the shorter odd construction directly. B2–3 prove minimality.
