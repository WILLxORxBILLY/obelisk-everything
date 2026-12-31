# 05 · Simultaneous obstruction for arbitrarily many neighbors

The two-residual calculation extends to a family with an arbitrary number of coupled constraints. This gives a second way to obtain the 9/14 threshold, additional shortcuts to the all-size recurrence and a test against extrapolating from pairwise feasibility.

## Theorem 5

Keep $r,p,q$ of Chapter 03. Take one central hub and $j$ neighboring hubs, $2\le j\le r$. Each has degree $r$ and dimension $r-1$. All remaining incident edges are private leaves. The component saves $j+1$ on $(r-1)(j+1)+1$ cases. Put $t=1-(r-1)q$ and $u=t/q$. This prescribed component admits a common readout **if and only if**
$$
 \boxed{\quad u\le\frac4{j+3},
 \qquad\text{equivalently}\qquad
 q\ge\frac{j+3}{(r-1)(j+3)+4}.\quad}
$$
The formula is for the stated diagram. Other diagrams are allowed in Theorem 1.

**Necessity.** Use the Gram representation of Chapter 03. Let $Y$ have the $j$ distinguished end directions projected onto the center as columns. Its Gram $G$ has diagonal at least $p$, and $G\le I$. The center must also serve $r-j$ private leaves. The sum of the $r-j$ largest eigenvalues of $I-YY^*$ is at least $(r-j)p$, whence the smallest eigenvalue of $G$ is at most $g=(r-j)q$. For $j=r$ this holds by rank. Every residual vector outside the center must project onto its own private end leaves with squared norm at least $t$. These residual vectors have Gram $I-G$. Choose one unit vector along each of their projections. The chosen vectors are orthonormal because the banks are disjoint. Summing the attained inner products and applying the trace norm bound gives
$$
 j\sqrt t\ \le\ \operatorname{Tr}\sqrt{I-G}
 \ \le\ \sqrt{1-g}+\sqrt{(j-1)(q-t)}.
$$
For the second inequality the trace of $I-G$ is at most $jq$, and its largest eigenvalue is at least $1-g=(j-1)q+t\ge q$. At fixed sum the remaining square roots have maximum at equal entries. The resulting function decreases in the largest entry above the mean. This proves the bound without assuming symmetry.

Divide by $\sqrt q$ to obtain $j\sqrt u\le\sqrt{j-1+u}+\sqrt{(j-1)(1-u)}$. The right side decreases for $0\le u\le1$ by differentiation, while the left increases. Substitution of $4/(j+3)$ gives equality. No roots introduced by squaring enter the test.

**Sufficiency.** Write $P$ for projection onto the constant line in $j$ dimensions. Choose
$$
 I-G=(1-g)P+\frac{q-t}{j-1}(I-P).
$$
Then $G$ has diagonal $p$, least eigenvalue $g$, and rank at most $r-1$ also when $j=r$. Realize $Y$ by a square root embedded into the center, introducing zero columns on all undistinguished end coordinates. For the center's own $r-j$ leaves use the leading residual singular directions as in Chapter 03. When $r>j$ their total squared weight is exactly $(r-j)p$ and when $r=j$ no such directions are needed. The square root of $I-G$ has constant diagonal equal to its mean eigenvalue, at least $\sqrt t$. Thus the other residual square root on the full end sum supplies $r-2$ perfect directions and at least $t$ squared weight per end on the remaining direction. Equalize by end and complete the free corner exactly as in Chapter 03. This proves attainability with no common seed.

**Consequences.** If the condition passes for $j$, it passes for every lesser number of neighbors. Together with stars and pairs this realizes any saving $k$ on $(r-1)k+\lceil k/(j+1)\rceil$ edges. In particular $k\ge\lfloor (j+1)n/((r-1)(j+1)+1)\rfloor$. For $r=3,j=3$ the exact component threshold is $p=5/8$, giving $D_Q(9,\sqrt{5/8})=14$ by the counting converse. At $p=9/14$ each pair of neighbors passes its compressed three-center test, yet these three neighbors together fail on this diagram. This last failure alone says nothing about the other four-center path.

## Report 09 fibres as charged programs

At $p=2/3$ the exact saturation formula applies, once the required program really has been loaded. The table prices the full independent toggle menu on a *single* known fibre, with one possible case per spelling. It does not infer permission to inspect old actors.

| Cases | Perfect or classical | Quantum at $p=2/3$ | At $p=1/2$ |
|---:|---:|---:|---:|
| 7 | 14 | 12 | 8 |
| 1,075,200 | 2,150,400 | 1,720,320 | 1,075,200 |
| 16,862,860,541,952 | 33,725,721,083,904 | 26,980,576,867,124 | 16,862,860,541,952 |

The exact data count charged dimensions. If only full qubits may be purchased, take the ceiling of their binary logarithm. When the only accessible tests concern the complete effect and duration, the old-spelling menu is absent. The [effect-only collapse](../report-09/02-fibres.md) is unchanged.
