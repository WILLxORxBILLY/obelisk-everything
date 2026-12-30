# The last raw degree is necessary even with two fixed targets

For every $n\ge4$ take raw bits $u,v,w,z_1,\ldots,z_{n-3}$ on the unrestricted cube. In both experiments ask for $Y=(uv,uw)$. Only the one-bit panels below are charged. Use the original free XOR, constants and shared paid AND.

$$
t=vw,\quad b=t\prod_i z_i,\quad
J=u(v+w+t+b),\qquad K=J+1+u .
$$

The two panels use **the very same paid gates**. Each has exact cost $n-1$, even against unrestricted reuse. The construction uses one gate for $t$, $n-3$ more for $b$ and one last gate. Both outputs have degree $n$ from the full monomial $u b$. A product of $a$ affine readings after $s$ shared gates has degree at most $s+a$. Indeed treat each gate as a new variable and eliminate in reverse order, replacing its squarefree occurrence by a product of two affine functions. Each step raises degree by at most one. This proves the lower bound with $a=1$. Each of the two record indicators on each panel also has degree $n$.

| Attained record | Possible $Y$ under $J$ | Possible $Y$ under $K$ |
|---|---|---|
| 0 | 00, 11 | 00, 11 |
| 1 | 01, 10, 11 | 00, 01, 10, 11 |

At $u=1$ the panels agree. They give one for every nonzero word except the single all-ones input. At $u=0$ all targets are 00, and $J=0$, $K=1$. This proves the table. Only $K$ has a full cube behind any record.

## What all the joint parities miss

For **each** $r$, every Boolean test $h$ of the targets and every raw polynomial $p$ of degree at most $n-2$,

$$
\bigoplus_x p(x)[J(x)=r]h(Y(x))=
\bigoplus_x p(x)[K(x)=r]h(Y(x)).
$$

Their difference is $h(00)$ times the sum of $p$ on $u=0$. Every monomial misses a free coordinate and cancels there. Thus even collecting all raw moments to depth $n-2$, for all target orders and both records, cannot determine whether a full fibre exists. For nonempty target products the two masked functions agree pointwise, so even *all* raw degrees would fail if one dropped the empty target product.

The missing distinction first appears for $p=vw\prod_i z_i$ and $h=[Y=00]$. In fact the **only** raw monomial with different cell parities is that product of $n-1$ bits, at word 00. A monomial including $u$ vanishes on the differing slice. For $K=1$, the 00 cell is precisely $1+u$. This singleton test has pullback degree one. By [the exact threshold](PARITY.md), the least degree making all four words odd is $n-1$. This proves sharpness of the guarantee without any limit on how often intermediate products may be reused.

For $n=4$ the counts at record one in order 00, 01, 10, 11 are $(0,2,2,1)$ and $(8,2,2,1)$. Every unweighted joint parity on that record is **one** in both experiments, even the highest. The minimal odd set in G00551 is empty. Its conclusion is true but says nothing about either hidden bit.

## Limits and checks

This example concerns exactly the stated parity data. The ordinary integer counts differ, the actual raw functions differ and inspecting $u=0$ distinguishes the panels. A decision about force from the actual table is still possible. No expense or availability assumption on more informative observations follows from this counterexample.

[Independent finite check](sharp.py) · [Log](logs/sharp.txt). This checks all cells and subset masks on $n=4,\ldots,12$ and compares the span test against all Boolean weights for all 4,096 two-input, two-target-bit tables with a binary record indicator. The general counterexample above is proved by hand. The matching universal upper bound is formal in [Degree.lean](Degree.lean).
